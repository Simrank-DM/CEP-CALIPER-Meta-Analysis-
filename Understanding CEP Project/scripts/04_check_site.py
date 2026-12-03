"""Open each rendered page in headless Chrome, wait for OJS cells, report
console/OJS errors and save screenshots to /tmp/shots.

Usage: python3 scripts/04_check_site.py [page.html ...]
Needs: python -m http.server running on port 8765 in _site/.
"""
import sys
from pathlib import Path
from playwright.sync_api import sync_playwright

pages = sys.argv[1:] or [str(p.relative_to("_site")) for p in Path("_site").rglob("*.html") if "site_libs" not in str(p)]
out = Path("/tmp/shots"); out.mkdir(exist_ok=True)
with sync_playwright() as pw:
    b = pw.chromium.launch(executable_path="/usr/bin/google-chrome", args=["--no-sandbox"])
    for mode in ["light"]:
        ctx = b.new_context(viewport={"width": 1360, "height": 900})
        # The build sandbox can't reach CDNs; serve the same library versions from npm.
        import re
        def cdn(route):
            m = re.match(r"https://cdn.jsdelivr.net/npm/((?:@[^/]+/)?[^@/]+)@[^/]+/(.*)", route.request.url)
            f = Path("/tmp/cdn/node_modules") / m.group(1) / m.group(2) if m else None
            if f and f.exists():
                route.fulfill(path=str(f), content_type="application/javascript")
            else:
                print("   ABORT", route.request.url); route.abort()
        ctx.route("https://cdn.jsdelivr.net/**", cdn)
        ctx.route("https://fonts.googleapis.com/**", lambda r: r.fulfill(body="", content_type="text/css"))
        for p in sorted(pages):
            pg = ctx.new_page()
            errs = []
            pg.on("console", lambda m: errs.append(m.text) if m.type == "error" else None)
            pg.on("pageerror", lambda e: errs.append(str(e)))
            pg.goto(f"http://localhost:8765/{p}", wait_until="networkidle", timeout=60000)
            pg.wait_for_timeout(3500)
            ojs_err = pg.eval_on_selector_all(".observablehq--error", "els => els.map(e => e.textContent.slice(0, 200))")
            name = p.replace("/", "_").replace(".html", "")
            pg.screenshot(path=str(out / f"{name}.png"), full_page=True)
            bad = [e for e in errs if "favicon" not in e and "ERR_" not in e]
            print(f"{p}: console={len(bad)} ojs={len(ojs_err)}")
            for e in (bad + ojs_err)[:6]:
                print("   ", e[:220])
            pg.close()
    b.close()
