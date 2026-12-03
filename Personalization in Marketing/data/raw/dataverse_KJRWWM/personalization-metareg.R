library(metafor)
library(ggplot2)
library(broom)
library(ggplot2)
library(metapower)




#############################################################################################################################################################################################################
##################################### META-REGRESSION #######################################################################################################################################################
#############################################################################################################################################################################################################


##PERSUASIONSUCCESS
persuasionsuc <- subset(personalization, exclude == "0" & PERSUASIONSUCCESS == "1")
rma.mv(ESW, VAR, data = persuasionsuc, random = ~1  | IDD/IDES, method = "REML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
       + PERSOIMPL_LEV2 
       + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
       + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
       + GENDER_1 + AGE_1 + STUDENT 
       + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
       + USA + YEAR + PUBLISHED)
regpersuasionsuc <- rma.mv(ESW, VAR, data = persuasionsuc, random = ~1  | IDD/IDES, method = "REML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
                           + PERSOIMPL_LEV2 
                           + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
                           + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
                           + GENDER_1 + AGE_1 + STUDENT 
                           + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
                           + USA + YEAR + PUBLISHED)
fitstats(regpersuasionsuc)
vif(regpersuasionsuc)

tidy_regpersuasionsuc <- tidy(regpersuasionsuc)
write.csv(tidy_regpersuasionsuc, "/Users/eisend/Desktop/tidy_regpersuasionsuc.csv")




##ATTITUDE & BEHAVIOR
attitudebehaV <- subset(personalization, exclude == "0" & ATTITUDESBEHAVIOR == "1")
rma.mv(ESW, VAR, data = attitudebehaV, random = ~1  | IDD/IDES, method = "REML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
       + PERSOIMPL_LEV2 
       + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
       + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
       + GENDER_1 + AGE_1 + STUDENT 
       + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
       + USA + YEAR + PUBLISHED)
regattitudebehav <- rma.mv(ESW, VAR, data = attitudebehaV, random = ~1  | IDD/IDES, method = "REML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
                           + PERSOIMPL_LEV2 
                           + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
                           + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
                           + GENDER_1 + AGE_1 + STUDENT 
                           + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
                           + USA + YEAR + PUBLISHED)
fitstats(regattitudebehav)
vif(regattitudebehav)

tidy_regattitudebehav <- tidy(regattitudebehav)
write.csv(tidy_regattitudebehav, "/Users/eisend/Desktop/tidy_regattitudebehav.csv")




##ATTITUDES
attitude <- subset(personalization, exclude == "0" & ATTITUDES == "1")
rma.mv(ESW, VAR, data = attitude, random = ~1  | IDD/IDES, method = "ML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
       + PERSOIMPL_LEV2 
       + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
       + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
       + GENDER_1 + AGE_1 + STUDENT 
       + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
       + USA + YEAR + PUBLISHED)
regattitude <- rma.mv(ESW, VAR, data = attitude, random = ~1  | IDD/IDES, method = "ML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
                      + PERSOIMPL_LEV2 
                      + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
                      + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
                      + GENDER_1 + AGE_1 + STUDENT 
                      + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
                      + USA + YEAR + PUBLISHED)
fitstats(regattitude)
vif(regattitude)

tidy_regattitude <- tidy(regattitude)
write.csv(tidy_regattitude, "/Users/eisend/Desktop/tidy_regattitude.csv")




##BEHAVIOR
behav <- subset(personalization, exclude == "0" & BEHAVIORCAT == "1")
rma.mv(ESW, VAR, data = behav, random = ~1  | IDD/IDES, method = "ML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
       + PERSOIMPL_LEV2 
       + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
       + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
       + GENDER_1 + AGE_1 + STUDENT 
       + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
       + USA + YEAR + PUBLISHED)
regbehav <- rma.mv(ESW, VAR, data = behav, random = ~1  | IDD/IDES, method = "ML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
                   + PERSOIMPL_LEV2 
                   + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
                   + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
                   + GENDER_1 + AGE_1 + STUDENT 
                   + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
                   + USA + YEAR + PUBLISHED)
fitstats(regbehav)
vif(regbehav)

tidy_regbehav <- tidy(regbehav)
write.csv(tidy_regbehav, "/Users/eisend/Desktop/tidy_regbehav.csv")



##PERSUASIONFAILURE
persuasionfail <- subset(personalization, exclude == "0" & PERSUASIONFAILURE == "1")
rma.mv(ESW, VAR, data = persuasionfail, random = ~1  | IDD/IDES, method = "ML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
       + PERSOIMPL_LEV2 
       + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
       + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
       + GENDER_1 + AGE_1 + STUDENT 
       + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
       + USA + YEAR + PUBLISHED)
