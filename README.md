# zettel

[Dein Einkaufszettel](https://deineinkaufszettel.de) auf der Kommandozeile
und als MCP-Server für Agenten: Einkaufslisten, Kassenbons und Produkte.

## Installieren

```sh
brew install stephanschmidt/zettel/zettel
```

Läuft mit Homebrew auf macOS (Apple Silicon und Intel) und Linux.
Aktualisieren mit `brew upgrade zettel`.

Ohne Homebrew: das Archiv für dein System aus den
[Releases](https://github.com/StephanSchmidt/homebrew-zettel/releases/latest)
entpacken und `zettel` in den `PATH` legen. Die Linux-Binaries sind statisch
gelinkt und laufen auf jeder Distribution. Auf dem Mac braucht ein im Browser
geladenes Binary vorher `xattr -d com.apple.quarantine zettel`.

## Anmelden

Auf [deineinkaufszettel.de](https://deineinkaufszettel.de) unter
„Zugang für CLI oder Agent“ einen Token erstellen, dann:

```sh
zettel login https://deineinkaufszettel.de
```

`zettel` ohne Befehl zeigt alle Befehle mit Beispielen.

## Für Agenten

`zettel mcp` ist ein MCP-Server auf stdin/stdout. In Claude Code zum Beispiel:

```sh
claude mcp add einkaufszettel -- zettel mcp
```

Codex, Claude Desktop und eine Anleitung, der ein Agent Schritt für Schritt
folgen kann: [deineinkaufszettel.de/installieren](https://deineinkaufszettel.de/installieren).
