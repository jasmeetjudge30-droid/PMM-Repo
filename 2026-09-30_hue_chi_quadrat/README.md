# HÜ KM7-02: Der Chi-Quadrat-Test

Skript: [analyse.R](analyse.R), Projekt: `pmm-km7-02.Rproj`

## 0. Kreuztabelle

| | ausserhalb | in_Toleranz | Summe |
|---|---:|---:|---:|
| M1 | 0 | 37 | 37 |
| M2 | 0 | 39 | 39 |
| M3 | 6 | 34 | 40 |
| **Summe** | **6** | **110** | **116** |

## 1. Vorhersagen

**a)** 116 gültige Messungen. Von 120 Teilen fehlt bei vier die Messung (NA).

**b)** Erwartet M1 außerhalb: 37 · 6 / 116 = **1,91**

**c)** Drei der sechs Zellen liegen unter 5, also die ganze Spalte „ausserhalb". Nur 50 % sind mindestens 5, die 80-%-Regel ist nicht erfüllt. Daraus folgt der exakte Test nach Fisher.

## 2. Teststatistik

**a)**

| Zelle | beobachtet | erwartet | Beitrag |
|---|---:|---:|---:|
| M1 außerhalb | 0 | 1,91 | 1,91 |
| M2 außerhalb | 0 | 2,02 | 2,02 |
| M3 außerhalb | 6 | 2,07 | 7,46 |

**b)** R liefert 1,9138, 2,0172 und 7,4690. Am stärksten weicht M3 ab (7,46 statt 7,47), weil der Erwartungswert gerundet ist und sich der Fehler beim Quadrieren und Dividieren verstärkt.

Summe aller sechs Beiträge: **12,02**. `chisq.test(tab)$statistic`: **12,02**.

**c)** Den größten Beitrag hat M3 außerhalb. Es ist die Zelle mit der größten relativen Abweichung: 6 statt 2,07 sind +190 %, bei M1 und M2 sind es -100 %. Den kleinsten Nenner hat dagegen M1 (1,91).

## 3. Unabhängigkeitstest

- X² = 12,022, df = 2
- p-Wert (Chi) = 0,00245, p-Wert (Fisher) = 0,00318
- Der Chi-Quadrat-Test ist eine Näherung, Fisher rechnet exakt. Bei kleinen erwarteten Häufigkeiten unterscheiden sie sich deshalb.

**a)** df = (3 − 1) · (2 − 1) = **2**

**b)** `Chi-squared approximation may be incorrect`

**c)** Wenn Maschine und Ausschuss nichts miteinander zu tun hätten, käme ein mindestens so großes X² nur mit einer Wahrscheinlichkeit von rund 0,0025 (0,25 %) zustande. Das ist kleiner als 0,05, also wird H0 verworfen.

## 4. Anpassungstest (Sollquote 10 %)

**a)**

| Maschine | beobachtet (in / außerhalb) | erwartet | X² | p-Wert |
|---|---|---|---:|---:|
| M1 | 37 / 0 | 33,3 / 3,7 | 4,11 | 0,043 |
| M2 | 39 / 0 | 35,1 / 3,9 | 4,33 | 0,037 |
| M3 | 34 / 6 | 36 / 4,0 | 1,11 | 0,292 |

Bei M1 und M2 steht in der Angabe als erwarteter Wert „in Toleranz" 37 und 39. Das sind die Gesamtzahlen, 90 % davon sind 33,3 und 35,1.

**b)** M1 und M2 fallen auf, und zwar nach unten: Sie haben weniger Ausschuss als 10 %. Die Richtung sieht man nicht am p-Wert, sondern nur im Vergleich von beobachtet und erwartet (0 statt 3,7 und 0 statt 3,9). M3 liegt mit 15 % über der Sollquote, das ist aber nicht signifikant.

**c)** Der Test prüft nur, ob die beobachtete Verteilung zu 90 % / 10 % passt. Ein kleiner p-Wert kann auch bedeuten, dass die Maschine besser ist als verlangt, wie bei M1 und M2. Ein großer p-Wert beweist nicht, dass der Prozess gut ist, und über Lage und Streuung der Maße sagt der Test nichts.

**d)** Beantwortet: Passt die Ausschussquote einer einzelnen Maschine zur Vorgabe von 10 %? Nicht beantwortet: Unterscheiden sich die Maschinen voneinander, und warum hat M3 mehr Ausschuss?

## 5. Voraussetzungen

**a)** Unter 5 liegen 1,91 (M1), 2,02 (M2) und 2,07 (M3). Das sind 3 von 6 Zellen, also 50 %.

**b)** Die 80-%-Regel ist **nicht erfüllt**. Der Wert p = 0,0025 ist daher nur eine unsichere Näherung. Der exakte Fisher-Test kommt mit p = 0,0032 aber zum selben Ergebnis.

**c)** Wortlaut bei allen drei Maschinen: `Chi-squared approximation may be incorrect`. Der erwartete Ausschuss liegt mit 3,7, 3,9 und 4,0 jeweils unter 5. Alle drei p-Werte sind also nur Näherungen. Das ist besonders bei M1 und M2 wichtig, weil sie nahe an 0,05 liegen.

## 6. Kapitel-Check (Navarro, Kap. 12)

**a)** Abschnitt 12.5 nennt ausdrücklich zwei Voraussetzungen (1 und 2). Die dritte ergibt sich aus dem Aufbau der Kreuztabelle.

1. **Genügend große erwartete Häufigkeiten:** nicht erfüllt, drei Zellen liegen unter 5.
2. **Unabhängige Beobachtungen:** nicht sicher. Es wurden verschiedene Teile gemessen, aber je vier stammen aus derselben Charge und könnten sich ähneln.
3. **Jede Beobachtung gehört in genau eine Zelle:** erfüllt, jedes gemessene Teil hat eine Maschine und ein Ergebnis.

**b)** Der Unabhängigkeitstest fragt, ob zwei Merkmale zusammenhängen, hier Maschine und Ausschuss. Der Anpassungstest fragt, ob ein Merkmal zu einer vorgegebenen Verteilung passt. In R bekommt der erste eine Kreuztabelle, `chisq.test(tab)`, und der zweite einen Vektor mit Sollanteilen, `chisq.test(x, p = c(0.9, 0.1))`.

**c)** So stimmt das nicht: 0,0025 zeigt nur, dass Maschine und Ausschuss zusammenhängen, aber nicht, welche Maschine abweicht oder in welche Richtung. Dass M3 mehr Ausschuss hat, sieht man erst an der Tabelle, und im Anpassungstest gegen 10 % ist M3 nicht einmal signifikant (p = 0,29).

## Anmerkung zur Toleranzgrenze

Zwei Teile von M3 haben genau 10,15 mm und wären damit noch in Toleranz. R zählt sie wegen der Gleitkomma-Rundung als „ausserhalb". Mit gerundeter Differenz hätte M3 nur 4 Ausschussteile, und der Fisher-Test ergäbe p = 0,033. H0 würde auch dann verworfen. Oben habe ich mit dem Code aus der Angabe gerechnet.