regpersuasionfail <- rma.mv(ESW, VAR, data = persuasionfail, random = ~1  | IDD/IDES, method = "ML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
                            + PERSOIMPL_LEV2 
                            + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
                            + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
                            + GENDER_1 + AGE_1 + STUDENT 
                            + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
                            + USA + YEAR + PUBLISHED)
fitstats(regpersuasionfail)
vif(regpersuasionfail)

tidy_regpersuasionfail <- tidy(regpersuasionfail)
write.csv(tidy_regpersuasionfail, "/Users/eisend/Desktop/tidy_regpersuasionfail.csv")













#########################################################################################################################################
#####################################  SENSITIVITY & ROBUSTNESS #########################################################################
#########################################################################################################################################



####### Q-Q plots #########

persuasionsuccess <- subset(personalization, DV == "1" & exclude == "0"| DV == "3" & exclude == "0"| DV == "4" & exclude == "0"| DV == "5" & exclude == "0"| DV == "7" & exclude == "0"| DV == "30" & exclude == "0"| DV == "31" & exclude == "0"| 
                              DV == "8" & exclude == "0"| DV == "13" & exclude == "0"| DV == "16" & exclude == "0"| DV == "26" & exclude == "0"| DV == "35" & exclude == "0"| DV == "39" & exclude == "0"| DV == "41" & exclude == "0"| DV == "42" & exclude == "0")
qqnorm(persuasionsuccess$ESW, ylab = 'Sample Quantiles', main = NULL)
qqline(persuasionsuccess$ESW, col = "blue", lwd = 2)

attitudebehavior <- subset(personalization, DV == "1" & exclude == "0"| DV == "3" & exclude == "0"| DV == "4" & exclude == "0"| DV == "5" & exclude == "0"| DV == "7" & exclude == "0"| DV == "30" & exclude == "0"| DV == "31" & exclude == "0")
qqnorm(attitudebehavior$ESW, ylab = 'Sample Quantiles', main = NULL)
qqline(attitudebehavior$ESW, col = "blue", lwd = 2)

attitude <- subset(personalization, DV == "1" & exclude == "0"| DV == "3" & exclude == "0"| DV == "4" & exclude == "0"| DV == "5" & exclude == "0"| DV == "7" & exclude == "0")
qqnorm(attitude$ESW, ylab = 'Sample Quantiles', main = NULL)
qqline(attitude$ESW, col = "blue", lwd = 2)

behavior <- subset(personalization, DV == "30" & exclude == "0"| DV == "31" & exclude == "0")
qqnorm(behavior$ESW, ylab = 'Sample Quantiles', main = NULL)
qqline(behavior$ESW, col = "blue", lwd = 2)

persuasionfailure <- subset(personalization, DV == "9" & exclude == "0"| DV == "12" & exclude == "0"| DV == "14" & exclude == "0"| DV == "24" & exclude == "0"| DV == "29" & exclude == "0"| DV == "38" & exclude == "0")
qqnorm(persuasionfailure$ESW, ylab = 'Sample Quantiles', main = NULL)
qqline(persuasionfailure$ESW, col = "blue", lwd = 2)






####### correlation matrices #########

persuasionsuc <- subset(personalization, exclude == "0" & PERSUASIONSUCCESS == "1")
cor(persuasionsuc[c("DEMOGRAPHIC_LEV2", "PSYCHOGRAPHIC_LEV2", "SOCIOECONOMIC_LEV2", "GEOGRAPHIC_LEV2", "BEHAVIORAL_LEV2", "PERSOIMPL_LEV2",
                    "SERVICE", "BRANDTYPE_DUMMY", "NONPROFIT", "NONCONTRACTUAL",
                    "SOCIAL_MEDIA", "ONLINE", "ADPUBLIC",
                    "GENDER_1", "AGE_1", "STUDENT", 
                    "IMAGINARYSTIMULUS_DUMMY", "INDICATIONAGENT_NEW", "PREVIOUSINTERACT_DUMMY", "OVERTRETRIEV_LEV2", "DATAPUBLIC",
                    "USA", "YEAR", "PUBLISHED")])
corpersuasionsuc <- cor(persuasionsuc[c("DEMOGRAPHIC_LEV2", "PSYCHOGRAPHIC_LEV2", "SOCIOECONOMIC_LEV2", "GEOGRAPHIC_LEV2", "BEHAVIORAL_LEV2", "PERSOIMPL_LEV2",
                                        "SERVICE", "BRANDTYPE_DUMMY", "NONPROFIT", "NONCONTRACTUAL",
                                        "SOCIAL_MEDIA", "ONLINE", "ADPUBLIC",
                                        "GENDER_1", "AGE_1", "STUDENT", 
                                        "IMAGINARYSTIMULUS_DUMMY", "INDICATIONAGENT_NEW", "PREVIOUSINTERACT_DUMMY", "OVERTRETRIEV_LEV2", "DATAPUBLIC",
                                        "USA", "YEAR", "PUBLISHED")])
