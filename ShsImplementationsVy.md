

# Komponenter

## shs-receiveservice

Komponenten 'shs-receiveservice' är den styrande komponenten som tar emot meddelandet och styr flödet.

![http://wiki.inera-axel.googlecode.com/git/images/shs-receiveservice.png](http://wiki.inera-axel.googlecode.com/git/images/shs-receiveservice.png)

Sekvensdiagram på mottagning och routning av ett asynkront shs-meddelande.

![http://wiki.inera-axel.googlecode.com/git/images/shs-receiveservice-asynch-seq-1a.png](http://wiki.inera-axel.googlecode.com/git/images/shs-receiveservice-asynch-seq-1a.png)



## shs-deliveryservice

![http://wiki.inera-axel.googlecode.com/git/images/shs-deliveryservice.png](http://wiki.inera-axel.googlecode.com/git/images/shs-deliveryservice.png)

Sekvensdiagram på listning och hämtning av inlämnade meddelanden.

Komponenten 'shs-deliveryservice' är den styrande komponenten som tar emot anrop av affärssystem eller adaptrar.

![http://wiki.inera-axel.googlecode.com/git/images/shs-deliveryservice-sequence.png](http://wiki.inera-axel.googlecode.com/git/images/shs-deliveryservice-sequence.png)

## shs-router

Innehåller logik för att slå upp externa och interna mottagare, samt synkrona pluginer.

För externa mottagare slås HTTP-adress upp i katalogtjänsten.

![http://wiki.inera-axel.googlecode.com/git/images/routing.png](http://wiki.inera-axel.googlecode.com/git/images/routing.png)

Lokala synkrona mottagare, även kallade _pluginer_, hanteras genom att servern (genom denna komponent) håller reda på vilka pluginer som är registrerade genom ett s.k. whiteboard-pattern:

![http://wiki.inera-axel.googlecode.com/git/images/Axel%20Plugin%20system.png](http://wiki.inera-axel.googlecode.com/git/images/Axel%20Plugin%20system.png)

Router-implementationen plockar upp och håller reda på alla exponerade interface av typen _ShsPluginRegistration_ och frågar respektive plugin om de är intresserade av ett meddelande genom att skicka in SHS-labeln till _getEndpointUri(ShsLabel label)_-metoden. Den första plugin i listan som svarar med ett icke-null får meddelandet skickat till sig på den URL den har svarat med.

I en OSGi-container kan dessa pluginer registrera och avregistrera sig dynamiskt genom att utnyttja OSGi-service-tänket som vilken OSGi-bundle som helst, men i t.ex. en WAR-fil måste pluginen f.n. registreras i Spring-contextet genom att en spring-fil och alla dess ingående java-klasser måste finnas med i classpath eller i den speciella deploy-katalog för Axel. Se även under Tomcat i dokumentet AxelIntegrationsUtveckling.

Exempel som använder en plugin-registration enligt ovan:
```
<beans xmlns="http://www.springframework.org/schema/beans"
       xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
       xsi:schemaLocation="http://www.springframework.org/schema/beans http://www.springframework.org/schema/beans/spring-beans.xsd">

    <bean id="riv-shs-plugin" class="se.inera.axel.shs.broker.routing.ProductShsPluginRegistration">
        <property name="name" value="RIV-SHS-BRIDGE" />
        <property name="endpointUri" value="direct-vm:shs2riv" />
        <property name="productIds">
            <set>
                <value>00000000-0000-0000-0000-000000000001</value>
            </set>
        </property>
    </bean>

</beans>
```

Den här metoden får ses lite som en temporär lösning då en bättre metod att routa och registrera integrationer måste tas fram.


## shs-scheduler

Denna modul innehåller ett antal schemalagda cronjobbs-rutiner för att bl.a. rensa och arkivera meddelanden i databasen.
Syftet är bland annat att begränsa storleken på databasen, rensa bort meddelanden som inte får långtidssparas och se till att inga meddelanden fastnar.

Jobben är schedulerade m.h.a quartz i ett camel-context i denna komponent. Dessa jobb anropar sedan tjänster i shs messagelog-komponenten.

Se även [konfigurationsfilen](AxelKonfiguration#se.inera.axel.shs.broker.cfg.md) och [övervakningspunkterna](AxelOvervakning#shs-scheduler.md) för denna komponent.


## shs-cmdline

Innehåller en SHS kommandoradsklient som kan användas för att skicka och hämta SHS-meddelanden. Kan t.ex. användas för att testa
setuper, men även, givetvis, för enklare script-integrationer mellan affärssystem och SHS-nätverket.

Denna är implementerad med Apache Camel och använder sig av modulen [shs-camel](#shs-camel.md).

Se även [användarhandledningen](ShsCmdlineManual.md) av denna kommandoradsklient.

## shs-camel

Denna modul innehåller processorer och typ-konverterare m.m. som bygger på modulen [shs-protocol](#shs-protocol.md), men är anpassade för Apache Camel.

Med dessa blir det lättare att göra mer direkta SHS-integrationer i Camel som då fullt ut kan utnyttja alla EIP-patterns, protokoll-adaptrar och möjligheter i dessa plattformar.

Se [utvecklarhandledningen](ShsCamelManual.md) för denna modul.

Javadocen finns [här](http://wiki.inera-axel.googlecode.com/git/javadoc/shs-camel/index.html)

**Obs** Denna version är en tidig version som inte riktigt motsvarar det som är planerat.

![http://wiki.inera-axel.googlecode.com/git/images/shs-camel-converter.png](http://wiki.inera-axel.googlecode.com/git/images/shs-camel-converter.png)


## shs-protocol

Innehåller XML- och MIME-strukturer som motsvarar SHS1.2-formatet, samt marshallers, konverterare, exceptions och andra bas-funktioner som används av alla andra SHS-komponenter för att kunna kommunicera med SHS-protokollet.

Javadocen finns [här](http://wiki.inera-axel.googlecode.com/git/javadoc/shs-protocol/index.html)

![http://wiki.inera-axel.googlecode.com/git/images/shs-protocol.png](http://wiki.inera-axel.googlecode.com/git/images/shs-protocol.png)

## shs-broker-api

Denna modul innhåller API för de funktioner och tjänster som används av SHS-brokerns [#shs-receiveservice](#shs-receiveservice.md) och [#shs-deliveryservice](#shs-deliveryservice.md) för att implementera logiken i SHS 1.2-implementationen.

Javadocen finns [här](http://wiki.inera-axel.googlecode.com/git/javadoc/shs-broker-api/index.html)

![http://wiki.inera-axel.googlecode.com/git/images/shs-broker-api-services.png](http://wiki.inera-axel.googlecode.com/git/images/shs-broker-api-services.png)

Som synes mostsvarar de flesta interface accesslager till olika data-källor. Dessa datakällor administreras via särskilda admin-tjänster per komponent. Adminstjänsterna kan t.ex. användas av ett admin-gränssnitt (Se [#shs-webconsole](#shs-webconsole.md)) eller exponeras som REST-tjänster.

![http://wiki.inera-axel.googlecode.com/git/images/shs-broker-api-admin-services.png](http://wiki.inera-axel.googlecode.com/git/images/shs-broker-api-admin-services.png)


## shs-webconsole

Admingränssnittet beskrivs i AxelAdministration och är implementerat med [Apache Wicket](http://wicket.apache.org/).

I huvudsak dessa komponenter används för SHS admin-gränssnitt:

![http://wiki.inera-axel.googlecode.com/git/images/SHS%20Webconsole.png](http://wiki.inera-axel.googlecode.com/git/images/SHS%20Webconsole.png)

# Databaser

## Meddelandedatabas

SHS-brokern sparar alla meddelanden i en databas som består av två delar:

  * En databas (MessageLog) med meta-data om transaktionen såsom shs-labeln, status, fel etc.
  * En databas (MessageStore) med själva meddelandet i det original-format den inkommer till shs-brokern.

Båda dessa finns idag implementerade i MongoDB och den sistnämnda även som en ren filsystem-implementation.

I denna implementation används [Spring Data MongoDB](http://projects.spring.io/spring-data-mongodb/) som accesslager

![http://wiki.inera-axel.googlecode.com/git/images/messagestore2.png](http://wiki.inera-axel.googlecode.com/git/images/messagestore2.png)

### shs-messagelog-mongodb


MessageLog-databasen består i MongoDB av en collection vid namn _shsMessageEntry_ där shs-labeln ingår
i sin helhet som ett underdokument enligt förljande format:

```

{
	"_id" : "42b2f77f-b896-4a6c-b612-d99880f6e81c",
	"_class" : "se.inera.axel.shs.broker.messagestore.ShsMessageEntry",
	"label" : {
		"version" : "1.2",
		"txId" : "7dc3c3dd-9f6f-4ab8-beeb-54a5f93760de",
		"corrId" : "7dc3c3dd-9f6f-4ab8-beeb-54a5f93760de",
		"transferType" : "ASYNCH",
		"messageType" : "SIMPLE",
		"documentType" : "SIMPLE",
		"sequenceType" : "EVENT",
		"status" : "TEST",
		"originatorOrFrom" : [
			{
				"value" : "0000000000.jmeter",
				"_class" : "se.inera.axel.shs.xml.label.From"
			}
		],
		"to" : {
			"value" : "0000000000.jmeter"
		},
		"product" : {
			"value" : "00000000-0000-0000-0000-000000000000"
		},
		"subject" : "jmeter testar",
		"datetime" : ISODate("2014-02-12T10:45:56Z"),
		"content" : {
			"contentId" : "ea0aea60-c77e-4411-9d49-86c48f7fe042",
			"dataOrCompound" : [
				{
					"datapartType" : "properties",
					"filename" : "system.properties",
					"_class" : "se.inera.axel.shs.xml.label.Data"
				}
			]
		},
		"history" : [
			{
				"nodeId" : "axel",
				"contentId" : "ea0aea60-c77e-4411-9d49-86c48f7fe042",
				"txId" : "7dc3c3dd-9f6f-4ab8-beeb-54a5f93760de",
				"to" : "0000000000.jmeter",
				"localId" : "7dc3c3dd-9f6f-4ab8-beeb-54a5f93760de",
				"datetime" : ISODate("2014-02-12T10:45:57.109Z"),
				"comment" : "Received"
			}
		]
	},
	"state" : "QUARANTINED",
	"stateTimeStamp" : ISODate("2014-02-12T10:45:57.318Z"),
	"statusCode" : "OtherError",
	"statusText" : "se.inera.axel.shs.broker.directory.DirectoryException: error during looking-up (error during looking-up)",
	"retries" : 0,
	"acknowledged" : false
}

```

### shs-messagestore-mongodb
MongoDB-versionen av MessageStore-databasen är implementerad ovanpå [GridFS](http://docs.mongodb.org/manual/core/gridfs/) som är
en variant att lagra godtyckligt stora filer via MongoDB-tekniken varvid man har möjligheten att utnyttja MongoDBs replica-funktioner t.ex.
Filerna sparas med filnamn satt till SHS-meddelandets _txId_ och kan även hanteras med verktyget _mongofiles_ som följer med MongoDB.

### shs-messagestore-file
File-implementationen använder vanlig java blocking I/O och kan vara att föredra om man vill ha bättre prestanda än GridFS-implementationen,
eller föredrar att lagra sina filer i ett vanligt filsystem.


## Agreements

Agreementfilerna lagras som strukturerade dokument i MongoDB-databasen.

![http://wiki.inera-axel.googlecode.com/git/images/agreement.png](http://wiki.inera-axel.googlecode.com/git/images/agreement.png)

### shs-agreement-mongodb

Agreement-strukturen, _mongoShsAgreement_, ser ut så här:

```
{
	"_id" : "ce232c02-ab8e-47df-859f-e5cdd9b6f708",
	"_class" : "se.inera.axel.shs.broker.agreement.mongo.model.MongoShsAgreement",
	"version" : "1.2",
	"transferType" : "any",
	"shs" : {
		"principal" : {
			"commonName" : "Axel test",
			"value" : "0000000000"
		},
		"product" : [
			{
				"commonName" : "testProdukt1",
				"value" : "00000000-0000-0000-0000-000000000001"
			}
		],
		"customer" : {
			"commonName" : "Axel test",
			"value" : "0000000000"
		},
		"direction" : {
			"flow" : "any"
		},
		"confirm" : {
			"required" : false
		}
	},
	"general" : {
		"valid" : {
			"validFrom" : {
				"date" : ISODate("2012-10-01T22:00:00Z")
			}
		},
		"schedule" : {
			"intervaltime" : {
				
			}
		},
		"qoS" : {
			"open" : {
				"when" : {
					"day" : "every",
					"hours" : "all"
				}
			}
		}
	}
}
```

## Produkter

Produktfilerna lagras som strukturerade dokument i MongoDB-databasen.

![http://wiki.inera-axel.googlecode.com/git/images/product.png](http://wiki.inera-axel.googlecode.com/git/images/product.png)

### shs-product-mongodb

Produkt-strukturen, _mongoShsProduct_, ser ut så här:

```
{
	"_id" : "00000000-0000-0000-0000-000000000005",
	"_class" : "se.inera.axel.shs.broker.product.mongo.model.MongoShsProduct",
	"version" : "1.2",
	"commonName" : "testProdukt5",
	"respRequired" : "no",
	"principal" : {
		"value" : "0000000000"
	},
	"data" : [
		{
			"datapartType" : "xml",
			"minOccurs" : "1",
			"maxOccurs" : "1",
			"mime" : {
				"type" : "text",
				"subtype" : "xml",
				"textCharset" : "ISO-8859-1",
				"transferEncoding" : "binary"
			}
		}
	],
	"description" : "Testprodukt5"
}
```


## Tjänstekatalog

### shs-directory-ldap

Denna komponent utgör access-lagret för SHS katalogtjänst genom LDAP-protokollet m.h.a. spring-ldap.

Uppslagningarna i _DirectoryService_ cachas i en EHCache-instans som går att [konfigurera](AxelKonfiguration#shs-ehcache.xml.md) som man vill. Detta för att minska anropen till LDAP-katalogen då många meddelanden passerar brokern.

Tjänste-interfacen:

![http://wiki.inera-axel.googlecode.com/git/images/directory.png](http://wiki.inera-axel.googlecode.com/git/images/directory.png)


Datatyperna:

![http://wiki.inera-axel.googlecode.com/git/images/directory2.png](http://wiki.inera-axel.googlecode.com/git/images/directory2.png)