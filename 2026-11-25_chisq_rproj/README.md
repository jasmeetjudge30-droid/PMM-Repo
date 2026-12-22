# Schulübung: Festigung Chi-Quadrat-Test (`dreifach.csv`)

Skript: [analyse.R](analyse.R), Projekt: `2026-11-25_chisq_rproj.Rproj`, Daten: `assets/dreifach.csv`

## Kreuztabelle (Toleranz ± 0,15 mm um 10,00 mm, gerundet auf 10 Nachkommastellen)

| | ausserhalb | in_Toleranz | Summe |
|---|---:|---:|---:|
| M1 | 0 | 111 | 111 |
| M2 | 0 | 117 | 117 |
| M3 | 12 | 108 | 120 |
| **Summe** | **12** | **336** | **348** |

Von 360 Zeilen fehlen 12 Messungen (`NA`), übrig bleiben 348 gültige Werte.

## Ergebnisse

- **Chi-Quadrat-Unabhängigkeitstest:** X² = **23,614**, df = **2**, p-Wert = **7,451e-06** (Warnung: `Chi-Quadrat-Approximation kann inkorrekt sein`)
- **Exakter Fisher-Test:** p-Wert = **4,074e-06**

### Erwartete Häufigkeiten

| | ausserhalb | in_Toleranz |
|---|---:|---:|
| M1 | 3,83 | 107,17 |
| M2 | 4,03 | 112,97 |
| M3 | 4,14 | 115,86 |

### Chi-Quadrat-Beiträge je Zelle

| | ausserhalb | in_Toleranz |
|---|---:|---:|
| M1 | 3,83 | 0,14 |
| M2 | 4,03 | 0,14 |
| M3 | 14,94 | 0,53 |

## Einordnung

- Alle drei erwarteten Häufigkeiten in der Spalte `ausserhalb` liegen noch unter 5 (3,83 / 4,03 / 4,14), deshalb warnt R weiterhin vor der Näherung.
- Der exakte Fisher-Test bestätigt aber mit p = 4,074e-06 eindeutig, dass Maschine und Ausschuss zusammenhängen (H₀ wird verworfen).
- Den größten Beitrag liefert wieder **M3 außerhalb** (14,94).
- Durch `round(abs(masse_mm - 10), 10) > 0.15` werden Gleitkomma-Rundungsfehler genau an der Toleranzgrenze (10,15 mm) vermieden.