tidy_corpersuasionsuc <- tidy(corpersuasionsuc)
write.csv(tidy_corpersuasionsuc, "/Users/eisend/Desktop/tidy_corpersuasionsuc.csv")




attitudebehavior <- subset(personalization, DV == "1" & exclude == "0"| DV == "3" & exclude == "0"| DV == "4" & exclude == "0"| DV == "5" & exclude == "0"| DV == "7" & exclude == "0"| DV == "30" & exclude == "0"| DV == "31" & exclude == "0")
cor(attitudebehavior[c("DEMOGRAPHIC_LEV2", "PSYCHOGRAPHIC_LEV2", "SOCIOECONOMIC_LEV2", "GEOGRAPHIC_LEV2", "BEHAVIORAL_LEV2", "PERSOIMPL_LEV2",
                    "SERVICE", "BRANDTYPE_DUMMY", "NONPROFIT", "NONCONTRACTUAL",
                    "SOCIAL_MEDIA", "ONLINE", "ADPUBLIC",
                    "GENDER_1", "AGE_1", "STUDENT", 
                    "IMAGINARYSTIMULUS_DUMMY", "INDICATIONAGENT_NEW", "PREVIOUSINTERACT_DUMMY", "OVERTRETRIEV_LEV2", "DATAPUBLIC",
                    "USA", "YEAR", "PUBLISHED")])
corattitudebehavior <- cor(attitudebehavior[c("DEMOGRAPHIC_LEV2", "PSYCHOGRAPHIC_LEV2", "SOCIOECONOMIC_LEV2", "GEOGRAPHIC_LEV2", "BEHAVIORAL_LEV2", "PERSOIMPL_LEV2",
                                        "SERVICE", "BRANDTYPE_DUMMY", "NONPROFIT", "NONCONTRACTUAL",
                                        "SOCIAL_MEDIA", "ONLINE", "ADPUBLIC",
                                        "GENDER_1", "AGE_1", "STUDENT", 
                                        "IMAGINARYSTIMULUS_DUMMY", "INDICATIONAGENT_NEW", "PREVIOUSINTERACT_DUMMY", "OVERTRETRIEV_LEV2", "DATAPUBLIC",
                                        "USA", "YEAR", "PUBLISHED")])
tidy_corattitudebehavior <- tidy(corattitudebehavior)
write.csv(tidy_corattitudebehavior, "/Users/eisend/Desktop/tidy_corattitudebehavior.csv")




attitude <- subset(personalization, DV == "1" & exclude == "0"| DV == "3" & exclude == "0"| DV == "4" & exclude == "0"| DV == "5" & exclude == "0"| DV == "7" & exclude == "0")
cor(attitude[c("DEMOGRAPHIC_LEV2", "PSYCHOGRAPHIC_LEV2", "SOCIOECONOMIC_LEV2", "GEOGRAPHIC_LEV2", "BEHAVIORAL_LEV2", "PERSOIMPL_LEV2",
                       "SERVICE", "BRANDTYPE_DUMMY", "NONPROFIT", "NONCONTRACTUAL",
                       "SOCIAL_MEDIA", "ONLINE", "ADPUBLIC",
                       "GENDER_1", "AGE_1", "STUDENT", 
                       "IMAGINARYSTIMULUS_DUMMY", "INDICATIONAGENT_NEW", "PREVIOUSINTERACT_DUMMY", "OVERTRETRIEV_LEV2", "DATAPUBLIC",
                       "USA", "YEAR", "PUBLISHED")])
corattitude <- cor(attitude[c("DEMOGRAPHIC_LEV2", "PSYCHOGRAPHIC_LEV2", "SOCIOECONOMIC_LEV2", "GEOGRAPHIC_LEV2", "BEHAVIORAL_LEV2", "PERSOIMPL_LEV2",
                                              "SERVICE", "BRANDTYPE_DUMMY", "NONPROFIT", "NONCONTRACTUAL",
                                              "SOCIAL_MEDIA", "ONLINE", "ADPUBLIC",
                                              "GENDER_1", "AGE_1", "STUDENT", 
                                              "IMAGINARYSTIMULUS_DUMMY", "INDICATIONAGENT_NEW", "PREVIOUSINTERACT_DUMMY", "OVERTRETRIEV_LEV2", "DATAPUBLIC",
                                              "USA", "YEAR", "PUBLISHED")])
