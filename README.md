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

Der Lizenzstand der Fachinhalte und die separaten Lizenzen der enthaltenen
Abhängigkeiten sind in [LICENSE](LICENSE) beschrieben.
