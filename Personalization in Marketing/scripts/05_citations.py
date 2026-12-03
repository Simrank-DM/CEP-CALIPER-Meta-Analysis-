"""Write BibTeX/RIS files for the paper, the dataset, and key methodological
references, plus a CSV of the included primary studies (from the coding file)."""
from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
D = ROOT / "downloads"; D.mkdir(exist_ok=True)

refs = [
    dict(key="eisend2026personalization", type="article", TY="JOUR",
         author=["Eisend, Martin", "Niewiadomska, Dominika", "van Noort, Guda"], year="2026",
         title="Personalization in Marketing Communication: A Meta-Analysis", journal="Journal of Marketing",
         doi="10.1177/00222429261460888"),
    dict(key="eisend2026data", type="misc", TY="DATA",
         author=["Eisend, Martin", "Niewiadomska, Dominika", "van Noort, Guda"], year="2026",
         title="Replication Packet for: Personalization in Marketing Communication: A Meta-Analysis",
         journal="Harvard Dataverse", doi="10.7910/DVN/KJRWWM"),
    dict(key="viechtbauer2010metafor", type="article", TY="JOUR", author=["Viechtbauer, Wolfgang"], year="2010",
         title="Conducting Meta-Analyses in R with the metafor Package", journal="Journal of Statistical Software",
         volume="36", number="3", pages="1-48", doi="10.18637/jss.v036.i03"),
    dict(key="borenstein2021introduction", type="book", TY="BOOK",
         author=["Borenstein, Michael", "Hedges, Larry V.", "Higgins, Julian P. T.", "Rothstein, Hannah R."], year="2021",
         title="Introduction to Meta-Analysis", publisher="Wiley", edition="2"),
    dict(key="peterson2005beta", type="article", TY="JOUR", author=["Peterson, Robert A.", "Brown, Steven P."], year="2005",
         title="On the Use of Beta Coefficients in Meta-Analysis", journal="Journal of Applied Psychology",
         volume="90", number="1", pages="175-181"),
    dict(key="eisend2016effectiveness", type="article", TY="JOUR", author=["Eisend, Martin", "Tarrahi, Farid"], year="2016",
         title="The Effectiveness of Advertising: A Meta-Meta-Analysis of Advertising Inputs and Outcomes",
         journal="Journal of Advertising", volume="45", number="4", pages="519-531"),
    dict(key="vanooijen2024privacy", type="article", TY="JOUR", author=["Van Ooijen, Iris", "Segijn, Claire M.", "Opree, Suzanna J."], year="2024",
         title="Privacy Cynicism and its Role in Privacy Decision-Making", journal="Communication Research",
         volume="51", number="2", pages="146-177"),
    dict(key="kim2019whyam", type="article", TY="JOUR", author=["Kim, Tami", "Barasz, Kate", "John, Leslie K."], year="2019",
         title="Why Am I Seeing This Ad? The Effect of Ad Transparency on Ad Effectiveness", journal="Journal of Consumer Research",
         volume="45", number="5", pages="906-932", doi="10.1093/jcr/ucy039"),
]
bib, ris = [], []
for r in refs:
    f = {"author": " and ".join(r["author"]), "title": "{" + r["title"] + "}", "year": r["year"]}
    for k in ["journal", "volume", "number", "pages", "doi", "publisher", "edition"]:
        if r.get(k):
            f["publisher" if (k == "journal" and r["type"] == "misc") else k] = r[k]
    bib.append(f"@{r['type']}{{{r['key']},\n" + ",\n".join(f"  {k} = {{{v}}}" for k, v in f.items()) + "\n}\n")
    lines = [f"TY  - {r['TY']}"] + [f"AU  - {a}" for a in r["author"]] + [f"PY  - {r['year']}", f"TI  - {r['title']}"]
    if r.get("journal"): lines.append(f"JO  - {r['journal']}")
    for k, tag in [("volume", "VL"), ("number", "IS"), ("doi", "DO"), ("publisher", "PB")]:
        if r.get(k): lines.append(f"{tag}  - {r[k]}")
    if r.get("pages"):
        sp, *ep = r["pages"].split("-"); lines += [f"SP  - {sp}"] + ([f"EP  - {ep[0]}"] if ep else [])
    lines.append("ER  - ")
    ris.append("\n".join(lines) + "\n")
(D / "references.bib").write_text("\n".join(bib))
(D / "references.ris").write_text("\n".join(ris))

papers = pd.read_csv(ROOT / "data" / "processed" / "papers.csv")
inc = papers[papers.included].drop(columns=["included"]).sort_values(["year", "authors"])
inc.to_csv(D / "included_studies.csv", index=False)
print(len(inc), "included paper IDs")
