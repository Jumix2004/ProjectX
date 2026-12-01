# Projektgedächtnis – Minecraft-Datapack

## Spielidee

- Eigenständiger, inkrementeller Story-Spielmodus für Julians Community. Minecraft dient als Spielplattform. Vorbilder sind Minecraft Elements und Stone Attack von SparkOfPhoenix.
- Die Handlung spielt in einem Fantasy-Setting. Eine Bevölkerung aus verschiedenen Stämmen steht vor einem gemeinsamen Problem. Spieler sammeln Ressourcen, erzielen Fortschritte und treiben damit ihren jeweiligen Storystrang voran.
- Fortschritt soll persönlich, pro Stamm und serverweit erfasst werden. Konkrete Ziele, Auslöser, Zahlen, Belohnungen und Rückmeldungen entstehen beim Entwurf der jeweiligen Funktionen.
- Abnahmeziel ist eine abgeschlossene Handlung, die sich rund spielen lässt und möglichst wenige Fehler enthält.

## Bestätigter Spieleinstieg

1. Ein NPC führt neue Spieler in den Spielmodus ein.
2. Die erste Collection dreht sich um einen sammelbaren Block. Spieler können den gesammelten Block verwenden, um ihre Basis zu bauen. Alle Stämme nutzen für die erste Collection denselben Steinbruch. Der Spielstart findet außerhalb des Steinbruchs statt. Der genaue Startort und der Weg zum Steinbruch sind offen. Er zählt nicht zum persönlichen Farming-Space-Limit. Vorgeschlagen sind Bruchstein und magisch nachwachsende Abbaublöcke.
3. Erfüllte Ziele schalten weitere Funktionen frei und bringen die Handlung voran.
4. Jede Endertruhe öffnet beim Interagieren das ProjectX-Menü.
5. Die Bank ist ein persönliches Inventar zur Itemablage. Jeder Spieler hat sein eigenes Lager. Im Stammesshop bezahlen Spieler direkt mit farmbaren Items. Welche Items als Zahlungsmittel dienen, wird später festgelegt.

## Spielumgebung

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
| Stammzugehörigkeit | Spieler einem Stamm zuordnen und den passenden Storystrang und Shop verfügbar machen | Regeln offen |
| Endertruhen-Menü | Alle Endertruhen führen zu Bank, Stammesshop und Fortschrittsanzeige | Ohne OP im Mehrspieler testen |
| Bank | Persönliches Inventar zur Itemablage | Einzelspieler geprüft. Getrennte Bestände und Wiederherstellung nach Verbindungsabbruch testen |
| Stammesshop | Jeder Stamm erhält ein passendes Sortiment mit kaufbaren Items | Zahlung direkt mit farmbaren Items. Konkrete Items, Preise und Sortiment offen |
| Statistik und Fortschritt | Persönliche, stammweite und serverweite Werte erfassen und anzeigen | Scoreboards sind eine Idee von Julian. Zu erfassende Werte und Speicherregeln sind offen |
| Story und Ressourcen | Ressourcen in Fortschritt für Stammesgeschichten und das gemeinsame Ziel umsetzen | NPC-Einstieg und erste Block-Collection festgelegt. Konflikt und konkrete Ziele offen |
| Erste Block-Collection | Einen sammelbaren Baublock für die Basis verfügbar machen und den Sammelfortschritt erfassen | Ein Cobblestone-Testblock mit persönlichem Zähler, Respawn und XP-Level umgesetzt. Ausgestaltung für die spätere Karte und NPC-Freischaltung offen |
| Farming Spaces | Jeder Spieler hat ein eigenes Limit für Farming Spaces | Höhe des Limits und Art der persönlichen Plätze offen. Der gemeinsame Steinbruch liegt außerhalb des persönlichen Limits |
| Kartenintegration | NPCs und weitere Kartenpunkte in der späteren Custom-Welt platzieren | Positionen folgen mit der Karte |

## Weitere offene Entscheidungen

- Gemeinsames Problem, Anzahl und Identität der Stämme, Stammwahl und Zusammenarbeit
- Freischaltung der ersten Collection und die nächste freigeschaltete Funktion. Inhalt und Geltungsbereich des ersten Ziels werden später festgelegt.
- Packname ProjectX, technischer Namespace `projectx`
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
