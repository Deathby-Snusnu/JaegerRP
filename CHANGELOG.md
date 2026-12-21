# Changelog

## Aktueller Quellstand: 0.7.6 (unveröffentlicht)

Optionale persönliche Textpriorität pro Charakter/App: `/jrp personal chance [0-100]` (ohne Zahl: Status). 100 = persönliche Pools bevorzugen und bisherige Standard-Fallbacks (voreingestellt), 0 = nur Standard, 1–99 = gewichtete Quellenwahl mit Rückfall auf die jeweils andere verfügbare Quelle. Gilt jeweils für normale RP-Texte, Ambient und innerhalb des bestehenden MusicRP-Zufallschecks. Vorhandene lokalisierte und ältere persönliche Pools bleiben unverändert; keine Migration, keine Charakternamen, kein neuer Chat-Ausgabeweg. Die Priorität ist keine zusätzliche Chat-Auslösewahrscheinlichkeit.

## Historischer Quellstand: 0.7.5 (unveröffentlicht)

Persönliche Ambient- und MusicRP-Texte verwenden weiterhin die bestehenden, charaktergebundenen `personalTextsByLocale`-Pools. Ambient: `AMBIENT_DEFAULT`, optional kategorienbezogen `AMBIENT_<KATEGORIE>`. MusicRP: `MUSIC_<ZAUBERSCHLÜSSEL>` nach bestandenem bestehendem MusicRP-Aktivierungs- und Zufallscheck. Reguläre persönliche Zaubertexte behalten Vorrang; fehlende oder ungültige persönliche Sonderpools fallen auf die bisherigen Sammlungen zurück. Kein neuer automatischer Chatversand, keine Migration und keine fest verdrahteten Charakternamen.

## Historischer Quellstand: 0.7.4 (unveröffentlicht)

Charaktergebundene RP-Texte: optionales, sprachbezogenes `personalTextsByLocale` in der bestehenden `JaegerRP_CharacterDB` (deDE/enUS/frFR). Gültiger persönlicher Pool der aktuellen RP-Ausgabesprache hat Vorrang, danach vorhandener sprachunabhängiger `personalTexts`-Pool und die reguläre Textauswahl. Keine Migration oder Löschung der alten Daten; fehlende/ungültige neue Pools fallen zurück. Keine automatische Chat-Ausgabe. Editor-Verwaltung und Live-Abnahme folgen separat.

## Historischer Quellstand: 0.7.3 (unveröffentlicht)