tidy_corattitude <- tidy(corattitude)
write.csv(tidy_corattitude, "/Users/eisend/Desktop/tidy_corattitude.csv")




behavior <- subset(personalization, DV == "30" & exclude == "0"| DV == "31" & exclude == "0")
cor(behavior[c("DEMOGRAPHIC_LEV2", "PSYCHOGRAPHIC_LEV2", "SOCIOECONOMIC_LEV2", "GEOGRAPHIC_LEV2", "BEHAVIORAL_LEV2", "PERSOIMPL_LEV2",
               "SERVICE", "BRANDTYPE_DUMMY", "NONPROFIT", "NONCONTRACTUAL",
               "SOCIAL_MEDIA", "ONLINE", "ADPUBLIC",
               "GENDER_1", "AGE_1", "STUDENT", 
               "IMAGINARYSTIMULUS_DUMMY", "INDICATIONAGENT_NEW", "PREVIOUSINTERACT_DUMMY", "OVERTRETRIEV_LEV2", "DATAPUBLIC",
               "USA", "YEAR", "PUBLISHED")])
corbehavior <- cor(behavior[c("DEMOGRAPHIC_LEV2", "PSYCHOGRAPHIC_LEV2", "SOCIOECONOMIC_LEV2", "GEOGRAPHIC_LEV2", "BEHAVIORAL_LEV2", "PERSOIMPL_LEV2",
                              "SERVICE", "BRANDTYPE_DUMMY", "NONPROFIT", "NONCONTRACTUAL",
                              "SOCIAL_MEDIA", "ONLINE", "ADPUBLIC",
                              "GENDER_1", "AGE_1", "STUDENT", 
                              "IMAGINARYSTIMULUS_DUMMY", "INDICATIONAGENT_NEW", "PREVIOUSINTERACT_DUMMY", "OVERTRETRIEV_LEV2", "DATAPUBLIC",
                              "USA", "YEAR", "PUBLISHED")])
tidy_corbehavior <- tidy(corbehavior)
write.csv(tidy_corbehavior, "/Users/eisend/Desktop/tidy_corbehavior.csv")




persuasionfailure <- subset(personalization, DV == "9" & exclude == "0"| DV == "12" & exclude == "0"| DV == "14" & exclude == "0"| DV == "24" & exclude == "0"| DV == "29" & exclude == "0"| DV == "38" & exclude == "0")
cor(persuasionfailure[c("DEMOGRAPHIC_LEV2", "PSYCHOGRAPHIC_LEV2", "SOCIOECONOMIC_LEV2", "GEOGRAPHIC_LEV2", "BEHAVIORAL_LEV2", "PERSOIMPL_LEV2",
               "SERVICE", "BRANDTYPE_DUMMY", "NONPROFIT", "NONCONTRACTUAL",
               "SOCIAL_MEDIA", "ONLINE", "ADPUBLIC",
               "GENDER_1", "AGE_1", "STUDENT", 
               "IMAGINARYSTIMULUS_DUMMY", "INDICATIONAGENT_NEW", "PREVIOUSINTERACT_DUMMY", "OVERTRETRIEV_LEV2", "DATAPUBLIC",
               "USA", "YEAR", "PUBLISHED")])
corpersuasionfailure <- cor(persuasionfailure[c("DEMOGRAPHIC_LEV2", "PSYCHOGRAPHIC_LEV2", "SOCIOECONOMIC_LEV2", "GEOGRAPHIC_LEV2", "BEHAVIORAL_LEV2", "PERSOIMPL_LEV2",
                              "SERVICE", "BRANDTYPE_DUMMY", "NONPROFIT", "NONCONTRACTUAL",
                              "SOCIAL_MEDIA", "ONLINE", "ADPUBLIC",
                              "GENDER_1", "AGE_1", "STUDENT", 
                              "IMAGINARYSTIMULUS_DUMMY", "INDICATIONAGENT_NEW", "PREVIOUSINTERACT_DUMMY", "OVERTRETRIEV_LEV2", "DATAPUBLIC",
                              "USA", "YEAR", "PUBLISHED")])
tidy_corpersuasionfailure <- tidy(corpersuasionfailure)
write.csv(tidy_corpersuasionfailure, "/Users/eisend/Desktop/tidy_corpersuasionfailure.csv")



########### power analysis ##################


##PERSUASIONSUCCESS
subgroup_power(n_groups = 2, effect_sizes = c(.15,.2), study_size = 250, k = 244, i2 = .5, es_type = "r", p = 0.05)

##ATTITUDE & BEHAVIOR
subgroup_power(n_groups = 2, effect_sizes = c(.15,.2), study_size = 250, k = 227, i2 = .5, es_type = "r", p = 0.05)

