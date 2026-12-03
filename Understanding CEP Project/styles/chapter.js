// Editorial chrome: chapter mark with numeral + line illustration, reading progress bar.
(function () {
  const ICONS0 = {
    "1": '<path d="M6 18 C 16 40, 30 46, 40 34 S 58 8, 66 6"/><circle cx="40" cy="34" r="3"/><path d="M4 44 H68" class="soft"/>',
    "Ask": '<path d="M8 10 h48 a6 6 0 0 1 6 6 v18 a6 6 0 0 1 -6 6 H30 l-10 8 v-8 h-12 a6 6 0 0 1 -6 -6 v-18 a6 6 0 0 1 6 -6z"/><path d="M30 21 a5 5 0 1 1 6 5 v3" /><circle cx="36" cy="34" r="1.5"/>',
    "2": '<circle cx="26" cy="26" r="16"/><circle cx="44" cy="26" r="16"/><path d="M35 14 v24" class="soft"/>',
    "3": '<path d="M6 8 H64 L42 30 V46 L28 40 V30 Z"/><path d="M14 16 H56" class="soft"/>',
    "4": '<rect x="10" y="30" width="50" height="10" rx="2"/><rect x="14" y="19" width="42" height="9" rx="2"/><rect x="18" y="8" width="34" height="9" rx="2"/>',
    "5": '<path d="M8 46 V30 M22 46 V18 M36 46 V24 M50 46 V8 M64 46 V14"/><path d="M4 46 H68" class="soft"/>',
    "6": '<rect x="8" y="8" width="56" height="38" rx="3"/><path d="M8 20 H64 M8 32 H64 M26 8 V46 M46 8 V46" class="soft"/>',
    "7": '<path d="M4 44 C 20 44, 24 8, 36 8 S 52 44, 68 44"/><path d="M36 8 V44" class="soft"/>',
    "8": '<path d="M16 20 a20 20 0 0 1 36 -4"/><path d="M52 8 v8 h-8"/><path d="M56 34 a20 20 0 0 1 -36 4"/><path d="M20 46 v-8 h8"/>',
    "9": '<circle cx="36" cy="26" r="20"/><circle cx="36" cy="26" r="12"/><circle cx="36" cy="26" r="4"/><path d="M36 26 L62 4" class="soft"/>',
    "10": '<path d="M36 6 L66 46 H6 Z"/><path d="M36 20 V32"/><circle cx="36" cy="38" r="1.6"/>',
    "11": '<rect x="8" y="10" width="10" height="36" rx="1"/><rect x="20" y="6" width="10" height="40" rx="1"/><path d="M34 12 l10 -3 l9 36 l-10 3 z"/>'
  };
  const ICONS = {"1": ICONS0["3"], "2": ICONS0["8"], "3": ICONS0["6"], "4": ICONS0["4"], "5": ICONS0["9"],
    "6": '<path d="M6 26 H66"/><circle cx="14" cy="26" r="4"/><circle cx="32" cy="26" r="4"/><circle cx="50" cy="26" r="4"/><path d="M50 26 m-7 0 a7 7 0 1 0 14 0 a7 7 0 1 0 -14 0" class="soft"/><path d="M14 14 v6 M32 32 v6 M50 14 v6"/>',
    "7": '<rect x="10" y="6" width="40" height="40" rx="2"/><path d="M18 18 H42 M18 26 H42 M18 34 H32" class="soft"/><path d="M44 40 L62 22 L66 26 L48 44 L42 46 Z"/>'};
  const NAMES = {"1": "Overview", "2": "Understanding CALIPER", "3": "Data & schema", "4": "The four AOs", "5": "My AO · AO4", "6": "Timeline", "7": "Lab 7 & related labs"};

  function chapterKey() {
    const active = document.querySelector("#quarto-sidebar .sidebar-link.active, #quarto-sidebar a.active");
    if (!active) return null;
    let txt = active.textContent.trim();
    let m = txt.match(/^(\d+)\s*·/);
    if (m) return m[1];
    if (/^Ask anything/.test(txt)) return "Ask";
    // subsection: look up the enclosing section header
    const sec = active.closest(".sidebar-item-section");
    if (sec) {
      const head = sec.querySelector(".sidebar-item-container .sidebar-item-text, .sidebar-section-item .menu-text");
      const t = head ? head.textContent.trim() : "";
      m = t.match(/^(\d+)\s*·/);
      if (m) return m[1];
    }
    return null;
  }

  function addChapterMark() {
    const title = document.querySelector("#title-block-header h1.title, header h1.title");
    if (!title || document.querySelector(".chapter-mark")) return;
    const key = chapterKey();
    if (!key) return;
    const num = key.padStart(2, "0");
    const mark = document.createElement("div");
    mark.className = "chapter-mark";
    mark.innerHTML = `<span class="ch-num">${num}</span><span class="ch-meta"><span class="ch-eyebrow">${key === "Ask" ? "Question desk" : "Chapter " + num}</span><span class="ch-name">${NAMES[key] || ""}</span></span>` +
      `<svg class="ch-art" viewBox="0 0 72 52" aria-hidden="true">${ICONS[key] || ICONS["1"]}</svg>`;
    title.parentNode.insertBefore(mark, title);
    const rule = document.createElement("div");
    rule.className = "orn-rule"; rule.innerHTML = "<span>◆</span>";
    const sub = document.querySelector("#title-block-header .subtitle, header p.subtitle");
    (sub || title).insertAdjacentElement("afterend", rule);
  }

  function addProgress() {
    const bar = document.createElement("div");
    bar.className = "read-progress";
    document.body.appendChild(bar);
    const upd = () => {
      const h = document.documentElement;
      const max = h.scrollHeight - h.clientHeight;
      bar.style.transform = `scaleX(${max > 0 ? Math.min(1, h.scrollTop / max) : 0})`;
    };
    window.addEventListener("scroll", upd, {passive: true});
    upd();
  }

  document.addEventListener("DOMContentLoaded", () => { addChapterMark(); addProgress(); });
})();
