# Övervakning

## Innehåll


## JMX

JMX är java-världens standard vad gäller hälso- och driftsövervakning.
Som standard (JSR-160) används för det mesta RMI som protokoll för att komma åt dessa värden från en övervakningsagent, och det funkar även med Axel.

Axel är byggd i java, på öppen-källkods standardkomponenter såsom Apache Camel, Apache CXF och Apache ActiveMQ. Alla dessa komponenter har extensivt stöd för driftsövervakning med JMX-mätvärden såsom svarstider, fel, minneshantering etc.
Dessa körs sedan t.ex. i en standard Apache Tomcat eller Apache Karaf OSGi-container som även de har bra stöd för driftsövervakning som de flesta borde vara bekanta med.

Förutom 3:e-parts standardkomponenternas mätvärden (som räcker utmärkt) planeras det att tillföra Axel egna anpassade mätpunkter för t.ex. SHS-meddelanden etc.


## Jolokia

Kopierat från [Jolokia's](http://www.jolokia.org/) website:

> _Jolokia is a JMX-HTTP bridge giving an alternative to JSR-160 connectors. It is an agent based approach with support for many platforms. In addition to basic JMX operations it enhances JMX remoting with unique features like bulk requests and fine grained security policies._

Det betyder att man kan hämta JMX mätvärden över HTTP med ett REST-api.

Jolokia är medpaketerat i Apache Karaf-distributionen av Axel,
men medföljer i paketeringen av HawtIO som man kan driftsätta själv i Apache Tomcat. Man kan naturligtvis även deploya Jolokia separat i Tomcat.

## HawtIO

Saxat från [HawtIO](http://hawt.io)'s website:

> _hawtio is a lightweight and modular HTML5 web console with lots of plugins for managing your Java stuff_

Det finns pluginer till de flesta komponenter som Axel är uppbyggd kring, och ger en bra bild över statistik och hälsa. Man kan även titta på integrationsflöden, loggar, osgi, tomcat och karaf-specifika vyer.
Samt även alla JMX-mätvärden likt JConsole eller VisualVM.

HawtIO använder i sin tur Jolokia för att komma åt JMX-värden.

HawtIO är medpaketerat i Apache Karaf-distributionen av Axel, men
ingår som en standardkomponent i RedHat JBoss Fuse 6.1 t.ex. men måste deployas separat som en WAR-fil i Apache Tomcat, JBoss eller annan applikationsserver eller som en bundle i en OSGi-miljö.

I Axel finns en health MBean implementerad enligt [specifikationen](http://hawt.io/plugins/health/) för hawtios Health plugin. Det innebär att man kan se Axels nuvarande status i Healthfliken i hawtios gränssnitt. Är Axel inte fullt fungerande dyker det upp information om felen i gränssnittet.


## Loggar

Systemloggar och transakationsloggar beskrivs separat i [detta dokument](AxelLoggning.md).

## PingForConfiguration

_PingForConfiguration_ är en tjänst definierad inom ramen för RIV.
Alla applikationer ska i övervakningssyfte kunna svara på frågan om alla
funktioner inom applikationen fungerar eller om driftstörning råder, samt konfiguration och versionsnr.

Axel implementerar för närvarande version 1.0 av PingForConfiguration tjänsten. PingForConfiguration implementationen använder sig av Axels health check MBean. Rapporteras det inga fel så returneras det konfigurationsinformation som t.ex. alla systemvariabler och information om minnesutnyttjande. När ett fel rapporteras så returneras ett soap fault med information om första hittade felet i faultstring och i soap faultets details element returneras ett healthReport element med information om alla hittade fel. I version 1.1 av PingForConfiguration så verkar det komma ändringar som kommer att förändra detta beteende.

## Tjänster

Axel tillhandahåller några tjänster av olika typ t.ex. SHS, SOAP, REST, samt använder i sin tur andra tjänster för att fungera.

Systemsamverkan kan hittas under rubriken [Arkitektur](ArkitekturAxel.md) för Axel och de olika komponenterna.

Här listas de viktigaste externa tjänster som tillhandahålls vars mätvärden kan vara intressanta.

#### SHS Broker

| **Namn** | **Typ** | **Beskrivning** |
|:---------|:--------|:----------------|
| ReceiveService  | HTTP/SHS | SHS brokerns mottagningstjänst lyssnar på en HTTP-endpoint efter SHS-formatterade meddelanden och dispatchar dessa lokalt eller vidare till en extern mottagare. Ska nås av, och nå, andra organisationerns SHS-servrar. |
| DeliveryService  | HTTP    | Tillhandahåller ett REST-liknande API för SHS-klienter att lista och hämta asynkrona meddelanden. Används internt i organisationen |

#### RIV/SHS Bridge

| **Namn** | **Typ** | **Beskrivning** |
|:---------|:--------|:----------------|
|  shs2riv  | HTTP/VM/SHS  | Tar emot ett SHS meddelande och konverterar till RIV  |
|  riv2shs  | HTTP/SOAP  | Tar emot ett RIV-meddelande och konverterar till SHS  |


## Köer

#### SHS Broker

Använder bara en kö i dagsläget.

| **Namn** | **Beskrivning** |
|:---------|:----------------|
| axel.shs.in | Inkommande meddelanden läggs på den här kön för asynkrona SHS-meddelanden för vidare hantering och routning. |


#### RIV/SHS Bridge

Använder inga JMS-köer i dagsläget.


## Övervakningspunkter

#### Generellt

##### Axel Health

| **MBean** | **Operation** | **Beskrivning** |
|:----------|:--------------|:----------------|
| se.inera.axel:type=ShsNode,service=Health |               | En MBean utvecklad efter [Hawtio Health MBean konvention](http://hawt.io/plugins/health/).  |
|           | health        | Returnerar Axels hälsostatus i ett JMX kompatibelt format läsbart från alla JMX klienter. |
|           | healthList    | Returnerar Axels hälsostatus som en `List<HealthStatus>` som passar bra för verktyg som Jolokia som omvandlar resultatet till JSON. |

##### JVM

| **Namn** | **MBean** | **Attribut** | **Värde** | **Beskrivning** |
|:---------|:----------|:-------------|:-----------|:----------------|
| Memory   | java.lang:type=Memory | HeapMemoryUsage |            |                 |
|          |           |              | Committed  |                 |
|          |           |              | Init       |                 |
|          |           |              | Max        |                 |
|          |           |              | Used       |                 |
|          |           | NonHeapMemoryUsage |            |
|          |           |              | Committed  |                 |
|          |           |              | Init       |                 |
|          |           |              | Max        |                 |
|          |           |              | Used       |                 |

##### Tomcat

Att övervaka Apache Tomcat kan göras på vanligt sätt då Axels tjänster återfinns under Tomcats vanliga connectorer.
Till exempel är följande JMX-värden intressanta:

| **Namn** | **MBean** | **Attribut** | **Beskrivning** |
|:---------|:----------|:-------------|:----------------|
| GlobalRequestProcessor | Catalina:type=GlobalRequestProcessor,name="http-bio-8080" | requestCount | Antal request   |
|          |           | errorCount   | Antal request med fel |
| ThreadPool | Catalina:type=ThreadPool,name="http-bio-8080" | maxThreads   | Max antal trådar i trådpoolen |
|          |           | currentThreadCount | Antal trådar i trådpoolen |
|          |           | currentThreadsBusy | Antal aktiva trådar i trådpoolen |


##### MongoDB

| **Namn** | **MBean** | **Attribut** | **Värde** | **Beskrivning** |
|:---------|:----------|:-------------|:-----------|:----------------|
| ConnectionPool | com.mongodb:type=ConnectionPool,host={host}/{ip},port={port},instance={instance#} |              |            |                 |
|          |           | MaxSize      |            |  Max storlek på connection pool till MongoDB.|
|          |           | Statistics   | InUse      | Antal connections som används just nu. |
|          |           | Statistics   | Total      |                 |



##### Camel
Camel integrationsflöden har följande format på MBean namn:

> org.apache.camel:context={hostnamn}/{kontextnamn},type=routes,name="{route-namn}"

Alla Camel routes har bl.a. följande JMX-attribut som kan vara värda att
övervaka:
| **Attribut** | **Beskrivning** |
|:-------------|:----------------|
| ExchangesCompleted  | En räknare som bäst används till att beräkna antal meddelande per tidsenhet |
| ExchangesFailed  | En räknare som kan övervakas för förändning eller antal fel per tidsenehet|
| Load01       | Hur hög "last" detta integrationsflöde haft den senaste minuten |
| Load05       | "Last" de senaste 5 minuterna |
| Load15       | "Last" de senaste 15 minuterna |
| MeanProcessingTime | Genomsnittlig svarstid för denna rutt/integrationsflöde |
| LastProcessingTime | Den senast processade meddelandet processtid för att kunna mäta momentanvärden för svarstider. |



#### SHS Broker

##### shs-receiveservice

Kritiska Camel integrationsflöden:

| **Namn** | **MBean** | **Beskrivning** |
|:---------|:----------|:----------------|
| /shs/rs  | org.apache.camel:context={host}/shs-receiveservice,type=routes,name="/shs/rs" | Tar emot HTTP-anrop för ReceiveService som tar emot meddelanden |
| direct-vm:shs:synch | org.apache.camel:context={host}/shs-receiveservice,type=routes,name="direct-vm:shs:synch" |                 |
| direct-vm:shs:asynch | org.apache.camel:context={host}/shs-receiveservice,type=routes,name="direct-vm:shs:asynch" |                 |
| direct:errors | org.apache.camel:context={host}/shs-receiveservice,type=routes,name="direct:errors" | Tar hand om proplematiska asynkrona meddelanden och stoppar dessa i karantän  |
| direct:sendSynchLocal | org.apache.camel:context={host}/shs-receiveservice,type=routes,name="direct:sendSynchLocal" | Routar synkrona meddelanden till en lokal mottagare |
| direct:sendSynchRemote | org.apache.camel:context={host}/shs-receiveservice,type=routes,name="direct:sendSynchRemote" | Routar synkrona meddelanden till en extern mottagare |
| direct:sendAsynchLocal | org.apache.camel:context={host}/shs-receiveservice,type=routes,name="direct:sendAsynchLocal" |                 |
| direct:sendAsynchRemote | org.apache.camel:context={host}/shs-receiveservice,type=routes,name="direct:sendAsynchRemote" |                 |
| activemq:queue:axel.shs.in | org.apache.camel:context={host}/shs-receiveservice,type=routes,name="activemq:queue:axel.shs.in" | Den asynkrona meddelandehanteringen plockar upp meddelanden från kön och processar dom i det här steget. |

Se beskrivningen av [denna komponent](ShsImplementationsVy#shs-receiveservice.md)

##### shs-deliveryservice

Kritiska Camel integrationsflöden:

| **Namn** | **MBean** | **Beskrivning** |
|:---------|:----------|:----------------|
| /shs/ds  | org.apache.camel:context={host}/shs-deliveryservice,type=routes,name="/shs/ds/" | Tar emot HTTP-anrop för den interna endpointen för asynkrona meddelandehantering. |
| direct:fetchMessage | org.apache.camel:context={host}/shs-deliveryservice,type=routes,name="direct:fetchMessage" | Hanteringen av hämntning av meddelande. |
| direct:listMessages | org.apache.camel:context={host}/shs-deliveryservice,type=routes,name="direct:listMessages" | Hanteringen av listning av meddelanden. |
| direct:ackMessage | org.apache.camel:context={host}/shs-deliveryservice,type=routes,name="direct:ackMessage" | Hanteringen av ackning av meddelanden. |

Se beskrivningen av [denna komponent](ShsImplementationsVy#shs-deliveryservice.md)

##### shs-scheduler

Kritiska Camel integrationsflöden:

| **Namn** | **MBean** | **Beskrivning** |
|:---------|:----------|:----------------|
| archiveMessages | org.apache.camel:context={host}/shs-scheduler,type=routes,name="quartz2archiveMessages" | Arkiverar meddelanden efter en viss ålder |
| removeArchivedMessageEntries | org.apache.camel:context={host}/shs-scheduler,type=routes,name="quartz2removeArchivedMessageEntries" | Tar bort meddelanden från loggen som har varit arkiverade en viss tid. |
| removeArchivedMessages | org.apache.camel:context={host}/shs-scheduler,type=routes,name="quartz2removeArchivedMessages" | Tar bort meddelanden (filerna) som har varit arkiverade en viss tid. |
| removeArchivedMessages | org.apache.camel:context={host}/shs-scheduler,type=routes,name="quartz2removeArchivedMessages" | Tar bort meddelanden från databasen som har varit arkiverade en viss tid. |
| removeSuccefullyTranferedMessages | org.apache.camel:context={host}/shs-scheduler,type=routes,name="quartz2removeSuccefullyTranferedMessages" | Tar bort meddelanden som har skickats iväg lyckat resultat |
| releaseStaleFetchingInProgress | org.apache.camel:context={host}/shs-scheduler,type=routes,name="quartz2releaseStaleFetchingInProgress" | Släpper meddelanden som har "fastnat" för hämtning |



Se beskrivningen av [denna komponent](ShsImplementationsVy#shs-scheduler.md)

#### RIV/SHS Bridge

##### riv-shs
Kritiska Camel integrationsflöden:
| **Namn** | **MBean** | **Beskrivning** |
|:---------|:----------|:----------------|
|riv2shs   | org.apache.camel:context={host}/riv-shs,type=routes,name="riv2shs"| Tar emot RIV-anrop för konvertering till SHS |
|shs2riv   | org.apache.camel:context={host}/riv-shs,type=routes,name="shs2riv"| Tar emot SHS-anrop för konvertering till RIV |

Se beskrivningen av [denna komponent](RivShsImplementationsVy#riv-shs-bridge.md)