##ATTITUDES
subgroup_power(n_groups = 2, effect_sizes = c(.15,.2), study_size = 250, k = 145, i2 = .5, es_type = "r", p = 0.05)

##BEHAVIOR
subgroup_power(n_groups = 2, effect_sizes = c(.15,.2), study_size = 250, k = 152, i2 = .5, es_type = "r", p = 0.05)

##PERSUASIONFAILURE
subgroup_power(n_groups = 2, effect_sizes = c(.15,.2), study_size = 250, k = 98, i2 = .5, es_type = "r", p = 0.05)



########### dropping gender and age #####################


##PERSUASIONSUCCESS
persuasionsuc <- subset(personalization, exclude == "0" & PERSUASIONSUCCESS == "1")
rma.mv(ESW, VAR, data = persuasionsuc, random = ~1  | IDD/IDES, method = "REML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
       + PERSOIMPL_LEV2 
       + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
       + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
       + STUDENT 
       + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
       + USA + YEAR + PUBLISHED)
regpersuasionsuc <- rma.mv(ESW, VAR, data = persuasionsuc, random = ~1  | IDD/IDES, method = "REML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
                           + PERSOIMPL_LEV2 
                           + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
                           + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
                           + STUDENT 
                           + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
                           + USA + YEAR + PUBLISHED)
fitstats(regpersuasionsuc)
vif(regpersuasionsuc)

tidy_regpersuasionsuc <- tidy(regpersuasionsuc)
write.csv(tidy_regpersuasionsuc, "/Users/eisend/Desktop/tidy_regpersuasionsuc.csv")




##ATTITUDE & BEHAVIOR
attitudebehaV <- subset(personalization, exclude == "0" & ATTITUDESBEHAVIOR == "1")
rma.mv(ESW, VAR, data = attitudebehaV, random = ~1  | IDD/IDES, method = "REML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
       + PERSOIMPL_LEV2 
       + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
       + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
       + STUDENT 
       + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
       + USA + YEAR + PUBLISHED)
regattitudebehav <- rma.mv(ESW, VAR, data = attitudebehaV, random = ~1  | IDD/IDES, method = "REML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
                           + PERSOIMPL_LEV2 
                           + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
                           + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
                           + STUDENT 
                           + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
                           + USA + YEAR + PUBLISHED)
fitstats(regattitudebehav)
vif(regattitudebehav)

tidy_regattitudebehav <- tidy(regattitudebehav)
write.csv(tidy_regattitudebehav, "/Users/eisend/Desktop/tidy_regattitudebehav.csv")




##ATTITUDES
attitude <- subset(personalization, exclude == "0" & ATTITUDES == "1")
rma.mv(ESW, VAR, data = attitude, random = ~1  | IDD/IDES, method = "ML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
       + PERSOIMPL_LEV2 
       + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
       + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
       + STUDENT 
       + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
       + USA + YEAR + PUBLISHED)
regattitude <- rma.mv(ESW, VAR, data = attitude, random = ~1  | IDD/IDES, method = "ML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
                      + PERSOIMPL_LEV2 
                      + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
                      + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
                      + STUDENT 
                      + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
                      + USA + YEAR + PUBLISHED)
fitstats(regattitude)
vif(regattitude)

tidy_regattitude <- tidy(regattitude)
write.csv(tidy_regattitude, "/Users/eisend/Desktop/tidy_regattitude.csv")




##BEHAVIOR
behav <- subset(personalization, exclude == "0" & BEHAVIORCAT == "1")
rma.mv(ESW, VAR, data = behav, random = ~1  | IDD/IDES, method = "ML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
       + PERSOIMPL_LEV2 
       + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
       + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
       + STUDENT 
       + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
       + USA + YEAR + PUBLISHED)
regbehav <- rma.mv(ESW, VAR, data = behav, random = ~1  | IDD/IDES, method = "ML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
                   + PERSOIMPL_LEV2 
                   + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
                   + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
                   + STUDENT 
                   + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
                   + USA + YEAR + PUBLISHED)
fitstats(regbehav)
vif(regbehav)

tidy_regbehav <- tidy(regbehav)
write.csv(tidy_regbehav, "/Users/eisend/Desktop/tidy_regbehav.csv")



##PERSUASIONFAILURE
persuasionfail <- subset(personalization, exclude == "0" & PERSUASIONFAILURE == "1")
rma.mv(ESW, VAR, data = persuasionfail, random = ~1  | IDD/IDES, method = "ML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
       + PERSOIMPL_LEV2 
       + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
       + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
       + STUDENT 
       + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
       + USA + YEAR + PUBLISHED)
