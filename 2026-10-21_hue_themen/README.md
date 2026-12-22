# HÜ: Drei Themen und Fragestellungen

Quelle der Daten: `Projekte/fragestellungen-statistik` im Repo GRG-PMM

## 1. Strompreise in Europa

**Frage:** Zahlen Haushalte in Österreich im Durchschnitt mehr für Strom (EUR/kWh) als Haushalte in den anderen europäischen Ländern?

- Daten: `strompreise-eu-haushalte.csv` (Eurostat)
- Mögliche Auswertung: Boxplot der Länderpreise und Position von Österreich, im gleichen Halbjahr, Verbrauchsband und mit gleicher Steuerbehandlung

## 2. Schokoladenduft im Buchladen

**Frage:** Ist der Umsatz höher, wenn es im Laden nach Schokolade riecht?

- Daten: `schokoladenduft-buchladen.csv` (30 Messungen, 16 mit Duft, 14 ohne)
- Mögliche Auswertung: t-Test für zwei unabhängige Gruppen. Weil der Duft zufällig zugeteilt wurde, kann man auch etwas über die Ursache sagen.

## 3. Pizza-Verkäufe

**Frage:** Hängt die bestellte Größe (S bis XXL) von der Pizzasorte (classic, chicken, supreme, veggie) ab?

- Daten: `pizza-verkauf-2015.csv` (49.574 verkaufte Pizzen aus einem Jahr)
- Mögliche Auswertung: Kreuztabelle Größe × Sorte und Chi-Quadrat-Unabhängigkeitstest. Bei so vielen Daten wird fast jeder Unterschied signifikant, deshalb muss man auch die Prozentanteile vergleichen.
