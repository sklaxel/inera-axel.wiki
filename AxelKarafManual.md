# Axel i Apache Karaf

Alla Axels komponenter är OSGi-anpassade och fungerar bra i en sådan container.

Axel är speciellt anpassad för att användas tillsammans med en [Karaf](http://karaf.apache.org/)-baserad container.

## Manuell installation:

  1. Se under rubriken Förbedelser i [AxelInstallation](AxelInstallation).
  1. Följ instruktionerna för Apache Karaf för att få igång en Karaf-instans.
  1. Se till att Karaf är avstängd
  1. Installera features-filen:
    * skriv `features:addurl mvn:se.inera.axel.karaf/features/1.0-SNAPSHOT/xml/features` vid karaf-prompten, eller
    * Redigera filen `etc/org.apache.karaf.features.cfg` och lägg till:
> > `mvn:se.inera.axel.karaf/features/1.0-SNAPSHOT/xml/features` sist i `featuresRepositories`.

  1. döp om etc/jre.properties.cxf till etc/jre.properties
  1. Konfigurera, se [nedan](AxelKarafManual#Konfigurera)
  1. Starta sedan med:
```
$ apache-karaf-2.3.3/bin/karaf start
```
  1. Installera någon av [features](AxelKarafManual#Features) som beskrivs i feature-filen.
```
axel> features:install shs-riv
```

Det kommandot installerar [RIV SHS Bryggan](RivShsBridge) och dess adminkonsoll.


## Karaf-baserad Axel-distribution

Det enklaste sättet att installera en Axel-server är att använda den redan färdiga Axel-distributionen baserad på Apache Karaf.

  1. Se under rubriken Förbedelser i QuickStart.
  1. Hämta filen `axel-1.0-SNAPSHOT.tar.gz`
  1. Packa upp filen på lämpligt ställe.
```
$ tar xvfz axel-1.0-SNAPSHOT.tar.gz -C /opt
```
  1. Konfigurera, se [nedan](AxelKarafManual#Konfigurera)
  1. Starta sedan med:
```
$ /opt/axel-1.0-SNAPSHOT/bin/axel start
```
  1. Några [features](AxelKarafManual#Features) är redan installerade och startade.

## Features
Exempel på några KarafFeatures som utgör funktionerna i Axel.

```
axel>feature:list|grep axel
[installed  ] [1.0-SNAPSHOT   ] riv-ping                              axel-1.0-SNAPSHOT         
[installed  ] [1.0.4.RELEASE  ] spring-data-mongo                     axel-1.0-SNAPSHOT         
[installed  ] [1.2.0          ] ehcache-spring-annotations            axel-1.0-SNAPSHOT         
[installed  ] [1.0-SNAPSHOT   ] shs-core                              axel-1.0-SNAPSHOT         
[installed  ] [1.0-SNAPSHOT   ] shs-camel                             axel-1.0-SNAPSHOT         
[installed  ] [1.0-SNAPSHOT   ] shs-broker                            axel-1.0-SNAPSHOT         
[installed  ] [1.0-SNAPSHOT   ] shs-webconsole                        axel-1.0-SNAPSHOT         
[installed  ] [1.0-SNAPSHOT   ] shs-riv                               axel-1.0-SNAPSHOT         

```


## Konfigurera

Konfigurationsparametrar beskrivs generellt i detta [dokument](AxelKonfiguration).

För Karaf gäller:

  * Konfigurationsfilerna ligger i `${karaf.home}/etc`
  * Vissa integrationskomponenter ligger i `${karaf.home}/deploy`




För övrigt se konfigurationsmanual för Apache Karaf.
De viktigaste filerna är:
  * `users.properties` Användare som ska kunna logga in i (hawtio) adminkonsollen samt Karaf shell via SSH.
  * `org.ops4j.pax.logging.cfg` Loggningsinställningar (log4j)