regpersuasionfail <- rma.mv(ESW, VAR, data = persuasionfail, random = ~1  | IDD/IDES, method = "ML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
                            + PERSOIMPL_LEV2 
                            + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
                            + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
                            + STUDENT 
                            + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
                            + USA + YEAR + PUBLISHED)
fitstats(regpersuasionfail)
vif(regpersuasionfail)

tidy_regpersuasionfail <- tidy(regpersuasionfail)
write.csv(tidy_regpersuasionfail, "/Users/eisend/Desktop/tidy_regpersuasionfail.csv")






########### excluding imaginary stimuli #####################


##PERSUASIONSUCCESS
persuasionsuc <- subset(personalization, exclude == "0" & PERSUASIONSUCCESS == "1" & IMAGINARYSTIMULUS_NEW != "0")
rma.mv(ESW, VAR, data = persuasionsuc, random = ~1  | IDD/IDES, method = "REML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
       + PERSOIMPL_LEV2 
       + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
       + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
       + GENDER_1 + AGE_1 + STUDENT 
       + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
       + USA + YEAR + PUBLISHED)
regpersuasionsuc <- rma.mv(ESW, VAR, data = persuasionsuc, random = ~1  | IDD/IDES, method = "REML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
                           + PERSOIMPL_LEV2 
                           + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
                           + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
                           + GENDER_1 + AGE_1 + STUDENT 
                           + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
                           + USA + YEAR + PUBLISHED)
fitstats(regpersuasionsuc)
vif(regpersuasionsuc)

tidy_regpersuasionsuc <- tidy(regpersuasionsuc)
write.csv(tidy_regpersuasionsuc, "/Users/eisend/Desktop/tidy_regpersuasionsuc.csv")




##ATTITUDE & BEHAVIOR
attitudebehaV <- subset(personalization, exclude == "0" & ATTITUDESBEHAVIOR == "1" & IMAGINARYSTIMULUS_NEW != "0")
rma.mv(ESW, VAR, data = attitudebehaV, random = ~1  | IDD/IDES, method = "REML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
       + PERSOIMPL_LEV2 
       + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
       + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
       + GENDER_1 + AGE_1 + STUDENT 
       + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
       + USA + YEAR + PUBLISHED)
regattitudebehav <- rma.mv(ESW, VAR, data = attitudebehaV, random = ~1  | IDD/IDES, method = "REML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
                           + PERSOIMPL_LEV2 
                           + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
                           + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
                           + GENDER_1 + AGE_1 + STUDENT 
                           + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
                           + USA + YEAR + PUBLISHED)
fitstats(regattitudebehav)
vif(regattitudebehav)

tidy_regattitudebehav <- tidy(regattitudebehav)
write.csv(tidy_regattitudebehav, "/Users/eisend/Desktop/tidy_regattitudebehav.csv")




##ATTITUDES
attitude <- subset(personalization, exclude == "0" & ATTITUDES == "1" & IMAGINARYSTIMULUS_NEW != "0")
rma.mv(ESW, VAR, data = attitude, random = ~1  | IDD/IDES, method = "ML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
       + PERSOIMPL_LEV2 
       + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
       + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
       + GENDER_1 + AGE_1 + STUDENT 
       + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
       + USA + YEAR + PUBLISHED)
regattitude <- rma.mv(ESW, VAR, data = attitude, random = ~1  | IDD/IDES, method = "ML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
                      + PERSOIMPL_LEV2 
                      + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
                      + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
                      + GENDER_1 + AGE_1 + STUDENT 
                      + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
                      + USA + YEAR + PUBLISHED)
fitstats(regattitude)
vif(regattitude)

tidy_regattitude <- tidy(regattitude)
write.csv(tidy_regattitude, "/Users/eisend/Desktop/tidy_regattitude.csv")




##BEHAVIOR
behav <- subset(personalization, exclude == "0" & BEHAVIORCAT == "1" & IMAGINARYSTIMULUS_NEW != "0")
rma.mv(ESW, VAR, data = behav, random = ~1  | IDD/IDES, method = "ML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
       + PERSOIMPL_LEV2 
       + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
       + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
       + GENDER_1 + AGE_1 + STUDENT 
       + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
       + USA + YEAR + PUBLISHED)
regbehav <- rma.mv(ESW, VAR, data = behav, random = ~1  | IDD/IDES, method = "ML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
                   + PERSOIMPL_LEV2 
                   + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
                   + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
                   + GENDER_1 + AGE_1 + STUDENT 
                   + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
                   + USA + YEAR + PUBLISHED)
fitstats(regbehav)
vif(regbehav)

tidy_regbehav <- tidy(regbehav)
write.csv(tidy_regbehav, "/Users/eisend/Desktop/tidy_regbehav.csv")



