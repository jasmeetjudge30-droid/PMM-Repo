# HÜ 2026-12-16: Praxistest Bäckerei & Studierende

Skripte: [analyse.R](analyse.R), [studierende.R](studierende.R) · Projekt: `2026-12-16_hue_baeckerei.Rproj` · Excel: [baeckerei.xlsx](baeckerei.xlsx)

## Aufgabe 1 — Kreuztabelle und Test (`daten/teiglinge.csv`)

Eingelesen mit `read_csv2("daten/teiglinge.csv")` (Trennzeichen `;`, Dezimalkomma `,`). Sollgewicht 80 g, Toleranz ± 1,5 g, 8 fehlende Werte (`NA`), daher 392 gültige Teiglinge.

| Linie | ausserhalb | in_Toleranz | Summe |
|---|---:|---:|---:|
| L1 | 6 | 92 | 98 |
| L2 | 8 | 89 | 97 |
| L3 | 6 | 93 | 99 |
| L4 | 19 | 79 | 98 |
| **Summe** | **39** | **353** | **392** |

- **X² = 13,331**, **df = 3**, **p-Wert = 0,003973** (ca. 0,0040)
- `baeckerei.xlsx` wurde mit allen Formeln ausgefüllt und liefert exakt dieselben Werte wie R.

---

## Deine Antworten

### Aufgabe 3

**3a** (2 P) Notiere den p-Wert aus Aufgabe 2 (df = 3) und die p-Werte aus Versuch 1 (df = 1 und df = 6). Erkläre, warum sich der p-Wert ändert, obwohl X² gleich bleibt.

```text
Bei X² = 13,331 ergeben sich folgende p-Werte:
- df = 1: p = 0,00026 (0,026 %)
- df = 3 (Aufgabe 2): p = 0,00397 (0,40 %)
- df = 6: p = 0,03807 (3,81 %)

Obwohl X² gleich bleibt, ändert sich der p-Wert, weil die Freiheitsgrade (df)
festlegen, an welcher Chi-Quadrat-Verteilung X² gemessen wird. In einer größeren
Tabelle mit mehr Zellen addieren sich schon rein zufällig mehr Zellbeiträge,
weshalb dort bei gleichem X² ein größerer p-Wert entsteht.
```

**3b** (2 P) Was zeigt Versuch 2? Nenne X² bei den verdoppelten Zahlen und erkläre, ob die Backlinien dadurch unterschiedlichere Ergebnisse liefern als vorher.

```text
Werden alle acht beobachteten Häufigkeiten verdoppelt (784 statt 392 Teiglinge),
verdoppelt sich auch X² genau auf 26,662 (2 × 13,331). Die Backlinien liefern
dadurch aber nicht unterschiedlichere Ergebnisse als vorher — die Prozentanteile
an Ausschuss je Linie bleiben exakt gleich. X² wächst allein wegen der größeren
Fallzahl.
```

**3c** (2 P) Denke dir eine zweite Bäckerei mit derselben Kreuztabelle der Größe nach (4 Zeilen, 2 Spalten), aber X² = 2,1. Lies mit der Tabelle ab, ob der p-Wert über oder unter 0,05 liegt. Wie lautet die Entscheidung über H₀, und was bedeutet sie für die vier Linien dieser Bäckerei, was nicht?

```text
Bei 4 Zeilen und 2 Spalten gilt df = (4 − 1) · (2 − 1) = 3. In der Tabelle liegt
der Grenzwert für p < 0,05 bei X² = 7,81. Da 2,1 deutlich kleiner als 7,81 ist,
liegt der p-Wert über 0,05. H₀ wird daher nicht verworfen (behalten). Das
bedeutet, es gibt keinen statistischen Beleg für einen Unterschied zwischen den
vier Linien — es beweist aber nicht sicher, dass alle vier Linien exakt gleich
gut arbeiten oder dass alle ausreichend wenig Ausschuss produzieren.
```

**3d** (2 P) In der Bäckerei gehen rund 392 Teiglinge in den Test ein, bei den Studierenden sind es rund 362 000. X² ist dort etwa 54 500, hier etwa 13. Heißt das, der Zusammenhang bei den Studierenden ist „4000-mal stärker"? Begründe mit den beiden Gründen, die X² größer machen.

