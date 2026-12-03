"""Audit the Eisend et al. (2026) Dataverse files and build processed datasets.

Reads the original SPSS files from data/raw/dataverse_KJRWWM (never modified)
and writes everything derived to data/processed/.

Run from the repo root:  python3 scripts/01_audit_dataverse.py
"""
from pathlib import Path
import json
import sys

import pandas as pd
import pyreadstat

ROOT = Path(__file__).resolve().parents[1]
RAW = ROOT / "data" / "raw" / "dataverse_KJRWWM"
OUT = ROOT / "data" / "processed"
OUT.mkdir(parents=True, exist_ok=True)

MAIN = RAW / "personalization.sav"
if not MAIN.exists():
    sys.exit(f"Missing {MAIN}. Download the Dataverse files first (see README).")

df, meta = pyreadstat.read_sav(MAIN)
labels = meta.column_names_to_labels
vlabels = meta.variable_value_labels

# ---------------------------------------------------------------- dictionary
ROLE = {
    "IDES": "Identifier: effect size (level 1 of the multilevel model)",
    "IDD": "Identifier: dataset/study (level 2 random effect)",
    "IDP": "Identifier: paper",
    "exclude": "Filter: only exclude == 0 enters any published model",
    "ESW": "Outcome: reliability-adjusted correlation used in all models",
    "VAR": "Sampling variance of ESW (model weight)",
    "ES_RAW": "Outcome: unadjusted correlation (robustness rows in Table 6)",
    "VAR_RAW": "Sampling variance of ES_RAW",
    "DV": "Final outcome category (44 codes); defines Table 6 subsets",
    "PERSUASIONSUCCESS": "Model subset flag",
    "PERSUASIONFAILURE": "Model subset flag",
    "ATTITUDESBEHAVIOR": "Model subset flag",
    "ATTITUDES": "Model subset flag",
    "BEHAVIORCAT": "Model subset flag",
    "MEANPERSO": "Moderator in Table 8: standardized mean personalization score (0-100)",
    "ESWPERSO": "Moderator in Table 8: effect size of the personalization manipulation check",
}
METAREG = ["DEMOGRAPHIC_LEV2", "PSYCHOGRAPHIC_LEV2", "SOCIOECONOMIC_LEV2", "GEOGRAPHIC_LEV2",
           "BEHAVIORAL_LEV2", "PERSOIMPL_LEV2", "SERVICE", "BRANDTYPE_DUMMY", "NONPROFIT",
           "NONCONTRACTUAL", "SOCIAL_MEDIA", "ONLINE", "ADPUBLIC", "GENDER_1", "AGE_1", "STUDENT",
           "IMAGINARYSTIMULUS_DUMMY", "INDICATIONAGENT_NEW", "PREVIOUSINTERACT_DUMMY",
           "OVERTRETRIEV_LEV2", "DATAPUBLIC", "USA", "YEAR", "PUBLISHED"]
TABLE7_NAME = dict(zip(METAREG, [
    "Demographic data", "Psychographic data", "Socioeconomic data", "Geographic data",
    "Behavioral data", "Implicit", "Product", "Brand type", "Nonprofit", "Noncontractual",
    "Social media", "Online", "Ad public", "Gender", "Age", "Student", "Actual", "Indication",
    "Previous interaction", "Overt retrieval", "Data public", "United States", "Year",
    "Unpublished"]))
for v in METAREG:
    ROLE[v] = f"Moderator in Table 7 meta-regression (shown as '{TABLE7_NAME[v]}')"


def family(name: str) -> str:
    n = name.lower()
    if name.endswith("INC") or "_inc" in n:
        return "Coder inconsistency flag"
    if n.endswith("3") or "3dummy" in n or n.endswith("coder3") or "coder3" in n:
        return "Coder 3 (adjudication)"
    if n.endswith("2") or "2dummy" in n or "coder2" in n or n.endswith("2n"):
        return "Coder 2"
    if n.endswith("1") and name not in ("GENDER_1", "AGE_1", "RELI1") or "1dummy" in n or "coder1" in n:
        return "Coder 1"
    return "Final / analysis"


