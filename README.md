# Vision2 – Binocular Vision Tests

*[Polski opis poniżej](#polski)*

Vision2 is a Java desktop application for examining binocular vision with shutter
glasses. It was written as part of a diploma thesis and is meant as a tool for
ophthalmologists, optometrists and other vision testing professionals.

The key idea is that the patient can move parts of the displayed test with the
arrow keys. A patient with a binocular vision error sees a deformed test and
"repairs" it; the program then calculates the size of the error from the shift.

## Features

- Cross test, with or without a central stimulus
- Vertical and horizontal bracket tests, with or without a central stimulus
- Vertical, horizontal and double pointer tests
- Triangle test and stereobalance
- Vectographic and random dot tests with 7 predefined (or custom) stereo angles
- Synoptiscope-like test for simultaneous perception, fusion and stereopsis
- Live result shown in the corner of the screen, switchable polarisation
  (swap elements between eyes)
- Dual-monitor mode: tests on one screen, examiner interface on the other
- Patient data and examination results saved to disk for later comparison
- User interface and built-in help in English and Polish

## Download

Ready-made versions are on the [Releases](https://github.com/r-d-k/Binocular-Vision-Tests/releases)
page. For Windows, take the `.msi` installer or the portable `-windows-x64.zip`;
both include Java, so nothing else has to be installed. On Linux, macOS or any
system with Java 8 or newer installed, take `Vision2-<version>.jar` and run it with
`java -jar Vision2-<version>.jar`. Changes between versions
are listed in [CHANGELOG.md](CHANGELOG.md).

## Hardware requirements

- Shutter glasses that show odd screen lines to one eye and even lines to the
  other (interleaved line stereo), e.g. VRJoy or eDimensional
- A monitor able to drive the glasses (the original setup used a 17" CRT at
  800×600 and at least 100 Hz)
- Optionally a second monitor for the examiner interface

> **Note:** The program has only been tested with eDimensional shutter glasses
> on a CRT monitor. Whether it works on modern hardware (e.g. LCD monitors) has
> not been checked yet.

## Software requirements

- Java Runtime Environment 8 or newer (tested on JDK 21)
- Windows, Linux or macOS (eDimensional glasses work only on Windows)

No external libraries are needed.

## Building

The project lives in `trunk/` and is a NetBeans (Ant) project. You can open it in
NetBeans, or build it from the command line with a current JDK:

```sh
cd trunk
mkdir -p build/classes
javac -encoding UTF-8 -d build/classes $(find src -name '*.java')
# copy resources (images, translations, help pages) next to the classes
(cd src && find . -type f ! -name '*.java' ! -name '*.form' \
    -exec cp --parents {} ../build/classes/ \;)
jar --create --file vision2.jar --main-class pl.rdk.vision2.UserInterface \
    -C build/classes .
```

The NetBeans project targets Java 8. Current JDKs (tested with JDK 25) still accept
that, but warn that support for it will be removed in a future release.

To work in VS Code, install the *Extension Pack for Java*, open the repository
folder and press F5. Do not edit the `GEN-BEGIN`/`GEN-END` sections in
`UserInterface.java` and `TestHelper.java` by hand: NetBeans generates them from
the `.form` files.

## Running

```sh
java -jar vision2.jar
```

The original Java Web Start launcher (`trunk/master.jnlp`) does not work with
current Java versions.

## License

Copyright (C) 2010 Robert Damian Karpinski

Vision2 is free software: you can redistribute it and/or modify it under the terms
of the GNU General Public License as published by the Free Software Foundation,
either version 3 of the License, or (at your option) any later version. See
[LICENSE](LICENSE) for the full text.

The application includes a modified copy of the
[HelpGUI](http://helpgui.sourceforge.net) library by Alexandre Thomas
(`trunk/src/net/sourceforge/helpgui`), which is licensed under the GNU General
Public License version 2 or (at your option) any later version. Its original
licence headers are kept in the source files.

---

## Polski

Vision2 to program w Javie do badania widzenia obuocznego z użyciem okularów
migawkowych, napisany w ramach pracy dyplomowej. Pacjent przesuwa elementy testu
strzałkami, a program na tej podstawie wylicza wielkość wady widzenia obuocznego.
Program zawiera m.in. testy krzyżowy, nawiasowe, wskaźnikowe, trójkątny,
stereorównowagę, testy wektograficzne i losowych punktów oraz test podobny do
synoptoforu. Interfejs i pomoc są dostępne po polsku i angielsku.

> **Uwaga:** Program był testowany wyłącznie z okularami migawkowymi marki
> eDimensional i monitorem kineskopowym (CRT). Działanie na współczesnym sprzęcie
> (np. monitorach LCD) wymaga sprawdzenia.

Gotowe wersje do pobrania są na stronie
[Releases](https://github.com/r-d-k/Binocular-Vision-Tests/releases). Dla Windows
wybierz instalator `.msi` albo przenośne archiwum `-windows-x64.zip`; oba zawierają
Javę. Na Linuksie, macOS lub innym systemie z zainstalowaną Javą 8 lub nowszą
pobierz `Vision2-<wersja>.jar` i uruchom poleceniem `java -jar Vision2-<wersja>.jar`.
Historia zmian: [CHANGELOG.md](CHANGELOG.md).

Uruchomienie z pliku JAR: `java -jar vision2.jar` (Java 8 lub nowsza). Instrukcja budowania
znajduje się wyżej, w sekcji *Building*.

Licencja: GNU GPL w wersji 3 lub późniejszej (plik [LICENSE](LICENSE)).
Dołączona biblioteka HelpGUI jest na licencji GNU GPL w wersji 2 lub późniejszej.
