# Télécharge les données de la Banque mondiale (package WDI).
# À lancer depuis la racine du projet, seulement pour actualiser le fichier CSV.
library(WDI)

tunisie <- WDI(
  country = "TN",
  indicator = c(
    unemployment = "SL.UEM.TOTL.ZS",
    gdp_growth = "NY.GDP.MKTP.KD.ZG",
    youth_unemployment = "SL.UEM.1524.ZS",
    inflation = "FP.CPI.TOTL.ZG"
  ),
  start = 2000,
  end = 2024
)

colonnes <- c("year", "unemployment", "gdp_growth", "youth_unemployment", "inflation")
write.csv(tunisie[order(tunisie$year), colonnes], "data/tunisie_2000_2024.csv", row.names = FALSE)