rows = []
for c in df.columns:
    s = df[c]
    nn = int(s.notna().sum()) if s.dtype != object else int((s.astype(str).str.strip() != "").sum())
    vl = vlabels.get(c)
    ex = s.dropna()
    if s.dtype == object:
        ex = ex[ex.astype(str).str.strip() != ""]
    examples = "; ".join(ex.astype(str).str.slice(0, 60).drop_duplicates().head(3).tolist())
    rows.append({
        "variable": c,
        "label": labels.get(c) or "",
        "type": "string" if s.dtype == object else "numeric",
        "measurement": meta.variable_measure.get(c, ""),
        "n_nonmissing": nn,
        "pct_complete": round(100 * nn / len(df), 1),
        "n_unique": int(s.nunique()),
        "value_labels": json.dumps({str(k): v for k, v in vl.items()}) if vl else "",
        "examples": examples,
        "coder_family": family(c),
        "analysis_role": ROLE.get(c, ""),
    })
dictionary = pd.DataFrame(rows)
dictionary.to_csv(OUT / "data_dictionary.csv", index=False)

# ------------------------------------------------------------ effect sizes
dv_lab = {float(k): v for k, v in vlabels["DVcoder1"].items()}
chan_lab = {float(k): v for k, v in vlabels["channel"].items()}
pub_lab = {float(k): v for k, v in vlabels["PUBTYPE"].items()}

SUCCESS = [1, 3, 4, 5, 7, 30, 31, 8, 13, 16, 26, 35, 39, 41, 42]
FAILURE = [9, 12, 14, 24, 29, 38]


def group(dv):
    if pd.isna(dv):
        return "Not coded"
    if dv in SUCCESS:
        return "Persuasion success"
    if dv in FAILURE:
        return "Persuasion failure"
    return "Other outcome (Web Appendix I)"


def datatypes(r):
    t = [n for n, v in [("demographic", "DEMOGRAPHIC_LEV2"), ("psychographic", "PSYCHOGRAPHIC_LEV2"),
                        ("socioeconomic", "SOCIOECONOMIC_LEV2"), ("geographic", "GEOGRAPHIC_LEV2"),
                        ("behavioral", "BEHAVIORAL_LEV2")] if r[v] == 1]
    return ", ".join(t) if t else ("none coded" if pd.notna(r["DEMOGRAPHIC_LEV2"]) else "")


es = pd.DataFrame({
    "IDP": df.IDP.astype("Int64"), "IDD": df.IDD.astype("Int64"), "IDES": df.IDES.astype("Int64"),
    "exclude": df.exclude.astype("Int64"),
    "in_analysis": (df.exclude == 0),
    "authors": df.authors.str.strip(), "year": df.YEAR.astype("Int64"),
    "title": df.title.str.strip(), "source": df.source.str.strip(),
    "pubtype": df.PUBTYPE.map(pub_lab),
    "published": df.PUBLISHED.map({0.0: "published", 1.0: "unpublished"}),  # PUBLISHED is coded 1 = unpublished
    "country": df.country.str.strip(), "method": df.method.str.strip(),
    "sampling": df.sampling.str.strip(), "samplesize": df.samplesize,
    "channel": df.channel.map(chan_lab), "medium": df.medium.str.strip(),
    "personalization": df.personalization.str.strip(),
    "experimentalgroups": df.experimentalgroups.str.strip(),
    "DV": df.DV.astype("Int64"), "DV_label": df.DV.map(dv_lab),
    "outcome_group": df.DV.map(group),
    "V2description": df.V2description.str.strip(),
    "V2operationalisation": df.V2operationalisation.str.strip(),
    "ESW": df.ESW.round(4), "VAR": df.VAR.round(6), "ES_RAW": df.ES_RAW.round(4),
    "SAMPLE": df.SAMPLE, "MEANPERSO": df.MEANPERSO.round(2), "ESWPERSO": df.ESWPERSO.round(4),
    "statspage": df.statspage.astype("Int64"),
})
es["data_types"] = df.apply(datatypes, axis=1)
es["direction"] = pd.cut(es.ESW, [-2, -0.1, 0.1, 2], labels=["negative (r < -.10)", "near zero", "positive (r > .10)"]).astype(str)
for v in METAREG:
    es[v] = df[v]
es.to_csv(OUT / "effect_sizes.csv", index=False)

