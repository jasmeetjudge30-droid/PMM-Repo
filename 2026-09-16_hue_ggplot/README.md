# HÜ SA-01: Daten visualisieren

Skript: [pinguine.R](pinguine.R)

## 1. Setup

- 344 Zeilen (Pinguine), 8 Spalten
- `species` ist ein Faktor (`fct`), `body_mass_g` eine ganze Zahl (`int`)
- `install.packages("tidyverse")` lädt das Paket herunter und installiert es. Das macht man einmal pro Rechner. `library(tidyverse)` lädt das installierte Paket und ist in jeder neuen R-Sitzung nötig.

## 2. Flossengröße und Körpermasse

![Flossengröße und Körpermasse](plot2_flosse_masse.png)

- Ja, die Körpermasse steigt bei allen drei Arten mit der Flossengröße (Korrelation: Adelie 0,47, Chinstrap 0,64, Gentoo 0,70).
- Am schwersten ist Gentoo mit durchschnittlich 5076 g. Adelie hat 3701 g, Chinstrap 3733 g.

## 3. Vorhersagen

**a)** Vorhersage: Im ersten Plot sind alle Punkte rot, im zweiten hat jede Art eine eigene Farbe.

R-Ergebnis: Stimmt. `color = "red"` steht außerhalb von `aes()` und ist eine feste Farbe. `color = species` steht in `aes()`, die Farbe kommt also aus den Daten. Deshalb gibt es im zweiten Plot auch eine Legende.

| Feste Farbe | Farbe nach Art |
|---|---|
| ![Alle Punkte rot](plot3a_rot.png) | ![Farbe nach Art](plot3a_art.png) |

**b)** Vorhersage: Es kommt ein Fehler, weil die erste Zeile für R schon fertig ist.

R-Ergebnis: ``Cannot use `+` with a single argument. Did you accidentally put `+` on a new line?`` Der erste Befehl zeichnet nur ein leeres Koordinatensystem, das Histogramm fehlt.

## 4. Eigene Frage

**Frage:** Haben Pinguine mit längerem Schnabel auch einen tieferen Schnabel?

![Schnabellänge und Schnabeltiefe](plot4_schnabel.png)

Innerhalb jeder Art steigt die Schnabeltiefe mit der Schnabellänge (Korrelation: Adelie 0,39, Chinstrap 0,65, Gentoo 0,64). Über alle Pinguine zusammen ist die Korrelation aber negativ (-0,24), weil Gentoo lange, aber flache Schnäbel hat.

Es geht um den Zusammenhang zweier Zahlen, dafür passt `geom_point()` mit `geom_smooth()`. Ein Histogramm zeigt nur die Verteilung einer Spalte, und `geom_bar()` zählt nur Kategorien.

## 5. Kapitel-Check

- **Warum steht das `+` am Zeilenende?** So erkennt R, dass der Befehl weitergeht. Am Zeilenanfang ist der vorige Befehl schon abgeschlossen, und R meldet den Fehler aus 3b.
- **Warum speichert man Werte mit `<-` im Skript?** Man kann sie später wiederverwenden und alles jederzeit neu ausführen. In der Konsole ist der Rechenweg nicht dauerhaft festgehalten.
