# Wat is er nieuw

Nieuwste bovenaan. Bijwerken: dubbelklik op `bijwerken.cmd` (je eigen `mijn_code.py` blijft staan).

## 2026.12.15b - de simulatie start ook op een tragere laptop

- Op sommige laptops crashte de simulatie bij het starten steeds opnieuw, soms wel tien keer achter elkaar, voordat Bello verscheen. Nu wacht de omgeving tot Bello's wereld helemaal geladen is en maakt pas daarna verbinding.
- De 3D-viewer toont "Bello's wereld wordt geladen..." zolang de wereld nog laadt en verbindt daarna vanzelf. Herlaad de pagina niet zolang die melding er staat; op een trage laptop kan het laden een minuut duren.

## 2026.12.15 - de omgeving blijft werken als de simulatie crasht

- Als Webots (de 3D-simulatie) vastliep, stopte de hele omgeving: de startpagina, de editor en de tutor waren dan ook weg (`localhost` werkte niet meer). Nu start de simulatie zichzelf opnieuw en blijft de rest gewoon werken.
- `diagnose.cmd` stuurt nu ook de uitvoer van Webots mee, zodat de docent kan zien waarom de simulatie stopt. Download de zip opnieuw om de nieuwe `diagnose.cmd` te krijgen.

## 2026.12.08c - herstellen.cmd

- Nieuw in je map `bello-omgeving`: `herstellen.cmd`, voor als de omgeving blijft haperen, ook na `bijwerken.cmd`. Hij haalt de nieuwste versie op, bewaart je hele werkmap in een map `backup_<datum>`, maakt de werkmap schoon en zet je eigen werk terug: `mijn_code.py` en bestanden die je zelf hebt gemaakt. Alle cursusbestanden komen vers uit de nieuwe versie. Je map `wereld`, je Pico-projecten en de AI-modellen blijven staan.
- Zo krijg je `herstellen.cmd`: download de zip opnieuw via de link op de cursuspagina en pak hem uit over je bestaande map `bello-omgeving`; je `.env` blijft staan. Daarna haalt `bijwerken.cmd` bij elke update ook de nieuwste `herstellen.cmd` op.

## 2026.12.08b - Bello bleef soms hangen bij het starten

- Soms startte de simulatie gepauzeerd: in de console stond alleen "Ik voer je programma uit: mijn_code.py" en daarna gebeurde er niets, ook niet na opslaan. Nu zet de omgeving de simulatie zelf aan zodra je programma start.
- Had je dit probleem met een oudere versie? Druk op play (▶) in de 3D-viewer, of werk bij met `bijwerken.cmd`.

## 2026.12.08 - kleine verbeteringen op de cursuspagina

- Week 5, "Onder de motorkap": `servo_config.json` van de echte Bello is nu goed beschreven. Er staan de servonummers voor en achter, de baudrate en de poorten in; de nulpunten van de servo's staan apart in een kalibratiebestand.
- Week 10: een gemist practicum haal je in door mee te doen met het practicum van een andere klas (AB of CD).

## 2026.12.01b - MPU6050 op I2C0, tips voor de emulator

- De MPU6050 op GP4/GP5 hoort bij I2C0, niet bij I2C1. Gebruik `I2C(0, sda=Pin(4), scl=Pin(5))`; met `I2C(1, ...)` geeft de Pico "bad SCL pin". De cursuspagina en `pico/mpu6050.py` zijn verbeterd. De pinnen blijven hetzelfde.
- `pico/mpu6050.py` werkt nu ook in de emulator (Velxio): daar blijft `i2c.scan()` leeg, terwijl de sensor wel antwoordt. Zit er echt geen sensor, dan krijg je nog steeds een duidelijke foutmelding.
- Cursuspagina, week 7: een tip over de emulator bij de Pico-opdrachten. Velxio loopt ongeveer half zo snel als een echte Pico, en "geen echo" van de HC-SR04 test je door de ECHO-draad los te halen.

## 2026.12.01 - week 7: bello.tijd(), meten tijdens bewegen, doolhof met doodlopende gang

