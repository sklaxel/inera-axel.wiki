## Implementation

De funktioner som finns idag är baserade på [Apache Camel](http://camel.apache.org/), och vi har en färdigpaketerad referensplattform baserad på [Apache Karaf](http://karaf.apache.org/). Funktionerna är även färdigpaketerade i WAR-filer, färdiga för t.ex. Apache Tomcat.

Byggstenarna som bygger upp de grundläggande Camel SHS komponenterna som används för att implementera bl.a. funktionerna SHS-server och RIV-SHS bryggan, ska även kunna användas för att göra motsvarande saker i t.ex. [Mule ESB](http://www.mulesoft.org/).

För köhantering används ActiveMQ. Dels för att den är relativt välkänd men också för att den ingår i den referensplattformen Axel bygger på. Dvs Apache ServiceMix och Apache Karaf.
Den används också redan i den målmiljö Axel är tänkt användas i.

För bakomliggande databas för transaktionsmeddelanden, mappningstabeller och viss konfigurationsdata används för tillfället MongoDB eftersom den passar de aktuella användningsfallen utmärkt.


## Komponenter

### SHS Server
Se dokument för [SHS servern](ShsImplementationsVy.md)

### RIV/SHS-brygga
Se dokument för [RIV/SHS-bryggan](RivShsImplementationsVy.md)