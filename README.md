# ProjectX – Minecraft-Datapack

Die technische Dokumentation liegt im [Ordner `docs/`](docs/).

## Spielidee

- Eigenständiger, inkrementeller Story-Spielmodus für Julians Community. Minecraft dient als Spielplattform. Vorbilder sind Minecraft Elements und Stone Attack von SparkOfPhoenix.
- Nach dem Absturz eines fremden Schiffs breitet sich der Sternenfluch aus. Vier ehemals verfeindete Völker bündeln ihre Fähigkeiten und Handwerke, um die Ausbreitung einzudämmen und gemeinsam gegen die Fremden zu bestehen. Der ausführliche Storyentwurf steht in `ProjectX-Corruption.md` im Ordner der Testwelt.
- Fortschritt soll persönlich, pro Stamm und serverweit erfasst werden. Konkrete Ziele, Auslöser, Zahlen, Belohnungen und Rückmeldungen entstehen beim Entwurf der jeweiligen Funktionen.
- Abnahmeziel ist eine abgeschlossene Handlung, die sich rund spielen lässt und möglichst wenige Fehler enthält.

## Bestätigter Spieleinstieg

1. Ein Prolog stellt die vier Völker vor. Danach wählt jeder Spieler in einem Menü sein Volk. Das Menü zeigt die Vorteile und das Handwerk jedes Volkes.
2. Die Spieler starten in einem zerstörten Lager. Zwei Überlebende zeigen ihnen, wie sich der Sternenfluch in der Nähe ausbreitet. Die Spieler sollen das Lager schützen und die Ausbreitung aufhalten, bevor der Fluch es erreicht.
3. Für die erste Mission sammeln die Spieler Holz im toten Wald und Steine im gemeinsamen Steinbruch, um das Lager zu reparieren und abzusichern. Auf dem Weg zum Steinbruch greifen im Wald infizierte Tiere und Monster an. Von den Fremden hören die Spieler in diesem Abschnitt nur aus den Berichten der Überlebenden. Wer sich zu lange in einem befallenen Gebiet aufhält, verliert Lebenspunkte.
4. Überlebende tauschen Fundstücke mit Inschriften gegen gesammelte Materialien. Eines der vier Völker kann die Inschriften entziffern und so den Weg zum Boss aufzeigen. Im Wald und im Steinbruch treibt jeweils ein Boss den Sternenfluch an. Nach dem Sieg zieht sich der Fluch aus dem jeweiligen Gebiet zurück.

## Weitere Spielmechaniken

- Die erste Block-Collection nutzt einen sammelbaren Baublock im gemeinsamen Steinbruch. Der Steinbruch liegt außerhalb des persönlichen Farming-Space-Limits. Bruchstein und magisch nachwachsende Abbaublöcke sind Vorschläge für die Zielwelt.
- Erfüllte Ziele schalten weitere Funktionen frei und bringen die Handlung voran.
- Jede Endertruhe öffnet beim Interagieren das ProjectX-Menü.
- Die Bank ist ein persönliches Inventar zur Itemablage. Im Stammesshop bezahlen Spieler direkt mit farmbaren Items. Welche Items als Zahlungsmittel dienen, wird später festgelegt.

## Spielumgebung

- Das Datapack heißt ProjectX und verwendet den technischen Namespace `projectx`.
- Minecraft Java Edition, Release 26.3 laut Julian. Ziel ist ein Survival-Server für rund 20 Spieler ohne verpflichtende Client-Mods.
- Eine Dimension reicht als Ausgangspunkt. Eigene Dimensionen kommen infrage, wenn die Story oder die Stämme sie brauchen.
- Die Zielwelt wird separat gebaut. NPC-Standorte und weitere Kartenpositionen werden später festgelegt. „New World“ in der ATLauncher-Instanz „ProjectX“ dient als Testwelt.
- Spieltexte sind auf Deutsch (Deutschland). Ein Ressourcenpaket ist möglich. Assets liegen derzeit noch nicht vor.
- Eigene Items, NPCs und Boss-Mobs kommen infrage. Änderungen an Vanilla-Inhalten sind möglich, soweit ein Datapack sie umsetzen kann.
- Julian möchte die wichtigsten technischen Zusammenhänge verstehen, um bei der Fehlersuche mitarbeiten zu können.