- Nieuw op het API-kaartje: `bello.tijd()` geeft de simulatietijd in seconden sinds de start (handig voor logboeken), en `bello.bij_elke_stap(functie, elke)` roept je functie elke `elke` seconden aan, ook terwijl Bello loopt, draait of wacht. Zo kun je meten tijdens een beweging. `bello.bij_elke_stap(None)` zet het weer uit. Laat je Bello binnen die functie bewegen, dan krijg je een duidelijke foutmelding.
- Het doolhof van opdracht 2 heeft nu een doodlopende gang. Haal het opnieuw op via de link bij week 7 als je het al had.
- Cursuspagina, week 7: de opdrachten zijn verduidelijkt (pinnen van het bordje, functienamen, wat er in de demo moet), met tips voor alle Webots- en Pico-opdrachten. Iedereen is eigenaar van minstens twee functies uit de module (kernfuncties, uitbreiding of eigen hulpfuncties).

## 2026.11.24 - map wereld is een Webots-project

- De map `wereld` heeft nu de indeling van een Webots-project: je wereld staat in `wereld\worlds\mijn_wereld.wbt` (met `meshes` en `textures` ernaast) en er is een map `controllers\max_student` met alleen een melding. Webots op je laptop vindt daardoor de controller en geeft geen waarschuwing meer ("The controller directory has not been found") als je voorwerpen toevoegt. Druk op je laptop nog steeds niet op play: Bello's code draait in de browseromgeving.
- Had je al een `mijn_wereld.wbt` direct in de map `wereld`? Bij de eerste start verhuist die vanzelf naar `worlds\`, samen met eigen meshes en texturen.

## 2026.11.17b - verdieping: je eigen wereld en eigen sensoren

- In je map `bello-omgeving` komt een map `wereld` met `mijn_wereld.wbt`, een kopie van Bello's wereld. Die kun je met Webots R2025a op je laptop aanpassen: obstakels, lampen, of extra sensoren op Bello. Zet `MAX_WERELD=mijn_wereld.wbt` in `.env` en start opnieuw; daarna herstart de 3D-wereld vanzelf als je opslaat. Uitleg in `wereld\LEESMIJ.txt` en in de installatiehandleiding (veelgestelde vragen).
- Nieuw op het API-kaartje (verdieping): `bello.apparaat("naam")` geeft een sensor of LED die je zelf op Bello hebt gezet, al aangezet. Een verkeerde naam geeft een melding met de namen die Bello wel heeft.
- Bestaat de wereld uit `MAX_WERELD` niet, dan start de omgeving gewoon met de standaardwereld in plaats van te stoppen.

## 2026.11.17 - mijn_code_origineel.py

- Naast `mijn_code.py` staat nu `mijn_code_origineel.py`: het startbestand zoals het bedoeld is. Loopt Bello vast door je code, kopieer de inhoud daarvan naar `mijn_code.py` en sla op. Dit bestand wordt bij elke start en bij `bijwerken.cmd` opnieuw neergezet; je eigen `mijn_code.py` blijft altijd staan.
- De uitleg bovenaan `mijn_code.py` klopt weer met de omgeving in de browser (geen Thonny of Webots-knoppen meer).
- `bijwerken.cmd` (in de nieuwe zip) herstart de omgeving altijd, ook als er geen nieuwe versie is, zodat de cursusbestanden vers zijn.

## 2026.11.09b - zo maak je een opdracht, week 1 B2

- De installatiehandleiding (ook de pdf in de zip) legt uit hoe je een opdracht maakt: A-opdrachten als los Python-bestand met de afspeelknop en de terminal, B-opdrachten in `mijn_code.py`. Dezelfde uitleg staat op de cursuspagina onder "Zo maak je een opdracht".
- Cursuspagina: week 1 B2 gaat over het blok dat voor Bello staat (er is geen bal in de wereld); `bello.positie()` staat in de API-tabel; de Python Cheat Sheet is een link die in een nieuw tabblad opent.

## 2026.11.09a - één cursuspagina, installatiehandleiding, boeken per hoofdstuk

- De cursus heeft nu één pagina voor studenten: https://amjiw.github.io/bello-omgeving/ (leeruitkomsten, weken, opdrachten, AI-tutor, beoordeling). De tutor linkt bij zijn bronnen rechtstreeks naar die pagina.
- De handleiding heet nu installatiehandleiding (ook de pdf); bestandsnamen en links zijn gelijk gebleven.
- Verwijzingen naar De Programmeursleerling en het Pico-boek openen de pdf op het juiste hoofdstuk; het Pico-boek (CC BY-NC-SA) staat op de cursussite.

## 2026.11.09 - bronnen in de tutor aanklikbaar

- De bronnen die de tutor noemt zijn nu links die in een nieuw tabblad openen: de cursuspagina bij die week, een boek op de juiste pagina, notities bij de juiste kop. Ook in de bronregel onder elk antwoord.

## 2026.11.04h - logo NHL Stenden

- Het logo van NHL Stenden staat nu klein op de startpagina, in de handleiding (ook de pdf), de studiehandleiding en de cursuspagina.

## 2026.11.04g - tweede omgeving op dezelfde laptop

- `starten.cmd` merkt het als er al een andere Bello-omgeving draait (poorten bezet) en zegt wat je moet doen.
- Tutor: alleen nog het Tutor-tabblad en de editor (Ctrl+L); de terminal-variant is uit de teksten.

## 2026.11.04f - taalmodel

- Overal "taalmodel" in plaats van "motor": statusregel en logboek van de tutor, startpagina, handleiding.

## 2026.11.04e - handleiding en cursus van acht weken

- Handleiding: foto van Bello op pagina 1, uitleg van logboek (knop via tegel 3) en kennismap.
- Tutor-kennisbank: de cursus in de nieuwe vorm (acht practica, project in viertallen, assessment in week 9).

## 2026.11.04d - opmaak en kennisbank

- Startpagina: de links "de standaardviewer" en "de consolepagina" vielen buiten tegel 1 en 2.
- Tutor-kennisbank: de cursuspagina met de nieuwe sectie "De Bello-omgeving op je laptop" en de aangepaste week 1.

## 2026.11.04c - updates vanzelf

- `starten.cmd` controleert bij elke start of er een nieuwe versie is en haalt die op (zonder internet: overgeslagen).
- De startpagina meldt het als er een nieuwere versie is dan die op je laptop draait.

## 2026.11.04b - na de eerste test op een studentlaptop

- Startpagina: tegel "Bello op afstand (MQTT)" weg; Bello luistert toch al vanzelf. De Pico-tegel is nu nummer 4.
- Startpagina: link naar de handleiding, naast de versie.
- Tutor zonder sleutel: duidelijke melding met de stappen voor de Groq-sleutel, technische regel alleen bij een echte storing.
- 3D-beeld: de camera staat bij het starten meteen op Bello gericht, iets van opzij zodat je hem ziet lopen; schuiven is niet meer nodig.
- Handleiding: bij een zwart 3D-beeld eerst Ctrl+Shift+R (verversen zonder cache).
- Fout opgelost: na de Stop-knop reageerde Bello niet meer op de Pico-emulator (de luisterlus kreeg een Bello zonder de speelse commando's en crashte bij `geef_poot`). Ook blijft de simulatie nu bereikbaar als het luisteren onverhoopt misgaat.

## 2026.11.04 - eerste uitgave

- Bello in 3D, de editor met Run/Pauze/Stop/Snel, de console met geluid.
- AI-tutor die hints geeft, geen antwoorden (Tutor-tabblad, Ctrl+L in de editor, `opencode`).
- Bello luistert naar MQTT zodra `mijn_code.py` klaar is (Pico W of de Pico-emulator).
- Pico-emulator (Velxio) in de browser met het Bello-project, al bedraad; `starten.cmd` start hem mee.
- Versienummer op de startpagina en in het startlog; `bijwerken.cmd` en `diagnose.cmd`.
