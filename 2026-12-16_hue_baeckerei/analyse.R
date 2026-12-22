# Aufgabe 1 — Teiglinge in der Bäckerei (Praxistest 5AHWIT, 9.12.2026)
library(tidyverse)

# Einlesen: Trennzeichen ";" und Dezimalkomma "," -> read_csv2()
daten <- read_csv2("daten/teiglinge.csv")
print(head(daten))

# Spalte is_ok: Sollgewicht 80 g, Toleranz +/- 1,5 g; fehlende Werte bleiben NA
daten <- daten |>
  mutate(is_ok = if_else(
    is.na(gewicht_g), NA,
    if_else(round(abs(gewicht_g - 80), 10) > 1.5,
            "ausserhalb", "in_Toleranz")))

# Kreuztabelle Linie x is_ok und Chi-Quadrat-Test
tab <- table(daten$linie, daten$is_ok)
print(addmargins(tab))

test <- chisq.test(tab)
print(test)
print(round(test$expected, 4))
print(round(tab - test$expected, 4))
print(round((tab - test$expected)^2 / test$expected, 4))

# Vergleich mit anderen Freiheitsgraden (Versuch 1 in Aufgabe 3)
cat("\np-Wert df=1:", pchisq(test$statistic, df = 1, lower.tail = FALSE), "\n")
cat("p-Wert df=3:", pchisq(test$statistic, df = 3, lower.tail = FALSE), "\n")
cat("p-Wert df=6:", pchisq(test$statistic, df = 6, lower.tail = FALSE), "\n")
cat("X2 verdoppelt:", chisq.test(tab * 2)$statistic, "\n")
