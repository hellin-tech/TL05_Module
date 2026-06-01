# T-05: Terraform Module

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new?quickstart=1)

## NovaTech-Szenario
Die NovaTech-Terraform-Codebasis wächst: API-Server, Datenbank, Monitoring — alles in einer riesigen `main.tf`. Tom kopiert Blöcke für neue Services per Copy-Paste. Nina erkennt das Anti-Pattern: "Wir brauchen wiederverwendbare Module, genau wie Funktionen im Code!"

## Lernziele
- Terraform Module verstehen (Root Module vs. Child Module)
- Eigene Module erstellen mit Input/Output-Variablen
- Module-Struktur und Best Practices
- Module aufrufen und konfigurieren
- Module-Komposition für komplexe Infrastruktur

## 🚀 Schnellstart mit GitHub Codespaces

1. Klicke auf **"Open in GitHub Codespaces"**
2. Terraform und Docker sind vorinstalliert
3. Arbeite mit dem Docker-Provider — keine Cloud-Kosten!

## Aufgaben

### Aufgabe 1: Modul erstellen
Vervollständige das Modul in `aufgaben/modules/docker-service/` — ein wiederverwendbares Modul, das einen Docker-Container mit konfigurierbarem Image, Port und Namen erstellt.

### Aufgabe 2: Modul nutzen
Rufe das Modul in `aufgaben/main.tf` mehrfach auf, um verschiedene NovaTech-Services zu deployen.

### Aufgabe 3: Modul-Outputs verketten
Nutze Outputs eines Moduls als Input für ein anderes.

## Lösung
Die Musterlösungen findest du im Ordner `loesung/`.
