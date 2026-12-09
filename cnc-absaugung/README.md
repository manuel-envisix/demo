# Envisix CNC · Staubabsaugung V1.1

**Prototyp, nicht an der realen Maschine erprobt.** Maße in mm. Spindel und Aluhalter in der Ansicht sind vereinfachte Referenzgeometrie, keine gescannten Bauteile.

## Änderung V1 → V1.1 (nur Schlauchanschlüsse)

| Bauteil | Anschluss | V1 | V1.1 |
|---|---|---:|---:|
| Gehäuseadapter | Poolschlauchseite | Buchse ID 38,5 | **Stecknippel Ø 30 außen** |
| Gehäuseadapter | Staubsaugerseite | Buchse ID 34,5 | **Buchse Ø 32 innen** |
| Saugstutzen | oberer Schlauchanschluss | Buchse ID 38,5 | **Stecknippel Ø 30 außen** |
| Saugstutzen | Befestigung am Spindelgehäuse | M5, Winkel, Ausrichtung | **unverändert** |
| Gehäuseadapter | Flansch Ø70 / Lochkreis Ø56 | unverändert | **unverändert** |

## Teile
- `Duese_V1.stl`: einteilige Düse, Stecknippel Ø30 oben, Luftöffnung schräg nach innen/unten. In Druckorientierung (Schlauchöffnung am Bett) exportiert.
- `Gehaeuseadapter_V1.stl`: Durchführung durch die Gehäusewand. Außenseite: Buchse ID 32 für Staubsauger-Endstück. Innenseite: Stecknippel Ø30 für Pool-/Saugschlauch. Außenstutzen durch passende Öffnung führen, Flansch von innen montieren. Flansch Ø70 x 5, 4 x Ø4,5 auf Lochkreis Ø56.
- `CNC_Absaugung.scad`: editierbares OpenSCAD-Original; Parameter oben (`hose_male_od`, `vacuum_female_id`), Teil auswählen, F6, STL exportieren.
- `Vorschau.png`: Referenzansichten der V1-Geometrie (vor der Anschluss-Anpassung).

## Eingabemaße
| Merkmal | Wert |
|---|---:|
| Schraube (Gewinde im Alu) | M5 |
| Bohrung in der Düse | 5,5 |
| Frontfläche zu Spindelachse | 40 |
| Breite der Frontfläche / Halter gesamt | 40 / 80 |
| Schraubenmitte bis Unterkante Spannmutter | 40 |
| Spannmutter Ø | 25 |
| Ansaugöffnung, elliptisch | 30 x 20 |
| Nennwandstärke | 3 |
| Poolschlauch-Stecknippel Außen-Ø | 30 |
| Einstecktiefe Schlauchnippel | 25 |
| Staubsauger-Buchse Innen-Ø | 32 |

45°-Rückläufe sind nur 2 mm tief; Verlauf, Halterdicke und Lage des benachbarten Klemmbolzens vor Ort prüfen. Die Düse reicht ca. 12,1 mm unter die Unterkante der Spannmutter. Bei kurzen Werkzeugen, hohen Spannern oder tiefen Taschen kann sie kollidieren; vorab mit dem montierten Werkzeug prüfen.

## Schlauch
Pool-/Saugschlauch auf den Ø30-Stecknippel schieben (typisch weicher Poolschlauch oder flexibler Saugschlauch mit passender Innenweite). Sitz mit Schelle sichern. Staubsauger-Endstück in die Ø32-Buchse stecken; tatsächlichen Außendurchmesser des Endstücks prüfen und bei Bedarf `vacuum_female_id` in OpenSCAD anpassen.

## Druck
PETG als Startpunkt, 0,2 mm Layer, 4–5 Wandlinien, 20–30 % Infill, 4–5 Deck-/Bodenschichten. Für die Düse ist die Schlauchöffnung auf dem Druckbett vorgesehen. Außenstützen unter Montagearm und schrägem Auslauf ggf. nötig. Für Adapter außen unter dem Flansch Stützstruktur; Zylinder auf der Außenseite (Staubsaugerbuchse) liegt auf dem Bett. Innenkanäle von Druckresten befreien. M5 mit großer Unterlegscheibe handfest montieren.

## Montage und Inbetriebnahme
1. Steckpassung am Ø30-Nippel und in der Ø32-Buchse prüfen; Maße ggf. in OpenSCAD anpassen.
2. Düse bei ausgeschalteter Spindel anschrauben. Freigang zu Spannmutter und Fräser mit ausreichend Abstand prüfen.
3. Gehäuseadapter in vorhandene geeignete Öffnung montieren, Fugen abdichten; keine Löcher durch Kabel oder elektrische Komponenten bohren.
4. Inneren Schlauch als lockeren Bogen nach oben führen, Zugentlastung oben am Gehäuse oder Maschinenportal befestigen.
5. Bei ausgeschalteter Spindel den gesamten Fahrbereich auf Kollisionen prüfen.
6. Absaugung separat testen. V1 ist eine punktuelle Düse ohne Bürsten.

## CAD-Prüfung
OpenSCAD CGAL: Düse und Adapter jeweils `Simple: yes`. Geometrisch geprüfter Prototyp, keine Aussage über reale Passung, Festigkeit, Druckerfolg oder Absaugleistung.
