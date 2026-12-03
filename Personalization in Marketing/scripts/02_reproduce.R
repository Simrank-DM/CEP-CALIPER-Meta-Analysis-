# Reproduce Eisend, Niewiadomska & van Noort (2026), Tables 6-9 and the
# robustness checks, using the authors' replication packet (Dataverse
# doi:10.7910/DVN/KJRWWM). Model calls are copied from
# personalization-integration.R and personalization-metareg.R; only the
# output handling is new.
#
# Run from the repo root:  Rscript scripts/02_reproduce.R
# Writes CSVs to data/reproduced/.

suppressPackageStartupMessages({
  library(metafor)
  library(haven)
})

raw <- "data/raw/dataverse_KJRWWM/personalization.sav"
if (!file.exists(raw)) stop("Missing ", raw, ". Download the Dataverse files first.")
out <- "data/reproduced"
dir.create(out, showWarnings = FALSE, recursive = TRUE)

personalization <- as.data.frame(zap_labels(read_sav(raw)))
cat("metafor", as.character(packageVersion("metafor")), "| rows", nrow(personalization), "\n")

pfmt <- function(p) ifelse(p < .001, "<.001", sprintf("%.3f", p))

# ------------------------------------------------------------------ Table 6
dv_sets <- list(
  "Persuasion success" = c(1, 3, 4, 5, 7, 30, 31, 8, 13, 16, 26, 35, 39, 41, 42),
  "Attitudes & behavior" = c(1, 3, 4, 5, 7, 30, 31),
  "Attitudes" = c(1, 3, 4, 5, 7),
  "Behavior" = c(30, 31),
  "Attitude toward the ad" = 1, "Attitude toward advertising" = 3,
  "Attitude toward the brand" = 4, "Attitude toward company" = 5,
  "Attitude toward product" = 7, "Purchase/behavioral intention" = 30,
  "Purchase/behavior" = 31, "Affect, positive" = 8,
  "Cognitive responses, positive" = 13, "Credibility" = 16, "Loyalty" = 26,
  "Satisfaction" = 35, "Trust" = 39, "Value" = 41, "Word of mouth" = 42,
  "Persuasion failure" = c(9, 12, 14, 24, 29, 38),
  "Affect, negative" = 9, "Avoidance" = 12, "Cognitive responses, negative" = 14,
  "Intrusiveness" = 24, "Privacy concerns" = 29, "Suspicion" = 38,
  # Web Appendix I outcomes (integration script, "APPENDIX" block)
  "Arousal" = 10, "Attention" = 11, "Attitude toward medium" = 6, "Control" = 15,
  "Disclosure" = 17, "Ease of use" = 18, "Experience" = 20, "Innovativeness" = 21,
  "Involvement" = 22, "Interactivity" = 23, "Knowledge" = 25, "Motivation" = 43,
  "Personalization (perceived)" = 28, "Self" = 36, "Social" = 37, "Usefulness" = 40
)
appendix <- c("Arousal", "Attention", "Attitude toward medium", "Control", "Disclosure",
              "Ease of use", "Experience", "Innovativeness", "Involvement", "Interactivity",
              "Knowledge", "Motivation", "Personalization (perceived)", "Self", "Social", "Usefulness")