## Arbeitsstand

In „New World“ wurde die positionsunabhängige Menüfunktion in Java 26.3 an einer zuvor unregistrierten Endertruhe geprüft. Rechtsklick und Wechsel zur persönlichen Bank funktionierten. Seitenwechsel, Wiederherstellung eines gelagerten Items nach erneutem Öffnen und der Umgang mit versehentlich eingelegten Items wurden ebenfalls im Einzelspieler geprüft. Verbindungsabbruch und gleichzeitige Nutzung durch mehrere Spieler ohne OP-Rechte stehen als Tests aus.

### Implementierte Funktionen

- Gemeinsamer Cobblestone-Testblock im Steinbruch bei `-2 56 10` in der Oberwelt von „New World“. Nach dem Abbau erscheint er nach 30 Spielticks (1,5 Sekunden bei 20 TPS) erneut. Ein gültiger Abbau mit Spitzhacke gibt einen normalen Cobblestone-Drop, `+1` auf dem persönlichen Scoreboard `px.cobblestone` und `+1` Minecraft-XP-Level. Die Abbau-Loot-Tabelle versieht ein kurzlebiges Signal mit der Spieler-UUID, damit nur der tatsächliche Abbauer die Belohnung erhält.
- Der persönliche Cobblestone-Zähler steht in der Endertruhe unter **Fortschritt → Collections → Cobblestone** im Tooltip.
- Jede Endertruhe zeigt das ProjectX-Menü in ihrem nativen 3×9-Inventar. Ein Goldbarren öffnet die Bank, ein Smaragd den Stammesshop und ein Buch den Fortschritt. Hauptseite, Stammesshop und Fortschritt verwenden unbenannte graue Glasscheiben.
- Die Bank öffnet sich in derselben Truhe und bietet 26 persönliche Lagerplätze. Der Zurück-Pfeil rechts unten führt zur Übersicht und bleibt ein Menü-Item. Liegt dort ein echtes Item, verschiebt das Pack es in ein freies Lagerfach. Bei 27 belegten Fächern bleibt der Bestand erhalten und der Pfeil erscheint, sobald ein Platz frei wird. Während einer Menüseite sichert das Pack den Bankbestand anhand der Spieler-UUID im Weltspeicher. Es prüft die Kopie vor und nach der Wiederherstellung.
- Stammesshop und Fortschritt haben Inventarseiten mit Zurück-Pfeil. Sortiment, Käufe und Fortschrittswerte folgen mit den jeweiligen Mechaniken.

### Zu bearbeitende Funktionen

| Funktion | Ziel | Stand |
| --- | --- | --- |
| Stammzugehörigkeit | Nach dem Prolog ein Volk wählen und den passenden Storystrang und Shop verfügbar machen | Auswahlmenü mit Vorteilen und Handwerken geplant |
| Endertruhen-Menü | Alle Endertruhen führen zu Bank, Stammesshop und Fortschrittsanzeige | Ohne OP im Mehrspieler testen |
| Bank | Persönliches Inventar zur Itemablage | Einzelspieler geprüft. Getrennte Bestände und Wiederherstellung nach Verbindungsabbruch testen |
| Stammesshop | Jeder Stamm erhält ein passendes Sortiment mit kaufbaren Items | Zahlung direkt mit farmbaren Items. Konkrete Items, Preise und Sortiment offen |
| Statistik und Fortschritt | Persönliche, stammweite und serverweite Werte erfassen und anzeigen | Scoreboards sind eine Idee von Julian. Zu erfassende Werte und Speicherregeln sind offen |
| Story und Ressourcen | Ressourcen für Lagerreparatur und Handel sammeln und Wald und Steinbruch vom Sternenfluch befreien | Einstieg, erste Sammelmission und Zugangsweg zum Boss sind konzipiert |
| Erste Block-Collection | Einen sammelbaren Baublock für die Basis verfügbar machen und den Sammelfortschritt erfassen | Ein Cobblestone-Testblock mit persönlichem Zähler, Respawn und XP-Level umgesetzt. Ausgestaltung für die spätere Karte und NPC-Freischaltung offen |
| Farming Spaces | Jeder Spieler hat ein eigenes Limit für Farming Spaces | Höhe des Limits und Art der persönlichen Plätze offen. Der gemeinsame Steinbruch liegt außerhalb des persönlichen Limits |
| Kartenintegration | NPCs und weitere Kartenpunkte in der späteren Custom-Welt platzieren | Positionen folgen mit der Karte |

