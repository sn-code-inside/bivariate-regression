# Literatureinträge für die verwendeten R-Packages
#
# Schreibt Referenzen/ref_packages.bib neu. Die Einträge (Version, Jahr) stammen
# aus den lokal installierten Packages; nach einem Update der Packages kann sich
# das Jahr ändern.


  library(here)

# R selbst ("base") und die Packages, die in den Dokumenten verwendet oder
# zitiert werden; labelled wird in einem Hinweis zitiert
  packages <- c("base", "binsreg", "dplyr", "ggeffects", "ggplot2", "haven",
                "here", "labelled", "patchwork", "sjPlot")

# Fehlende Packages melden (write_bib() bricht sonst mit Fehler ab)
  fehlend <- setdiff(packages[packages != "base"],
                     installed.packages()[, "Package"])
  if (length(fehlend) > 0) {
    stop("Bitte zuerst installieren: ", paste(fehlend, collapse = ", "))
  }

# .bib-Datei schreiben; Schlüssel nach dem Muster R-ggplot2
  # write_bib() übernimmt zusätzlich die Einträge aus citation() der Packages
  datei <- here("Referenzen", "ref_packages.bib")
  knitr::write_bib(packages, file = datei)

# Titel in Satzschreibung umwandeln (APA 7)
  eigennamen <- c("R", "Stata", "SAS", "SPSS", "Stan", "Bayesian", "Markdown")

  satzschreibung <- function(titel) {
    titel   <- sub("\\.$", "", titel)            # Schlusspunkt entfernen
    woerter <- strsplit(titel, " ", fixed = TRUE)[[1]]
    nach_dp <- c(FALSE, grepl(":$", head(woerter, -1)))
    behalten <- seq_along(woerter) == 1 |
                grepl("^.+[A-Z]", woerter) |
                sub("[[:punct:]]+$", "", woerter) %in% eigennamen
    neu <- ifelse(behalten, woerter, tolower(woerter))
    neu[nach_dp] <- paste0(toupper(substr(neu[nach_dp], 1, 1)),
                           substring(neu[nach_dp], 2))
    paste(neu, collapse = " ")
  }

  bib <- paste(readLines(datei, encoding = "UTF-8"), collapse = "\n")
  # title = {...} kann über zwei Zeilen gehen; Umbrüche durch Leerzeichen ersetzen
  muster  <- "(?<=\\n)(\\s*title = \\{)([^{}]*)(?=\\})"
  treffer <- gregexpr(muster, bib, perl = TRUE)
  regmatches(bib, treffer) <- lapply(regmatches(bib, treffer), function(t) {
    vapply(t, function(eintrag) {
      kopf  <- sub("\\{.*", "{", eintrag)
      titel <- gsub("\\s*\\n\\s*", " ", sub("^[^{]*\\{", "", eintrag))
      paste0(kopf, satzschreibung(titel))
    }, character(1), USE.NAMES = FALSE)
  })
  writeLines(bib, datei, useBytes = TRUE)
  
# Version und DOI ergänzen (APA 7)
  bib <- paste(readLines(datei, encoding = "UTF-8"), collapse = "\n")
  eintraege <- strsplit(bib, "\n(?=@)", perl = TRUE)[[1]]
  eintraege <- vapply(eintraege, function(e) {
    name <- regmatches(e, regexpr("(?<=title = \\{)[^:}]+(?=:)", e, perl = TRUE))
    if (!grepl("note = \\{R package version", e) ||
        length(name) == 0 || !name %in% packages) return(e)
    e <- sub("note = \\{R package version ([^}]+)\\}", "version = {\\1}", e)
    if (!grepl("doi = ", e)) {
      e <- sub("(\n\\s*)(url = )",
               paste0("\\1doi = {10.32614/CRAN.package.", name, "},\\1\\2"), e)
    }
    e
  }, character(1), USE.NAMES = FALSE)
  writeLines(paste(eintraege, collapse = "\n"), datei, useBytes = TRUE)