t6 <- list()
# Table 6 takes ~3 minutes (rank tests); set FORCE=1 to rerun when cached
t6_file <- file.path(out, "table6_reproduced.csv")
run_t6 <- !file.exists(t6_file) || Sys.getenv("FORCE") == "1"
for (nm in if (run_t6) names(dv_sets) else character()) {
  d <- subset(personalization, DV %in% dv_sets[[nm]] & exclude == 0)
  # the authors' script uses ML (not REML) for loyalty only
  meth <- if (nm == "Loyalty") "ML" else "REML"
  m  <- tryCatch(rma.mv(ESW, VAR, data = d, random = ~ 1 | IDD/IDES, method = meth), error = function(e) NULL)
  mr <- tryCatch(rma.mv(ES_RAW, VAR_RAW, data = d, random = ~ 1 | IDD/IDES, method = "REML"), error = function(e) NULL)
  if (is.null(m)) next
  fs <- tryCatch(fsn(ESW, VAR, data = d)$fsnum, error = function(e) NA)
  rt <- tryCatch(regtest(d$ESW, d$VAR, model = "rma", predictor = "vi"), error = function(e) NULL)
  rk <- tryCatch(ranktest(m), error = function(e) NULL)
  t6[[nm]] <- data.frame(
    variable = nm, block = ifelse(nm %in% appendix, "appendix", "main"),
    k_datasets = length(unique(d$IDD)), k_es = nrow(d),
    r = round(m$b[1], 3), se = round(m$se, 3), p = pfmt(m$pval),
    ci_lo = round(m$ci.lb, 3), ci_hi = round(m$ci.ub, 3),
    Q = round(m$QE, 3), Q_p = pfmt(m$QEp),
    r_raw = if (!is.null(mr)) round(mr$b[1], 3) else NA,
    se_raw = if (!is.null(mr)) round(mr$se, 3) else NA,
    p_raw = if (!is.null(mr)) pfmt(mr$pval) else NA,
    failsafe_n = fs,
    z_funnel = if (!is.null(rt)) round(rt$zval, 3) else NA,
    z_p = if (!is.null(rt)) pfmt(rt$pval) else NA,
    tau_rank = if (!is.null(rk)) round(rk$tau, 3) else NA,
    tau_p = if (!is.null(rk)) pfmt(rk$pval) else NA,
    sigma2_between = round(m$sigma2[1], 4), sigma2_within = round(m$sigma2[2], 4),
    method = meth)
}
if (run_t6) {
  t6 <- do.call(rbind, t6)
  write.csv(t6, t6_file, row.names = FALSE)
  cat("Table 6 done:", nrow(t6), "rows\n")
} else cat("Table 6: using cached", t6_file, "\n")

# ------------------------------------------------------------------ Table 7
mods <- ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2 +
  PERSOIMPL_LEV2 + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL +
  SOCIAL_MEDIA + ONLINE + ADPUBLIC + GENDER_1 + AGE_1 + STUDENT +
  IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC +
  USA + YEAR + PUBLISHED
mods_noGA <- update(mods, ~ . - GENDER_1 - AGE_1)

models <- list(
  success = list(flag = "PERSUASIONSUCCESS", method = "REML"),
  attbeh  = list(flag = "ATTITUDESBEHAVIOR", method = "REML"),
  att     = list(flag = "ATTITUDES", method = "ML"),
  beh     = list(flag = "BEHAVIORCAT", method = "ML"),
  fail    = list(flag = "PERSUASIONFAILURE", method = "ML")
)

fit_metareg <- function(spec, f, extra = NULL) {
  d <- personalization[personalization$exclude == 0 & personalization[[spec$flag]] == 1, ]
  if (!is.null(extra)) d <- d[extra(d), ]
  m <- rma.mv(ESW, VAR, data = d, random = ~ 1 | IDD/IDES, method = spec$method, mods = f)
  v <- tryCatch(max(vif(m)$vif), error = function(e) NA)
  list(m = m, d = d, vif = v)
}

coef_rows <- list(); stat_rows <- list()
for (variant in c("main", "drop_gender_age", "exclude_imaginary")) {
  for (key in names(models)) {
    spec <- models[[key]]
    res <- switch(variant,
      main = fit_metareg(spec, mods),
      drop_gender_age = fit_metareg(spec, mods_noGA),
      # The authors filter on IMAGINARYSTIMULUS_NEW, which is not in the released
      # file. The closest released variable is `imaginarystimulus` (0 = imaginary).
      # It flags 83 success/failure effect sizes, not the 113 in footnote 5.
      exclude_imaginary = fit_metareg(spec, mods, function(d) is.na(d$imaginarystimulus) | d$imaginarystimulus != 0))
    m <- res$m
    coef_rows[[paste(variant, key)]] <- data.frame(
      variant = variant, model = key, term = rownames(m$b),
      b = round(m$b[, 1], 3), se = round(m$se, 3), p = round(m$pval, 3))
    stat_rows[[paste(variant, key)]] <- data.frame(
      variant = variant, model = key, method = spec$method,
      k_es = m$k, k_datasets = length(unique(res$d$IDD)),
      sigma2_L1 = round(m$sigma2[2], 3), tau2_L2 = round(m$sigma2[1], 3),
      QM = round(m$QM, 3), QM_df = m$QMdf[1], QM_p = pfmt(m$QMp),
      QE = round(m$QE, 3), QE_df = m$k - m$p, QE_p = pfmt(m$QEp), max_vif = round(res$vif, 3))
  }
}
coefs <- do.call(rbind, coef_rows); stats <- do.call(rbind, stat_rows)
write.csv(coefs, file.path(out, "table7_reproduced_coefs.csv"), row.names = FALSE)
write.csv(stats, file.path(out, "table7_reproduced_stats.csv"), row.names = FALSE)
cat("Table 7 done\n")