# ------------------------------------------------------------- papers/studies
ana = es[es.in_analysis]
papers = (es.groupby("IDP").agg(
    authors=("authors", "first"), year=("year", "first"), title=("title", "first"),
    source=("source", "first"), pubtype=("pubtype", "first"),
    n_datasets=("IDD", "nunique"), n_rows=("IDES", "count"),
    n_in_analysis=("in_analysis", "sum")).reset_index())
papers["included"] = papers.n_in_analysis > 0
papers.to_csv(OUT / "papers.csv", index=False)

studies = (es.groupby("IDD").agg(
    IDP=("IDP", "first"), authors=("authors", "first"), year=("year", "first"),
    title=("title", "first"), country=("country", "first"), method=("method", "first"),
    samplesize=("samplesize", "max"), channel=("channel", "first"),
    data_types=("data_types", "first"), n_rows=("IDES", "count"),
    n_in_analysis=("in_analysis", "sum"),
    mean_ESW=("ESW", lambda s: s[es.loc[s.index, "in_analysis"]].mean())).reset_index())
studies["mean_ESW"] = studies.mean_ESW.round(3)
studies["included"] = studies.n_in_analysis > 0
studies.to_csv(OUT / "studies.csv", index=False)

# ------------------------------------------------------------ reconciliation
def counts(d):
    return {"rows": int(len(d)), "papers_IDP": int(d.IDP.nunique()), "datasets_IDD": int(d.IDD.nunique())}

recon = {"raw_file": counts(es)}
recon["exclude_codes"] = {str(k): counts(es[es.exclude == k]) for k in sorted(es.exclude.dropna().unique())}
recon["analysis_exclude0"] = counts(ana)
recon["analysis_with_ESW"] = int(ana.ESW.notna().sum())
for name, flag in [("persuasion_success", "PERSUASIONSUCCESS"), ("attitudes_behavior", "ATTITUDESBEHAVIOR"),
                   ("attitudes", "ATTITUDES"), ("behavior", "BEHAVIORCAT"), ("persuasion_failure", "PERSUASIONFAILURE")]:
    d = es[es.in_analysis & (df[flag] == 1)]
    recon[name] = {"effect_sizes": int(len(d)), "datasets": int(d.IDD.nunique()),
                   "with_MEANPERSO": int(d.MEANPERSO.notna().sum()),
                   "with_ESWPERSO": int(d.ESWPERSO.notna().sum())}
recon["other_outcomes_exclude0"] = int((ana.outcome_group == "Other outcome (Web Appendix I)").sum())
recon["dv_missing_exclude0"] = int(ana.DV.isna().sum())
# exclude code vs relevance note
xt = pd.crosstab(df.exclude, df.relevance.replace("", "(blank)")).T
xt.to_csv(OUT / "exclude_by_relevance.csv")
recon["duplicate_IDES"] = int(es.IDES.duplicated().sum())
recon["ESW_outside_-1_1"] = int(((es.ESW < -1) | (es.ESW > 1)).sum())
q1, q3 = ana.ESW.quantile([.25, .75])
iqr = q3 - q1
recon["tukey_outer_fence_outliers"] = int(((ana.ESW < q1 - 3 * iqr) | (ana.ESW > q3 + 3 * iqr)).sum())
recon["tukey_inner_fence_outliers"] = int(((ana.ESW < q1 - 1.5 * iqr) | (ana.ESW > q3 + 1.5 * iqr)).sum())
recon["missing_gender_exclude0"] = int(df.loc[df.exclude == 0, "GENDER"].isna().sum())
recon["missing_age_exclude0"] = int(df.loc[df.exclude == 0, "AGE"].isna().sum())
for v in METAREG:
    recon.setdefault("metareg_missing_exclude0", {})[v] = int(df.loc[df.exclude == 0, v].isna().sum())
(OUT / "reconciliation.json").write_text(json.dumps(recon, indent=2))

# ------------------------------------------------------------- coder agreement
def kappa(a, b):
    m = a.notna() & b.notna()
    a, b = a[m], b[m]
    if len(a) == 0:
        return None, 0
    po = (a == b).mean()
    cats = set(a) | set(b)
    pe = sum((a == c).mean() * (b == c).mean() for c in cats)
    return (round((po - pe) / (1 - pe), 3) if pe < 1 else None), int(len(a))