##PERSUASIONFAILURE
persuasionfail <- subset(personalization, exclude == "0" & PERSUASIONFAILURE == "1" & IMAGINARYSTIMULUS_NEW != "0")
rma.mv(ESW, VAR, data = persuasionfail, random = ~1  | IDD/IDES, method = "ML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
       + PERSOIMPL_LEV2 
       + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
       + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
       + GENDER_1 + AGE_1 + STUDENT 
       + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
       + USA + YEAR + PUBLISHED)
regpersuasionfail <- rma.mv(ESW, VAR, data = persuasionfail, random = ~1  | IDD/IDES, method = "ML", mods = ~ DEMOGRAPHIC_LEV2 + PSYCHOGRAPHIC_LEV2 + SOCIOECONOMIC_LEV2 + GEOGRAPHIC_LEV2 + BEHAVIORAL_LEV2  
                            + PERSOIMPL_LEV2 
                            + SERVICE + BRANDTYPE_DUMMY + NONPROFIT + NONCONTRACTUAL 
                            + SOCIAL_MEDIA + ONLINE + ADPUBLIC 
                            + GENDER_1 + AGE_1 + STUDENT 
                            + IMAGINARYSTIMULUS_DUMMY + INDICATIONAGENT_NEW + PREVIOUSINTERACT_DUMMY + OVERTRETRIEV_LEV2 + DATAPUBLIC
                            + USA + YEAR + PUBLISHED)
fitstats(regpersuasionfail)
vif(regpersuasionfail)

tidy_regpersuasionfail <- tidy(regpersuasionfail)
write.csv(tidy_regpersuasionfail, "/Users/eisend/Desktop/tidy_regpersuasionfail.csv")


































#############################################################################################################################################################################################################
##################################### CURVEESTIMATION #######################################################################################################################################################
#############################################################################################################################################################################################################

persuasionsuccess <- subset(personalization, exclude == "0" & PERSUASIONSUCCESS == 1)
rma(ESW, VAR, data = persuasionsuccess, random = ~1  | IDD/IDES, method = "REML", mods = ~ MEANPERSO)
rma(ESW, VAR, data = persuasionsuccess, random = ~1  | IDD/IDES, method = "REML", mods = ~ log(MEANPERSO))
rma(ESW, VAR, data = persuasionsuccess, random = ~1  | IDD/IDES, method = "REML", mods = ~ MEANPERSO + I(MEANPERSO^2))

ggplot(data = persuasionsuccess, aes(x = MEANPERSO, y = ESW)) + geom_point() + geom_smooth(method = "lm", formula = y ~ x + I(x^2), size = 1)  + xlab("mean personalization score") + ylab("effect size")

rma(ESW, VAR, data = persuasionsuccess, random = ~1  | IDD/IDES, method = "REML", mods = ~ ESWPERSO)
rma(ESW, VAR, data = persuasionsuccess, random = ~1  | IDD/IDES, method = "REML", mods = ~ log(ESWPERSO))
rma(ESW, VAR, data = persuasionsuccess, random = ~1  | IDD/IDES, method = "REML", mods = ~ ESWPERSO + I(ESWPERSO^2))

ggplot(data = persuasionsuccess, aes(x = ESWPERSO, y = ESW)) + geom_point() + geom_smooth(method = "lm", formula = y ~ x + I(x^2), size = 1)  + xlab("personalization manipulation effect size") + ylab("effect size")



attitudebehavior <- subset(personalization, exclude == "0" & ATTITUDESBEHAVIOR == 1)
rma(ESW, VAR, data = attitudebehavior, random = ~1  | IDD/IDES, method = "REML", mods = ~ MEANPERSO)
rma(ESW, VAR, data = attitudebehavior, random = ~1  | IDD/IDES, method = "REML", mods = ~ log(MEANPERSO))
rma(ESW, VAR, data = attitudebehavior, random = ~1  | IDD/IDES, method = "REML", mods = ~ MEANPERSO + I(MEANPERSO^2))

ggplot(data = attitudebehavior, aes(x = MEANPERSO, y = ESW)) + geom_point() + geom_smooth(method = "lm", formula = y ~ x + I(x^2), size = 1)  + xlab("mean personalization score") + ylab("effect size")

rma(ESW, VAR, data = attitudebehavior, random = ~1  | IDD/IDES, method = "REML", mods = ~ ESWPERSO)
rma(ESW, VAR, data = attitudebehavior, random = ~1  | IDD/IDES, method = "REML", mods = ~ log(ESWPERSO))
rma(ESW, VAR, data = attitudebehavior, random = ~1  | IDD/IDES, method = "REML", mods = ~ ESWPERSO + I(ESWPERSO^2))