# ------------------------------------------------------------------ Table 8
# The authors call rma() with a `random =` argument. rma() (rma.uni) does not
# take that argument, so metafor ignores it with a warning and fits a standard
# two-level random-effects meta-regression. We reproduce the call as written
# and record the warning.
curve_rows <- list(); warn_log <- character()
for (key in names(models)) {
  d <- personalization[personalization$exclude == 0 & personalization[[models[[key]]$flag]] == 1, ]
  for (x in c("MEANPERSO", "ESWPERSO")) {
    forms <- list(linear = as.formula(paste("~", x)),
                  log = as.formula(paste0("~ log(", x, ")")),
                  quadratic = as.formula(paste0("~ ", x, " + I(", x, "^2)")))
    for (fn in names(forms)) {
      m <- withCallingHandlers(
        tryCatch(rma(ESW, VAR, data = d, random = ~ 1 | IDD/IDES, method = "REML", mods = forms[[fn]]),
                 error = function(e) NULL),
        warning = function(w) { warn_log <<- unique(c(warn_log, conditionMessage(w))); invokeRestart("muffleWarning") })
      if (is.null(m)) next
      curve_rows[[paste(key, x, fn)]] <- data.frame(
        model = key, predictor = x, form = fn, k = m$k, term = rownames(m$b),
        b = signif(m$b[, 1], 6), se = signif(m$se, 4), p = round(m$pval, 3),
        QM = round(m$QM, 3), QM_p = round(m$QMp, 3), tau2 = round(m$tau2, 4))
    }
  }
}
curves <- do.call(rbind, curve_rows)
write.csv(curves, file.path(out, "table8_reproduced.csv"), row.names = FALSE)
writeLines(warn_log, file.path(out, "table8_warnings.txt"))
cat("Table 8 done\n")

# ------------------------------------------------------------------ Table 9
personalization$ESWabs <- abs(personalization$ESW)
t9sets <- list(Attitude = c(1, 3, 4, 5, 7), Behavior = c(30, 31), Emotion = c(8, 9),
               Cognition = c(13, 14), Credibility = 16)
t9 <- do.call(rbind, lapply(names(t9sets), function(nm) {
  d <- subset(personalization, DV %in% t9sets[[nm]] & exclude == 0)
  m <- rma.mv(ESWabs, VAR, data = d, random = ~ 1 | IDD/IDES, method = "REML")
  data.frame(response = nm, r_abs = round(m$b[1], 3), k_es = m$k)
}))
write.csv(t9, file.path(out, "table9_reproduced.csv"), row.names = FALSE)

# ------------------------------------------------------------ MASEM (path)
# The authors fit a saturated path model in AMOS (Personalization -> Failure ->
# Success, plus Personalization -> Success) on the pooled correlations in
# corrmatrix.xls. For a saturated recursive model the standardized ML
# estimates equal the OLS solution on the correlation matrix, so the indirect
# effect can be computed exactly from the three pooled correlations.
masem_in <- data.frame(
  model = c("Persuasion success", "Attitudes & behavior", "Attitudes", "Behavior"),
  r_ps = c(.231, .204, .254, .154), r_pf = c(.024, .024, .024, .024),
  r_fs = c(-.2296, -.2465, -.3692, -.1687), n_harmonic = c(28492, 27436, 16121, 23333))
masem_in$a <- masem_in$r_pf
masem_in$b <- (masem_in$r_fs - masem_in$r_pf * masem_in$r_ps) / (1 - masem_in$r_pf^2)
masem_in$direct <- (masem_in$r_ps - masem_in$r_pf * masem_in$r_fs) / (1 - masem_in$r_pf^2)
masem_in$indirect <- masem_in$a * masem_in$b
masem_in$pct_indirect_of_total <- round(100 * abs(masem_in$indirect) / masem_in$r_ps, 2)
masem_in[, c("a", "b", "direct", "indirect")] <- round(masem_in[, c("a", "b", "direct", "indirect")], 4)
write.csv(masem_in, file.path(out, "masem_reproduced.csv"), row.names = FALSE)

writeLines(c(paste("R", R.version.string), paste("metafor", packageVersion("metafor")),
             paste("haven", packageVersion("haven")), paste("run", Sys.time())),
           file.path(out, "session_info.txt"))
cat("All done\n")
