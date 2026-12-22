# Daten

In diesem Ordner liegen die Datensätze, die von den Skripten eingelesen werden.

| Datei | Inhalt | Im Repository enthalten |
|---|---|---|
| `kursdaten.dta` | Befragung von Studierenden der Universität Zürich, 37 Fälle | ja |
| `ESS8e02_3.dta` | European Social Survey, Welle 8, Edition 2.3 | nein, selbst herunterladen |
| `kantone.rds` | Kantonale Indikatoren des Bundesamts für Statistik (2019) | ja |
| `lifesat_alter.rds` | Altersbezogene Mittelwerte der Lebenszufriedenheit, ESS 2004–2016 | ja |

## ESS-Daten herunterladen

Die ESS-Daten dürfen nicht weitergegeben werden, sie sind deshalb nicht Teil des Repositories.
Der Bezug ist kostenlos und dauert wenige Minuten:

1. Auf [ess.sikt.no](https://ess.sikt.no/) registrieren und anmelden.
2. ESS Round 8, Edition 2.3 auswählen und im **Stata-Format** herunterladen.
3. Die Datei `ESS8e02_3.dta` in den Daten-Ordner legen.

Die Skripte erwarten genau diesen Dateinamen. Andere Versionen produzieren möglicherweise 
unterschiedliche Ergebnisse; alle Resultate beziehen sich auf Edition 2.3.

## Variablen der Zusatzdatensätze

`kantone.rds` (26 Zeilen, eine je Kanton):

- `kanton` – Kantonskürzel
- `einw_mig` – AusländerInnenanteil in Prozent
- `stgb` – Straftaten je 1000 Einwohnende
- `einw_km` – Einwohnende je Quadratkilometer

`lifesat_alter.rds` (eine Zeile je Altersjahr):

- `Age` – Alter in Jahren
- `lifesat` – mittlere Lebenszufriedenheit in diesem Altersjahr
