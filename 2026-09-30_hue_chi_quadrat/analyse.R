# HÜ KM7-02 - Chi-Quadrat-Test
# Arbeitsverzeichnis = dieser Ordner (Projekt pmm-km7-02)
library(tidyverse)

# 0. Einlesen und Toleranz prüfen (Sollmaß 10,00 mm, +/- 0,15 mm)
daten <- read.csv("assets/betriebsdaten.csv") |>
  mutate(iok = if_else(is.na(masse_mm), NA,
                       if_else(abs(masse_mm - 10) > 0.15,
                               "ausserhalb", "in_Toleranz")))
tab <- table(daten$maschine, daten$iok)
print(addmargins(tab))

# 2. Erwartete Häufigkeiten und Zellbeiträge
erwartet <- outer(rowSums(tab), colSums(tab)) / sum(tab)
beitrag <- (tab - erwartet)^2 / erwartet
print(round(erwartet, 4))
print(round(beitrag, 4))
print(sum(beitrag))

# 3. Unabhängigkeitstest
print(chisq.test(tab))
print(fisher.test(tab))

# 4. Anpassungstest je Maschine gegen 10 % Ausschuss (mit Warnungen, siehe 5c)
quoten <- daten |>
  filter(!is.na(masse_mm)) |>
  group_by(maschine) |>
  summarise(n = n(), aus = sum(iok == "ausserhalb"), .groups = "drop") |>
  mutate(in_toleranz = n - aus)

for (i in seq_len(nrow(quoten))) {
  q <- quoten[i, ]
  cat("\n---", q$maschine, "---\n")
  test <- chisq.test(c(q$in_toleranz, q$aus), p = c(0.9, 0.1))
  print(test)
  print(test$expected)
}

# Zusatz: Teile genau an der Toleranzgrenze (Gleitkomma-Rundung)
cat("\nTeile mit genau 0,15 mm Abweichung:\n")
print(filter(daten, round(abs(masse_mm - 10), 10) == 0.15))
tab_gerundet <- table(daten$maschine,
                      round(abs(daten$masse_mm - 10), 10) > 0.15)
print(tab_gerundet)
print(fisher.test(tab_gerundet)$p.value)