ggplot(data = attitudebehavior, aes(x = ESWPERSO, y = ESW)) + geom_point() + geom_smooth(method = "lm", formula = y ~ x + I(x^2), size = 1)  + xlab("personalization manipulation effect size") + ylab("effect size")



attitude <- subset(personalization, exclude == "0" & ATTITUDES == 1)
rma(ESW, VAR, data = attitude, random = ~1  | IDD/IDES, method = "REML", mods = ~ MEANPERSO)
rma(ESW, VAR, data = attitude, random = ~1  | IDD/IDES, method = "REML", mods = ~ log(MEANPERSO))
rma(ESW, VAR, data = attitude, random = ~1  | IDD/IDES, method = "REML", mods = ~ MEANPERSO + I(MEANPERSO^2))

ggplot(data = attitude, aes(x = MEANPERSO, y = ESW)) + geom_point() + geom_smooth(method = "lm", formula = y ~ x + I(x^2), size = 1)  + xlab("mean personalization score") + ylab("effect size")

rma(ESW, VAR, data = attitude, random = ~1  | IDD/IDES, method = "REML", mods = ~ ESWPERSO)
rma(ESW, VAR, data = attitude, random = ~1  | IDD/IDES, method = "REML", mods = ~ log(ESWPERSO))
rma(ESW, VAR, data = attitude, random = ~1  | IDD/IDES, method = "REML", mods = ~ ESWPERSO + I(ESWPERSO^2))

ggplot(data = attitude, aes(x = ESWPERSO, y = ESW)) + geom_point() + geom_smooth(method = "lm", formula = y ~ x + I(x^2), size = 1)  + xlab("personalization manipulation effect size") + ylab("effect size")



behavior <- subset(personalization, exclude == "0" & BEHAVIORCAT == 1)
rma(ESW, VAR, data = behavior, random = ~1  | IDD/IDES, method = "REML", mods = ~ MEANPERSO)
rma(ESW, VAR, data = behavior, random = ~1  | IDD/IDES, method = "REML", mods = ~ log(MEANPERSO))
rma(ESW, VAR, data = behavior, random = ~1  | IDD/IDES, method = "REML", mods = ~ MEANPERSO + I(MEANPERSO^2))

ggplot(data = behavior, aes(x = MEANPERSO, y = ESW)) + geom_point() + geom_smooth(method = "lm", formula = y ~ x + I(x^2), size = 1)  + xlab("mean personalization score") + ylab("effect size")

rma(ESW, VAR, data = behavior, random = ~1  | IDD/IDES, method = "REML", mods = ~ ESWPERSO)
rma(ESW, VAR, data = behavior, random = ~1  | IDD/IDES, method = "REML", mods = ~ log(ESWPERSO))
rma(ESW, VAR, data = behavior, random = ~1  | IDD/IDES, method = "REML", mods = ~ ESWPERSO + I(ESWPERSO^2))

ggplot(data = behavior, aes(x = ESWPERSO, y = ESW)) + geom_point() + geom_smooth(method = "lm", formula = y ~ x + I(x^2), size = 1)  + xlab("personalization manipulation effect size") + ylab("effect size")



persuasionfailure <- subset(personalization, exclude == "0" & PERSUASIONFAILURE == 1)
rma(ESW, VAR, data = persuasionfailure, random = ~1  | IDD/IDES, method = "REML", mods = ~ MEANPERSO)
rma(ESW, VAR, data = persuasionfailure, random = ~1  | IDD/IDES, method = "REML", mods = ~ log(MEANPERSO))
rma(ESW, VAR, data = persuasionfailure, random = ~1  | IDD/IDES, method = "REML", mods = ~ MEANPERSO + I(MEANPERSO^2))

ggplot(data = persuasionfailure, aes(x = MEANPERSO, y = ESW)) + geom_point() + geom_smooth(method = "lm", formula = y ~ x + I(x^2), size = 1)  + xlab("mean personalization score") + ylab("effect size")

rma(ESW, VAR, data = persuasionfailure, random = ~1  | IDD/IDES, method = "REML", mods = ~ ESWPERSO)
rma(ESW, VAR, data = persuasionfailure, random = ~1  | IDD/IDES, method = "REML", mods = ~ log(ESWPERSO))
rma(ESW, VAR, data = persuasionfailure, random = ~1  | IDD/IDES, method = "REML", mods = ~ ESWPERSO + I(ESWPERSO^2))

ggplot(data = persuasionfailure, aes(x = ESWPERSO, y = ESW)) + geom_point() + geom_smooth(method = "lm", formula = y ~ x + I(x^2), size = 1)  + xlab("personalization manipulation effect size") + ylab("effect size")