Sprachharmonisierung (RPAddOns #30): individuelle lokale Hilfe-, Status-, Debug-, Listen- und Fehlermeldungen nach Client-Sprache DE/EN/FR, einschließlich vorhandener Warn-/Fehlerpfade. Technische Kennungen, Befehlsgrammatik und RP-Ausgabesprache bleiben unabhängig. Keine Änderung an RP-Texten, Chatversand, Zaubererkennung, Makros oder SavedVariables. Quiet Login unverändert. Automatisierte Tests; Live-Abnahme offen.

## Historischer Quellstand: 0.7.2 (unveröffentlicht)

Quiet Login: optionaler, charakterbezogener Modus über RPChatMod; nur Login-Zeilen fremder Klassen werden unterdrückt. Ohne kompatibles RPChatMod, bei unbekannter Klasse oder deaktivierter Einstellung bleibt die Meldung sichtbar. Warnungen und Fehler bleiben immer sichtbar. Keine Änderungen an RP-Texten, Chatversand oder Makros. Live-Abnahme offen.

## Historischer Quellstand: 0.7.1 (unveröffentlicht)

Einheitliche lokale Lade-, Hilfe- und Statusmeldungen (RPAddOns #30). Eine Login-Zeile mit TOC-Version (moderne/Legacy-API, sonst ?), Klassenfarbe, geladen/inaktiv und tatsächlichem Hilfebefehl. DE/EN/FR für Login und gemeinsame Status-/Debug-Texte nach Client-Sprache; RP-Ausgabesprache unabhängig. Standalone-Helfer, keine neue Abhängigkeit oder Änderung an Chatversand, RP-Texten, SavedVariables oder Makros. Ältere individuelle Diagnose-/Fehlermeldungen bleiben in ihrer bisherigen Sprache. Prüfen im Live-Client steht aus.

Aenderungen an JaegerRP werden in dieser Datei dokumentiert.

## Historischer Quellstand: 0.7.0 (unveröffentlicht)

- Alle 58 Zauberbuchschlüssel mit zwei individuellen Originalvarianten pro Sprache vertieft; vorhandene 58 Zauberbuch-Einträge und sämtliche manuellen Schlüssel erhalten.
- Neun vorhandene Volksprofile mit jeweils drei neuen Fähigkeitspaaren (CALL_PET, AIMED_SHOT, MEND_PET) sowie individuellen PET-Ambient-Paaren. Allgemeines PET-Motiv bleibt im allgemeinen Pool statt in alle Rassenpools kopiert zu werden.
- Elf weitere Ambient-Kategorien und sechs MusicRP-Pools je Sprache erweitert; Rapid-Fire-Musiktexte waffenneutral formuliert.
- Fest codierten Begleiternamen und Bär-Annahme im Zwergen-Ambient sowie ausgewählte waffenspezifische Allgemeintexte bereinigt; getrennte Bogen-/Schusswaffen-Ambient-Pools erhalten.
- Keine neuen Events, Spell-IDs oder Änderungen an Zielauflösung, persönlichen Texten und SavedVariables.

## Historischer Quellstand: 0.6.2 (unveröffentlicht)

- Version `0.6.2` entspricht der TOC.
- Gemeinsame Konsolenhilfe, Status, Debug, Rassentextchance und lesende Abfragen. Keine Änderung der Textpools oder SavedVariables.

## Historischer Quellstand: 0.6.1 (unveröffentlicht)

- Dreisprachige zusätzliche RP-Stimmen für Tierbegleiter, Bögen und Schusswaffen (PR #12); vorhandene Texte und Fähigkeiten bleiben erhalten.
- Version `0.6.1` entspricht der TOC. Ingame-Abnahme bleibt separat erforderlich.

## Historischer Quellstand: 0.6.0 (unveröffentlicht)

- Alle 58 Forever-Jäger-Zauber mit expliziter Zielkategorie versehen; 44 zuvor fehlende allgemeine RP-Schlüssel in deDE, enUS und frFR mit individuellen Ansagen und /me-Emotes ergänzt.
- Kulturelle Sprachstile für acht spielbare Jägervarianten plus neutralen Skyborne-Fallback eingeführt; die Hohe Ordnung und Windformer verwenden unterschiedliche Stimmen.
- Sieben zusätzliche Ambient-Kategorien (Wetter, Proviant, Trophäe, Bogen, Schusswaffe, Wache, Reise) und neue volksspezifische Lager-/Begleitertexte ergänzt. Keine Ausgabe durch OnUpdate.
- Unspezifische automatische Füllsätze in den Expansion-Dateien abgeschaltet. Übrig gebliebene englische und französische Platzhalter für Nachtelfen wurden durch kreative Texte ersetzt.
- Persönliche Texte, Standardwerte, Chatkanäle und gespeicherte Einstellungen behalten ihren Vorrang. Zielnamen werden nur bei passenden Fähigkeiten verwendet.
- Vollständige Lua- und Python-Regressionstests für Sprach-/Rassenabdeckung, Ladereihenfolge, Emotes und Zielschutz ergänzt.

## Historischer Quellstand: 0.5.1

- `RAPTOR_STRIKE` als allgemeiner, dreisprachiger Nahkampf-Textpool ergänzt. Die bisher ausschließlich für Nachtelfen vorhandenen Rassentexte bleiben erhalten. Regressionstests prüfen Zwerge mit und ohne Ziel und alle drei Sprachen.

- Versionsangabe aktualisiert und gemeinsame Dokumentationslinks fuer
  einzelne AddOn-Checkouts erlaeutert.

## [0.5.0] - 2026-10-26

### Dokumentation

- TOC-Version, Selbst-/Begleiterziele, strukturierte Textauswahl,
  persoenlicher Fallback und gemeinsame Dokumentationsverweise aktualisiert.

### Hinzugefuegt (0.5.0)

- Dynamische Schluessellisten mit `/jrp list`, `/jrp list racial` und
  `/jrp list all` ergaenzt.
- Zusaetzliche englische und franzoesische Rollenspieltexte fuer
  `RAPTOR_STRIKE` ergaenzt.

### Weitere Aenderungen (0.5.0)

- Zielaufloesung unterscheidet aktuelle Ziele, Selbst- und
  Begleiterfaehigkeiten. Selbstfaehigkeiten verwenden keinen Zielnamen;
  MEND_PET, REVIVE_PET und FEED_PET verwenden nur den Begleiter.
- Gemeinsame Kernfunktionsnamen und Modulkonventionen mit den anderen AddOns
  abgestimmt; Jaeger-spezifische Text- und Emote-Ablaufe bleiben erhalten.

## [0.4.0] - 2026-10-14

### Geaendert (0.4.0)

- Einheitliche Textauswahl und Fallback-Logik.
- Personaltexte fallen bei unbrauchbarem Pool sauber auf Locale-Texte zurueck.
- Erweiterter DE/EN/FR-Textvorrat.

## [2026-10-11] Sprachwahl

### Hinzugefuegt (2026-10-11)

- RP-Ausgabesprache pro Charakter: `deDE`, `enUS` oder `frFR`.
- Sprachdateien unter `locales/<locale>/`; Deutsch dient fuer fehlende
  aeltere Textpools als Fallback.
- Befehle `language` und `lang` zur Auswahl der RP-Ausgabesprache.

### Geaendert (2026-10-11)

- Locale-Tabellen werden robust einzeln initialisiert.
- Eine Sprache kann nur aktiviert werden, wenn ihre Dateien geladen wurden.

## [0.3.0] - 2026-10-09

### Hinzugefuegt (0.3.0)

- Rassenspezifische Texte fuer `HUNTERS_MARK` und `TRACKING` bei Zwergen,
  Nachtelfen, Orcs, Tauren und Trollen.
- Regressionstests fuer Prioritaet, Rassen-Fallback und Scourge-Alias.

### Geaendert (0.3.0)

- Rassentexte werden zwischen eigenen Charaktertexten und allgemeinen
  Jaegertexten ausgewaehlt; Scourge wird als Undead behandelt.

## [0.2.0] - 2026-10-09

### Hinzugefuegt (0.2.0)

- Gemischte RP-Ausgabe aus gesprochenen Texten und echten `/me`-Emotes.
- `*...*` als Emote-Markierung in der Textdatenbank; Markierungen werden
  vor der Ausgabe entfernt.
- Erweiterte Textpools fuer Angriffe, Begleiter, Fallen, Aspekte,
  Aufklaerung, Nahkampf und Abschluss.
- Tests fuer `/say`/`/me`, Emote-Markierungen und persoenliche Textschluessel.
- Nur in `personalTexts` vorhandene Schluessel werden von `/jrp list`
  beruecksichtigt.

### Geaendert (0.2.0)

- Fernkampftexte sind waffenneutral fuer Bogen, Armbrust und Schusswaffen.
- RP-Texte unterscheiden staerker zwischen Gesprochenem und sichtbarer
  Handlung; Begleitertexte betonen die Beziehung zwischen Jaeger und Tier.
- `EMOTE` ist kein manuell einstellbarer Sprachkanal mehr. Markierte Texte
  werden automatisch als `/me` gesendet.
- Hilfe, Statusausgabe und README an das Textsystem angepasst.
- Addon-Version auf `0.2.0` erhoeht.

### Behoben (0.2.0)

- `JaegerRP_CharacterDB.personalTexts` wird bei der Textauswahl ausgewertet.
- Fehlerhafte oder leere Emote-Markierungen werden nicht gesendet.
- Textlaenge wird nach dem Entfernen der Emote-Markierung geprueft.

## [0.1.0] - 2026-10-09

### Hinzugefuegt (0.1.0)

- Grundstruktur mit TOC-Metadaten, `/jrp`-Befehlen und
  `JaegerRP_CharacterDB`.
- Eigene Textpools fuer Jaegerfaehigkeiten, Begleiter und Fallen sowie
  Textschluessel fuer Aspekte des Falken, Geparden und Affen.
- Konfigurierbarer Chatkanal, Charaktereinstellungen und Regressionstests.

## Ambient-Erweiterung (21.10.2026)

Klassen- und rassenspezifisches, dreisprachiges Ambient-System; Konfiguration mit `/jrp ambient`. Details in `AMBIENT.md`.

## Ambient-Textausbau (21.10.2026)

- Sechs neue Varianten je allgemeiner Kategorie und weitere Rassentexte; Dwarf/PET neu. Keine Aenderung an den Ambient-Triggern oder SavedVariables.