pairs = [("DV (outcome category)", "DVcoder1", "DVcoder2"), ("Demographic", "demographic1", "demographic2"),
         ("Psychographic", "psychographic1", "psychographic2"), ("Socioeconomic", "socioeconomic1", "socioeconomic2"),
         ("Geographic", "geographic1", "geographic2"), ("Behavioral", "behavioral1", "behavioral2"),
         ("Implicit/explicit", "personalizationexplicity1DUMMY", "personalizationexplicity2DUMMY"),
         ("Service vs goods", "servicegoods1", "servicegoods2"), ("Brand type", "brandtype1", "brandtype2"),
         ("Nonprofit", "nonprofit1", "nonprofit2"), ("Contractual", "contractual1", "contractual2"),
         ("Data public", "datapublic1", "datapublic2"), ("Channel", "channel1Coded", "channel2Coded"),
         ("Online", "online1", "online2"), ("Ad public", "adpublic1", "adpublic2"),
         ("Actual vs imaginary stimulus", "imaginarystimulus1DUMMY", "imaginarystimulus2DUMMY"),
         ("Active indication", "indicationagent1DUMMY", "indicationagent2DUMMY"),
         ("Prior interaction", "previousinteract1", "previousinteract2"),
         ("Overt retrieval", "overtretrieval1", "overtretrieval2")]
kap = []
for name, a, b in pairs:
    k, n = kappa(df[a], df[b])
    m = df[a].notna() & df[b].notna()
    kap.append({"variable": name, "coder1": a, "coder2": b, "n_both_coded": n,
                "pct_disagree": round(100 * (df.loc[m, a] != df.loc[m, b]).mean(), 1) if n else None,
                "kappa_independent": k})
pd.DataFrame(kap).to_csv(OUT / "coder_agreement.csv", index=False)

# DV disagreement by final category
m = df.DVcoder1.notna() & df.DVcoder2.notna()
dvd = (df[m].assign(dis=(df.DVcoder1 != df.DVcoder2), cat=df.DV.map(dv_lab))
       .groupby("cat").agg(n=("dis", "size"), pct_disagree=("dis", "mean")).reset_index())
dvd["pct_disagree"] = (100 * dvd.pct_disagree).round(1)
dvd.sort_values("pct_disagree", ascending=False).to_csv(OUT / "dv_disagreement_by_category.csv", index=False)

# --------------------------------------------------------------- other files
inv = []
for f in sorted(RAW.iterdir()):
    entry = {"file": f.name, "bytes": f.stat().st_size, "rows": "", "columns": ""}
    if f.suffix == ".sav":
        _, m2 = pyreadstat.read_sav(f, metadataonly=True)
        entry.update(rows=m2.number_rows, columns=m2.number_columns)
    elif f.suffix == ".xls":
        x = pd.read_excel(f, sheet_name=None, header=None)
        entry.update(rows="; ".join(f"{k}: {v.shape[0]}x{v.shape[1]}" for k, v in x.items()))
    inv.append(entry)
pd.DataFrame(inv).to_csv(OUT / "file_inventory.csv", index=False)

# correlation matrices sheets
x = pd.read_excel(RAW / "corrmatrix.xls", sheet_name=None, header=None)
with open(OUT / "corrmatrix_sheets.json", "w") as fh:
    json.dump({k: v.fillna("").astype(str).values.tolist() for k, v in x.items()}, fh)

# correlation file and survey dictionaries
for fname in ["personalizationcorrelation.sav", "manager-survey.sav"]:
    d2, m2 = pyreadstat.read_sav(RAW / fname)
    pd.DataFrame([{"variable": c, "label": m2.column_names_to_labels.get(c) or "",
                   "n_nonmissing": int(d2[c].notna().sum()),
                   "value_labels": json.dumps({str(k): v for k, v in m2.variable_value_labels.get(c, {}).items()})}
                  for c in d2.columns]).to_csv(OUT / f"dictionary_{fname.replace('.sav', '')}.csv", index=False)

print(json.dumps(recon, indent=1)[:3000])
print(pd.DataFrame(kap).to_string())
