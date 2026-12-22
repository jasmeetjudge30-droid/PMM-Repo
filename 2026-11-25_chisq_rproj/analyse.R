library(tidyverse)

# Einlesen und Toleranz prüfen (Sollmaß 10,00 mm, +/- 0,15 mm)
# round(..., 10) vermeidet Gleitkomma-Rundungsfehler genau an der Grenze 10,15 mm
daten <- read_csv("assets/dreifach.csv") |>
  mutate(iok = if_else(
    is.na(masse_mm), NA,
    if_else(round(abs(masse_mm - 10), 10) > 0.15,
            "ausserhalb", "in_Toleranz")))

# Kreuztabelle und Rand-Summen
tab <- table(daten$maschine, daten$iok)
print(addmargins(tab))

# Chi-Quadrat-Unabhängigkeitstest
test <- chisq.test(tab)
print(test)
print(round(test$expected, 2))
print(round(test$residuals^2, 2))

# Exakter Fisher-Test zum Vergleich
print(fisher.test(tab))