## Weitere offene Entscheidungen

- Identität, Vorteile und Handwerke der vier Völker sowie die Zuordnung der Fähigkeit, Inschriften zu entziffern
- Zeitpunkt für die Ankunft des ersten befallenen Wanderers und Darstellung der Ausbreitung des Sternenfluchs. Warped-Blöcke sind eine mögliche Darstellung.
- Freischaltung der ersten Block-Collection und die nächste freigeschaltete Funktion
- Verhalten beim Tod, beim Wiedereinstieg, bei Stammwechseln und bei Updates oder Entfernung des Packs
- Admin-Befehle, Berechtigungen und Reset-Verhalten bei konkretem Bedarf

## Endertruhe testen

1. Prüfe mit `/datapack list enabled`, ob `file/ProjectX` aktiv ist. Lade Änderungen mit `/reload`.
2. Platziere eine beliebige Endertruhe. Die Menüfunktion gilt für bestehende und neu platzierte Endertruhen ohne Einrichtung. Beim Aktualisieren räumt das Pack die markierten Hilfsentitäten der alten Stationslogik beim Laden ihrer Chunks auf.
3. Rechtsklicke die Truhe, wähle den Goldbarren und verschiebe einen Stapel zwischen Bank und Spielerinventar. Klicke den Pfeil rechts unten und öffne die Bank erneut. Prüfe, dass der Bestand erhalten bleibt und der Pfeil weder am Cursor noch im Spielerinventar liegt. In Java 26.3 wurde außerdem geprüft, dass ein mit dem Pfeil getauschtes Item in ein freies Bankfach verschoben wird.
4. Prüfe im Mehrspieler, ob zwei Spieler gleichzeitig getrennte Lager benutzen können. Verlasse den Server mit geöffneter Übersicht und prüfe nach der Rückkehr den persönlichen Bestand.

Wird die Truhe auf einer Menüseite geschlossen, bleibt der persönliche Bestand im Weltspeicher gesichert. Beim nächsten Öffnen einer Endertruhe verarbeitet das Pack die alte Sitzung und zeigt wieder die Übersicht. Vor der Deaktivierung können Admins offene Sicherungen mit `/data get storage projectx:enderchest backups` prüfen und bei angemeldeten Spielern mit `/execute as @a[tag=projectx.ender_menu] at @s run function projectx:enderchest/restore` wiederherstellen.

Die Testwelt verwendet den Git-Arbeitsordner unter `New World/datapacks/ProjectX` direkt.

## Steinbruch testen

Der Testblock steht in der Oberwelt bei `-2 56 10` nahe der Endertruhe. Die Funktion `/function projectx:quarry/setup` richtet ihn in einem geladenen Chunk ein. Mit dem festen Teststandort sind Einrichtung und Zusatzpool in der Cobblestone-Loot-Tabelle verknüpft.

Baue den Steinbruchblock im Survival-Modus mit einer Spitzhacke ab. Prüfe den Respawn und den Levelzuwachs. Öffne anschließend die Endertruhe und halte den Mauszeiger unter **Fortschritt → Collections** auf den Cobblestone. Regulärer Cobblestone an anderen Positionen trägt nichts zu dieser Collection bei.

## Pflege

Zu Beginn weiterer Arbeiten am Datapack diese Datei lesen. Bestätigte Entscheidungen, offene Aufgaben und den Fortschritt nach jedem relevanten Arbeitsschritt aktualisieren. Implementierte Funktionen erst nach tatsächlicher Umsetzung in die entsprechende Liste eintragen. Prüfergebnisse und bekannte Fehler ergänzen, sobald es welche gibt.
