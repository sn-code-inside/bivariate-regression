# Bivariate Regression und Korrelation – R-Code

Dieses Repository enthält den R-Code zu den Praxisbeispielen und Abbildungen des Bandes
*Bivariate Regression und Korrelation* von Marco Giesselmann, erschienen in der Reihe
*Quantitative Sozialforschung* (Springer VS).

**Webseite:** https://sn-code-inside.github.io/bivariate-regression/

Die Webseite zeigt jedes Praxisbeispiel mit Code, Ausgabe und Erläuterung. Wer selbst mit dem
Code arbeiten möchte, lädt dieses Repository als R-Projekt herunter.

## Inhalt

| Ordner / Datei | Inhalt |
|---|---|
| `01_Beispielanwendungen` | Die sechs kommentierten Praxisbeispiele (Kursdaten und ESS) |
| `02_Illustrationen` | Code zu den übrigen Abbildungen des Bandes |
| `Daten` | Datensätze (siehe `Daten/README.md`) |
| `Referenzen` | Literaturangaben (`.bib`) und Zitierstil (APA) |
| `docs` | Die fertige Webseite (wird mit `quarto render` erzeugt) |
| `index.qmd` | Startseite der Webseite |
| `_quarto.yml` | Einstellungen für Webseite und Navigation |

### Praxisbeispiele

Kursdaten (Befragung von Studierenden, geringe Fallzahl, zur Demonstration der Grundlagen):

- `polpos_age_kurs.qmd` – Alter und politische Position: Streudiagramm, Residuen
- `lifesat_lifesat_kurs_r2.qmd` – Lebenszufriedenheit im Vorjahresvergleich: R² und Varianzkomponenten

European Social Survey, Welle 8, Teilstichprobe Schweiz:

- `mig_bild_ess.qmd` – Bildung und Migrationswertschätzung: Visualisierung, Regressionsoutput
- `statusvater_sohn_ess_r2.qmd` – Bildungsherkunft und eigene Bildung: Erklärungskraft, Vorhersageband
- `klima_alter_ess_nonlin.qmd` – Alter und Klimaverantwortung: quadratische Regression
- `polintr_educ_log.qmd` – Bildung und politisches Interesse: logarithmische Regression

### Illustrationen

- `simulationen.qmd` – Abbildungen mit simulierten Daten (R², Korrelation, Zusammenhangsformen)
- `illustrationen_daten.qmd` – Abbildungen mit weiteren Datensätzen (Kantone, ESS-Mittelwerte)

## Selbst mit dem Code arbeiten

1. Das Repository über *Code → Download ZIP* herunterladen und entpacken.
2. Die ESS-Daten herunterladen und in den Ordner `Daten` legen (siehe `Daten/README.md`).
3. Die `.Rproj`-Datei in RStudio öffnen. Alle Pfade im Code laufen über `here()` und gehen vom
   Ordner dieser Datei aus; ein `setwd()` ist nicht nötig.
4. Eine `.qmd`-Datei öffnen und auf *Render* klicken.

Voraussetzungen: R ab Version 4.1 und Quarto ab Version 1.3 (in RStudio enthalten). Die
benötigten Packages installiert jedes Dokument zu Beginn selbst, sofern sie fehlen. Der Code
setzt mindestens `ggplot2` 3.5 und `dplyr` 1.1 voraus.

## Webseite aktualisieren

Im Terminal von RStudio:

```bash
quarto render
```

Danach alle Änderungen, auch im Ordner `docs`, committen und pushen. GitHub Pages
aktualisiert die Seite nach wenigen Minuten. Zum Rendern müssen die ESS-Daten lokal im
Ordner `Daten` liegen; sie werden durch `.gitignore` nie mit hochgeladen.

## Zitation und Lizenz

Die Literaturverzeichnisse der einzelnen Seiten stammen aus `Referenzen/ref_packages.bib`
(R-Packages, erzeugt mit `Referenzen/bib_erzeugen.R`) und `Referenzen/literatur.bib`.

Der Code steht unter der MIT-Lizenz (siehe `LICENSE`). Für die Daten des Bundesamts für
Statistik und die aggregierten ESS-Daten gelten die Nutzungsbedingungen der jeweiligen Quelle.