```text
Nein, das heißt es nicht. X² wird nicht nur größer, wenn der Zusammenhang
stärker ist, sondern auch aus zwei anderen Gründen:
1. Größere Fallzahl: Bei rund 362 000 Studierenden statt 392 Teiglingen ist die
   Stichprobe fast 1000-mal so groß, was X² entsprechend stark aufbläst.
2. Größere Tabelle (mehr Zellen / höheres df): Die Studierendentabelle hat
   10 × 6 = 60 Zellen (df = 45), die Bäckereitabelle nur 4 × 2 = 8 Zellen (df = 3).
   Mehr Zellen liefern mehr Beiträge zur Summe X².
Deshalb darf man die bloßen X²-Werte beider Tabellen nicht direkt vergleichen.
```

### Aufgabe 4

**4a** (2 P) Nenne die Fachrichtung mit dem höchsten und die mit dem niedrigsten Frauenanteil im Bachelor, jeweils mit dem Prozentsatz.

```text
Den höchsten Frauenanteil im Bachelor hat „Gesundheit und Soziales" mit 76,9 %.
Den niedrigsten Frauenanteil im Bachelor hat „Informatik und Kommunikation" mit
20,4 %.
```

**4b** (3 P) Nenne drei Zellen mit der größten Abweichung. Schreibe zu jeder: Fachrichtung, Spalte, Abweichungswert und ob dort mehr oder weniger Studierende beobachtet werden als erwartet.

```text
Die drei Zellen mit den betragsmäßig größten Abweichungen (Residuen) sind:
1. Informatik und Kommunikation, Bachelor_männlich: +79,9 — hier werden deutlich
   mehr männliche Studierende beobachtet als erwartet.
2. Pädagogik, Bachelor_weiblich: +69,4 — hier werden deutlich mehr weibliche
   Studierende beobachtet als erwartet.
3. Technik und Ingenieurwesen, Bachelor_männlich: +69,4 — hier werden deutlich
   mehr männliche Studierende beobachtet als erwartet.
(Stark negativ sind z. B. Gesundheit und Soziales, Bachelor_männlich mit −56,5
und Pädagogik, Master_männlich mit −55,3 — dort sind es deutlich weniger als
erwartet.)
```

**4c** (3 P) Beschreibe in drei bis vier Sätzen das Muster: Welche Fachrichtungen sind von Frauen oder von Männern stärker besetzt als erwartet? Ändert sich das Muster vom Bachelor über den Master zum Doktorat?

```text
Die Geschlechterverteilung unterscheidet sich stark nach Fachrichtung
(X² = 54 506, df = 45, p < 2,2e-16). Frauen sind vor allem in Pädagogik
(70,5–77,4 %), Gesundheit und Soziales (53,7–76,9 %), Sozialwissenschaften sowie
Kunst und Geisteswissenschaften überdurchschnittlich vertreten. Männer dominieren
dagegen deutlich in Informatik und Kommunikation (Frauenanteil nur 20,4–22,7 %)
und Technik und Ingenieurwesen (29,8–33,1 %). Vom Bachelor über den Master zum
Doktorat bleibt dieses Grundmuster im Wesentlichen bestehen, allerdings sinkt der
Frauenanteil in vielen Fächern beim Doktorat spürbar (z. B. Gesundheit und
Soziales von 76,9 % auf 53,7 %, Naturwissenschaften von 52,5 % auf 40,5 % und
Kunst und Geisteswissenschaften von 65,7 % auf 55,3 %).
```

**4d** (2 P) Nenne zwei mögliche Erklärungen für das Muster. Schreibe dazu einen Satz, was der Chi-Quadrat-Test über die Ursachen *nicht* aussagt.

```text
Mögliche Erklärungen sind erstens gesellschaftliche Rollenbilder und
Sozialisation, die schon früh die Interessen und die Studienwahl beeinflussen,
und zweitens strukturelle Gründe wie die Vereinbarkeit von Familie und
wissenschaftlicher Karriere, die zu einem sinkenden Frauenanteil auf
Doktoratsebene beitragen können (oder unterschiedliche Berufs- und
Gehaltsaussichten in den Branchen). Der Chi-Quadrat-Test sagt über diese
Ursachen nichts aus: Er zeigt nur, dass ein statistischer Zusammenhang zwischen
Fachrichtung, Abschluss und Geschlecht besteht, nicht aber, warum er entsteht.
```
