library(metafor)


#####################################################################################################################################################################################################################################################################
################### INTEGRATION OF DEPENDENT EFFECTS SIZES  #########################################################################################################################################################################################################
#####################################################################################################################################################################################################################################################################

##MANUSCRIPT: integration for dependent effects per DV, assigned to persuasion success and persuasion failure.

sub_AAD <- subset(personalization, DV == "1" & exclude == "0")
rma.mv(ESW, VAR, data = sub_AAD, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_AAD, random = ~1  | IDD/IDES, method = "REML")
AAD <- rma.mv(ESW, VAR, data = sub_AAD, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_AAD)
regtest(sub_AAD$ESW, sub_AAD$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(AAD)

sub_AAdvertising <- subset(personalization, DV == "3" & exclude == "0")
rma.mv(ESW, VAR, data = sub_AAdvertising, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_AAdvertising, random = ~1  | IDD/IDES, method = "REML")
AAdvertising <- rma.mv(ESW, VAR, data = sub_AAdvertising, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_AAdvertising)
regtest(sub_AAdvertising$ESW, sub_AAdvertising$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(AAdvertising)

sub_ABR <- subset(personalization, DV == "4" & exclude == "0")
rma.mv(ESW, VAR, data = sub_ABR, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_ABR, random = ~1  | IDD/IDES, method = "REML")
ABR <- rma.mv(ESW, VAR, data = sub_ABR, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_ABR)
regtest(sub_ABR$ESW, sub_ABR$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(ABR)

sub_ACompany <- subset(personalization, DV == "5" & exclude == "0")
rma.mv(ESW, VAR, data = sub_ACompany, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_ACompany, random = ~1  | IDD/IDES, method = "REML")
ACompany <- rma.mv(ESW, VAR, data = sub_ACompany, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_ACompany)
regtest(sub_ACompany$ESW, sub_ACompany$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(ACompany)

sub_AProduct <- subset(personalization, DV == "7" & exclude == "0")
rma.mv(ESW, VAR, data = sub_AProduct, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_AProduct, random = ~1  | IDD/IDES, method = "REML")
AProduct <- rma.mv(ESW, VAR, data = sub_AProduct, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_AProduct)
regtest(sub_AProduct$ESW, sub_AProduct$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(AProduct)

sub_Intention <- subset(personalization, DV == "30" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Intention, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Intention, random = ~1  | IDD/IDES, method = "REML")
Intention <- rma.mv(ESW, VAR, data = sub_Intention, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Intention)
regtest(sub_Intention$ESW, sub_Intention$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Intention)

sub_Behavior <- subset(personalization, DV == "31" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Behavior, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Behavior, random = ~1  | IDD/IDES, method = "REML")
Behavior <- rma.mv(ESW, VAR, data = sub_Behavior, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Behavior)
regtest(sub_Behavior$ESW, sub_Behavior$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Behavior)

sub_Affectpos <- subset(personalization, DV == "8" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Affectpos, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Affectpos, random = ~1  | IDD/IDES, method = "REML")
Affectpos <- rma.mv(ESW, VAR, data = sub_Affectpos, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Affectpos)
regtest(sub_Affectpos$ESW, sub_Affectpos$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Affectpos)

sub_CRpos <- subset(personalization, DV == "13" & exclude == "0")
rma.mv(ESW, VAR, data = sub_CRpos, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_CRpos, random = ~1  | IDD/IDES, method = "REML")
CRpos <- rma.mv(ESW, VAR, data = sub_CRpos, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_CRpos)
regtest(sub_CRpos$ESW, sub_CRpos$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(CRpos)

sub_Credibility <- subset(personalization, DV == "16" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Credibility, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Credibility, random = ~1  | IDD/IDES, method = "REML")
Credibility <- rma.mv(ESW, VAR, data = sub_Credibility, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Credibility)
regtest(sub_Credibility$ESW, sub_Credibility$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Credibility)

sub_Loyalty <- subset(personalization, DV == "26" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Loyalty, random = ~1  | IDD/IDES, method = "ML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Loyalty, random = ~1  | IDD/IDES, method = "REML")
Loyalty <- rma.mv(ESW, VAR, data = sub_Loyalty, random = ~1  | IDD/IDES, method = "ML")
fsn(ESW, VAR, data=sub_Loyalty)
regtest(sub_Loyalty$ESW, sub_Loyalty$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Loyalty)

sub_Satisfaction <- subset(personalization, DV == "35" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Satisfaction, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Satisfaction, random = ~1  | IDD/IDES, method = "REML")
Satisfaction <- rma.mv(ESW, VAR, data = sub_Satisfaction, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Satisfaction)
regtest(sub_Satisfaction$ESW, sub_Satisfaction$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Satisfaction)

sub_Trust <- subset(personalization, DV == "39" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Trust, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Trust, random = ~1  | IDD/IDES, method = "REML")
Trust <- rma.mv(ESW, VAR, data = sub_Trust, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Trust)
regtest(sub_Trust$ESW, sub_Trust$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Trust)

sub_Value <- subset(personalization, DV == "41" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Value, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Value, random = ~1  | IDD/IDES, method = "REML")
Value <- rma.mv(ESW, VAR, data = sub_Value, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Value)
regtest(sub_Value$ESW, sub_Value$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Value)

sub_WOM <- subset(personalization, DV == "42" & exclude == "0")
rma.mv(ESW, VAR, data = sub_WOM, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_WOM, random = ~1  | IDD/IDES, method = "REML")
WOM <- rma.mv(ESW, VAR, data = sub_WOM, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_WOM)
regtest(sub_WOM$ESW, sub_WOM$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(WOM)

sub_Affectneg <- subset(personalization, DV == "9" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Affectneg, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Affectneg, random = ~1  | IDD/IDES, method = "REML")
Affectneg <- rma.mv(ESW, VAR, data = sub_Affectneg, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Affectneg)
regtest(sub_Affectneg$ESW, sub_Affectneg$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Affectneg)

sub_Avoidance <- subset(personalization, DV == "12" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Avoidance, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Avoidance, random = ~1  | IDD/IDES, method = "REML")
Avoidance <- rma.mv(ESW, VAR, data = sub_Avoidance, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Avoidance)
regtest(sub_Avoidance$ESW, sub_Avoidance$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Avoidance)

sub_CRneg <- subset(personalization, DV == "14" & exclude == "0")
rma.mv(ESW, VAR, data = sub_CRneg, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_CRneg, random = ~1  | IDD/IDES, method = "REML")
CRneg <- rma.mv(ESW, VAR, data = sub_CRneg, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_CRneg)
regtest(sub_CRneg$ESW, sub_CRneg$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(CRneg)

sub_Intrusiveness <- subset(personalization, DV == "24" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Intrusiveness, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Intrusiveness, random = ~1  | IDD/IDES, method = "REML")
Intrusiveness <- rma.mv(ESW, VAR, data = sub_Intrusiveness, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Intrusiveness)
regtest(sub_Intrusiveness$ESW, sub_Intrusiveness$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Intrusiveness)

sub_Privacyconcern <- subset(personalization, DV == "29" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Privacyconcern, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Privacyconcern, random = ~1  | IDD/IDES, method = "REML")
Privacyconcern <- rma.mv(ESW, VAR, data = sub_Privacyconcern, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Privacyconcern)
regtest(sub_Privacyconcern$ESW, sub_Privacyconcern$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Privacyconcern)

sub_Suspicion <- subset(personalization, DV == "38" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Suspicion, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Suspicion, random = ~1  | IDD/IDES, method = "REML")
Suspicion <- rma.mv(ESW, VAR, data = sub_Suspicion, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Suspicion)
regtest(sub_Suspicion$ESW, sub_Suspicion$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Suspicion)




##APPENDIX: integration for other dependent effects per other DV, not assigned to persuasion success/failure.

sub_Arousal <- subset(personalization, DV == "10" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Arousal, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Arousal, random = ~1  | IDD/IDES, method = "REML")
Arousal <- rma.mv(ESW, VAR, data = sub_Arousal, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Arousal)
regtest(sub_Arousal$ESW, sub_Arousal$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Arousal)

sub_Attention <- subset(personalization, DV == "11" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Attention, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Attention, random = ~1  | IDD/IDES, method = "REML")
Attention <- rma.mv(ESW, VAR, data = sub_Attention, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Attention)
regtest(sub_Attention$ESW, sub_Attention$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Attention)

sub_AMedium <- subset(personalization, DV == "6" & exclude == "0")
rma.mv(ESW, VAR, data = sub_AMedium, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_AMedium, random = ~1  | IDD/IDES, method = "REML")
AMedium <- rma.mv(ESW, VAR, data = sub_AMedium, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_AMedium)
regtest(sub_AMedium$ESW, sub_AMedium$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(AMedium)

sub_Control <- subset(personalization, DV == "15" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Control, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Control, random = ~1  | IDD/IDES, method = "REML")
Control <- rma.mv(ESW, VAR, data = sub_Control, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Control)
regtest(sub_Control$ESW, sub_Control$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Control)

sub_Disclosure <- subset(personalization, DV == "17" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Disclosure, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Disclosure, random = ~1  | IDD/IDES, method = "REML")
Disclosure <- rma.mv(ESW, VAR, data = sub_Disclosure, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Disclosure)
regtest(sub_Disclosure$ESW, sub_Disclosure$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Disclosure)

sub_EaseUse <- subset(personalization, DV == "18" & exclude == "0")
rma.mv(ESW, VAR, data = sub_EaseUse, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_EaseUse, random = ~1  | IDD/IDES, method = "REML")
EaseUse <- rma.mv(ESW, VAR, data = sub_EaseUse, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_EaseUse)
regtest(sub_EaseUse$ESW, sub_EaseUse$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(EaseUse)

sub_Experience <- subset(personalization, DV == "20" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Experience, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Experience, random = ~1  | IDD/IDES, method = "REML")
Experience <- rma.mv(ESW, VAR, data = sub_Experience, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Experience)
regtest(sub_Experience$ESW, sub_Experience$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Experience)

sub_Innovativeness <- subset(personalization, DV == "21" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Innovativeness, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Innovativeness, random = ~1  | IDD/IDES, method = "REML")
Innovativeness <- rma.mv(ESW, VAR, data = sub_Innovativeness, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Innovativeness)
regtest(sub_Innovativeness$ESW, sub_Innovativeness$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Innovativeness)

sub_Involvement <- subset(personalization, DV == "22" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Involvement, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Involvement, random = ~1  | IDD/IDES, method = "REML")
Involvement <- rma.mv(ESW, VAR, data = sub_Involvement, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Involvement)
regtest(sub_Involvement$ESW, sub_Involvement$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Involvement)

sub_Interactivity <- subset(personalization, DV == "23" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Interactivity, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Interactivity, random = ~1  | IDD/IDES, method = "REML")
Interactivity <- rma.mv(ESW, VAR, data = sub_Interactivity, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Interactivity)
regtest(sub_Interactivity$ESW, sub_Interactivity$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Interactivity)

sub_Knowledge <- subset(personalization, DV == "25" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Knowledge, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Knowledge, random = ~1  | IDD/IDES, method = "REML")
Knowledge <- rma.mv(ESW, VAR, data = sub_Knowledge, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Knowledge)
regtest(sub_Knowledge$ESW, sub_Knowledge$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Knowledge)

sub_Motivation <- subset(personalization, DV == "43" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Motivation, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Motivation, random = ~1  | IDD/IDES, method = "REML")
Motivation <- rma.mv(ESW, VAR, data = sub_Motivation, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Motivation)
regtest(sub_Motivation$ESW, sub_Motivation$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Motivation)

sub_Personalization <- subset(personalization, DV == "28" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Personalization, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Personalization, random = ~1  | IDD/IDES, method = "REML")
Personalization <- rma.mv(ESW, VAR, data = sub_Personalization, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Personalization)
regtest(sub_Personalization$ESW, sub_Personalization$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Personalization)

sub_Self <- subset(personalization, DV == "36" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Self, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Self, random = ~1  | IDD/IDES, method = "REML")
Self <- rma.mv(ESW, VAR, data = sub_Self, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Self)
regtest(sub_Self$ESW, sub_Self$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Self)

sub_Social <- subset(personalization, DV == "37" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Social, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Social, random = ~1  | IDD/IDES, method = "REML")
Social <- rma.mv(ESW, VAR, data = sub_Social, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Social)
regtest(sub_Social$ESW, sub_Social$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Social)

sub_Usefulness <- subset(personalization, DV == "40" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Usefulness, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Usefulness, random = ~1  | IDD/IDES, method = "REML")
Usefulness <- rma.mv(ESW, VAR, data = sub_Usefulness, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Usefulness)
regtest(sub_Usefulness$ESW, sub_Usefulness$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Usefulness)




##not used bec not enough effect sizes (notes to Table in Appendix)

sub_Expectation <- subset(personalization, DV == "19" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Expectation, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Expectation, random = ~1  | IDD/IDES, method = "REML")
Expectation <- rma.mv(ESW, VAR, data = sub_Expectation, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Expectation)
regtest(sub_Expectation$ESW, sub_Expectation$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Expectation)

sub_Novelty <- subset(personalization, DV == "27" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Novelty, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Novelty, random = ~1  | IDD/IDES, method = "REML")
Novelty <- rma.mv(ESW, VAR, data = sub_Novelty, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Novelty)
regtest(sub_Novelty$ESW, sub_Novelty$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Novelty)

sub_Recall <- subset(personalization, DV == "32" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Recall, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Recall, random = ~1  | IDD/IDES, method = "REML")
Recall <- rma.mv(ESW, VAR, data = sub_Recall, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Recall)
regtest(sub_Recall$ESW, sub_Recall$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Recall)

sub_Recognition <- subset(personalization, DV == "33" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Recognition, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Recognition, random = ~1  | IDD/IDES, method = "REML")
Recognition <- rma.mv(ESW, VAR, data = sub_Recognition, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Recognition)
regtest(sub_Recognition$ESW, sub_Recognition$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Recognition)

sub_Risk <- subset(personalization, DV == "34" & exclude == "0")
rma.mv(ESW, VAR, data = sub_Risk, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_Risk, random = ~1  | IDD/IDES, method = "REML")
Risk <- rma.mv(ESW, VAR, data = sub_Risk, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_Risk)
regtest(sub_Risk$ESW, sub_Risk$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(Risk)


sub_OTHER <- subset(personalization, DV == "50" & exclude == "0")
rma.mv(ESW, VAR, data = sub_OTHER, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = sub_OTHER, random = ~1  | IDD/IDES, method = "REML")
OTHER <- rma.mv(ESW, VAR, data = sub_OTHER, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=sub_OTHER)
regtest(sub_OTHER$ESW, sub_OTHER$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(OTHER)





##integration for dependent effects broad categories.

persuasionsuccess <- subset(personalization, DV == "1" & exclude == "0"| DV == "3" & exclude == "0"| DV == "4" & exclude == "0"| DV == "5" & exclude == "0"| DV == "7" & exclude == "0"| DV == "30" & exclude == "0"| DV == "31" & exclude == "0"| 
                              DV == "8" & exclude == "0"| DV == "13" & exclude == "0"| DV == "16" & exclude == "0"| DV == "26" & exclude == "0"| DV == "35" & exclude == "0"| DV == "39" & exclude == "0"| DV == "41" & exclude == "0"| DV == "42" & exclude == "0")
rma.mv(ESW, VAR, data = persuasionsuccess, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = persuasionsuccess, random = ~1  | IDD/IDES, method = "REML")
persuasionsuccessmean <- rma.mv(ESW, VAR, data = persuasionsuccess, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=persuasionsuccess)
regtest(persuasionsuccess$ESW, persuasionsuccess$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(persuasionsuccessmean)

attitudebehavior <- subset(personalization, DV == "1" & exclude == "0"| DV == "3" & exclude == "0"| DV == "4" & exclude == "0"| DV == "5" & exclude == "0"| DV == "7" & exclude == "0"| DV == "30" & exclude == "0"| DV == "31" & exclude == "0")
rma.mv(ESW, VAR, data = attitudebehavior, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = attitudebehavior, random = ~1  | IDD/IDES, method = "REML")
attitudebehaviormean <- rma.mv(ESW, VAR, data = attitudebehavior, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=attitudebehavior)
regtest(attitudebehavior$ESW, attitudebehavior$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(attitudebehaviormean)

attitude <- subset(personalization, DV == "1" & exclude == "0"| DV == "3" & exclude == "0"| DV == "4" & exclude == "0"| DV == "5" & exclude == "0"| DV == "7" & exclude == "0")
rma.mv(ESW, VAR, data = attitude, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = attitude, random = ~1  | IDD/IDES, method = "REML")
attitudemean <- rma.mv(ESW, VAR, data = attitude, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=attitude)
regtest(attitude$ESW, attitude$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(attitudemean)

behavior <- subset(personalization, DV == "30" & exclude == "0"| DV == "31" & exclude == "0")
rma.mv(ESW, VAR, data = behavior, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = behavior, random = ~1  | IDD/IDES, method = "REML")
behaviormean <- rma.mv(ESW, VAR, data = behavior, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=behavior)
regtest(behavior$ESW, behavior$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(behaviormean)

persuasionfailure <- subset(personalization, DV == "9" & exclude == "0"| DV == "12" & exclude == "0"| DV == "14" & exclude == "0"| DV == "24" & exclude == "0"| DV == "29" & exclude == "0"| DV == "38" & exclude == "0")
rma.mv(ESW, VAR, data = persuasionfailure, random = ~1  | IDD/IDES, method = "REML")
rma.mv(ES_RAW, VAR_RAW, data = persuasionfailure, random = ~1  | IDD/IDES, method = "REML")
persuasionfailuremean <- rma.mv(ESW, VAR, data = persuasionfailure, random = ~1  | IDD/IDES, method = "REML")
fsn(ESW, VAR, data=persuasionfailure)
regtest(persuasionfailure$ESW, persuasionfailure$VAR, model="rma", predictor="vi", ret.fit=FALSE)
ranktest(persuasionfailuremean)






#####funnel plots#####################################

persuasionsuccess <- subset(personalization, DV == "1" & exclude == "0"| DV == "3" & exclude == "0"| DV == "4" & exclude == "0"| DV == "5" & exclude == "0"| DV == "7" & exclude == "0"| DV == "30" & exclude == "0"| DV == "31" & exclude == "0"| 
                              DV == "8" & exclude == "0"| DV == "13" & exclude == "0"| DV == "16" & exclude == "0"| DV == "26" & exclude == "0"| DV == "35" & exclude == "0"| DV == "39" & exclude == "0"| DV == "41" & exclude == "0"| DV == "42" & exclude == "0")
persuasionsuccessmean <- rma.mv(ESW, VAR, data = persuasionsuccess, random = ~1  | IDD/IDES, method = "REML")
funnel(persuasionsuccessmean)

attitudebehavior <- subset(personalization, DV == "1" & exclude == "0"| DV == "3" & exclude == "0"| DV == "4" & exclude == "0"| DV == "5" & exclude == "0"| DV == "7" & exclude == "0"| DV == "30" & exclude == "0"| DV == "31" & exclude == "0")
attitudebehaviormean <- rma.mv(ESW, VAR, data = attitudebehavior, random = ~1  | IDD/IDES, method = "REML")
funnel(attitudebehaviormean)

attitude <- subset(personalization, DV == "1" & exclude == "0"| DV == "3" & exclude == "0"| DV == "4" & exclude == "0"| DV == "5" & exclude == "0"| DV == "7" & exclude == "0")
attitudemean <- rma.mv(ESW, VAR, data = attitude, random = ~1  | IDD/IDES, method = "REML")
funnel(attitudemean)

behavior <- subset(personalization, DV == "30" & exclude == "0"| DV == "31" & exclude == "0")
behaviormean <- rma.mv(ESW, VAR, data = behavior, random = ~1  | IDD/IDES, method = "REML")
funnel(behaviormean)

persuasionfailure <- subset(personalization, DV == "9" & exclude == "0"| DV == "12" & exclude == "0"| DV == "14" & exclude == "0"| DV == "24" & exclude == "0"| DV == "29" & exclude == "0"| DV == "38" & exclude == "0")
persuasionfailuremean <- rma.mv(ESW, VAR, data = persuasionfailure, random = ~1  | IDD/IDES, method = "REML")
funnel(persuasionfailuremean)





###### integrative values for comparison table in discussion section ###################################

personalization$ESWabs <- abs(personalization$ESW)

attitude <- subset(personalization, DV == "1" & exclude == "0"| DV == "3" & exclude == "0"| DV == "4" & exclude == "0"| DV == "5" & exclude == "0"| DV == "7" & exclude == "0")
rma.mv(ESWabs, VAR, data = attitude, random = ~1  | IDD/IDES, method = "REML")

behavior <- subset(personalization, DV == "30" & exclude == "0"| DV == "31" & exclude == "0")
rma.mv(ESWabs, VAR, data = behavior, random = ~1  | IDD/IDES, method = "REML")

emotion <- subset(personalization, DV == "8" & exclude == "0"| DV == "9" & exclude == "0")
rma.mv(ESWabs, VAR, data = emotion, random = ~1  | IDD/IDES, method = "REML")

cognition <- subset(personalization, DV == "13" & exclude == "0"| DV == "14" & exclude == "0")
rma.mv(ESWabs, VAR, data = cognition, random = ~1  | IDD/IDES, method = "REML")

credibility <- subset(personalization, DV == "16" & exclude == "0")
rma.mv(ESWabs, VAR, data = credibility, random = ~1  | IDD/IDES, method = "REML")




###### integrative values for MASEM / meta-analytic correlations ###################################

sub_SUCCESS_FAILURE <- subset(personalizationcorrelation, PERSUASIONSUCCESS == "1" & PERSUASIONFAILURE == "1" & exclude == "0")
rma.mv(ESW, VAR, data = sub_SUCCESS_FAILURE, random = ~1  | IDD/IDES, method = "REML")

sub_ATTBEHAV_FAILURE <- subset(personalizationcorrelation, ATTITUDESBEHAVIOR == "1" & PERSUASIONFAILURE == "1" & exclude == "0")
rma.mv(ESW, VAR, data = sub_ATTBEHAV_FAILURE, random = ~1  | IDD/IDES, method = "REML")

sub_ATTITUDE_FAILURE <- subset(personalizationcorrelation, ATTITUDES == "1" & PERSUASIONFAILURE == "1" & exclude == "0")
rma.mv(ESW, VAR, data = sub_ATTITUDE_FAILURE, random = ~1  | IDD/IDES, method = "REML")

sub_BEHAVIOR_FAILURE <- subset(personalizationcorrelation, BEHAVIORCAT == "1" & PERSUASIONFAILURE == "1" & exclude == "0")
rma.mv(ESW, VAR, data = sub_BEHAVIOR_FAILURE, random = ~1  | IDD/IDES, method = "REML")





