# Logisk vy

## Komponenter

#### SHS Broker

En [SHS Server](ArkitekturShs) enligt v 1.2 av [SHS](SHS)-specen och officiellt godkänd av Försäkringskassan genom godkända interoptester.

#### RIV/SHS brygga

En [RIV- till SHS](ArkitekturRivShsBryggan)-brygga som konverterar [RIV](RIV)-anrop till SHS-anrop och tvärtom.

#### RIV/SSEK brygga

En [RIV- till SSEK](ArkitekturRivSsekBryggan)-brygga som konverterar [RIV](RIV)-anrop till SSEK-anrop.

#### SHS integrationskomponenter

Komponenter för att att bygga integrationer med SHS-protokollet.
För tillfället finns det Java-klient som kan användas i valfri java applikation, en kommandoradsklient samt Camel-komponenter som med fördel används i Apache Camel-baserade integrationsflöden.

## Komponentdiagram

### JEE
Komponenterna här representerade som WAR-filer:

![images/Axel%20Tomcat.png](images/Axel%20Tomcat.png)

### OSGi

I en OSGi-baserad lösning är del-komponenterna mer synliga.

![images/Axel%20Karaf.png](images/Axel%20Karaf.png)