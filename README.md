# Analysis I · HS 2025

Typst-Neusatz von Loris Hliddals Überarbeitung der Zusammenfassung von Max Schaldach.

## Build

Mit Typst 0.15.1 und Make entsteht `analysis1_hs2025_hliddal.pdf`.
Für die PDF-Prüfung mit `make check` wird zusätzlich `pdfinfo` aus Poppler
benötigt. Das Hliddal Typst-Template und die Schriften liegen unter
`vendor/`. Die Prüfsummen stehen in `.github/zsf-build.json`.

```sh
make build
make check
```

## Lizenz

Die eigenen Beiträge von Loris Hliddal stehen unter CC BY-SA 4.0.
Die Vorlage von Max Schaldach und die daraus übernommenen Abbildungen
behalten ihre jeweiligen Rechte. Das Typst-Template und die Schriften
haben separate Lizenzen. Details stehen in [LICENSE](LICENSE).
