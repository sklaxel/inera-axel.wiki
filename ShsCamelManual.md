

# Introduktion

[shs-camel](ShsImplementationsVy#shs-camel.md) finns till för att göra asynkrona SHS-integrationer och _[pluginer](ShsImplementationsVy#shs-router.md)_ som svarar på synkrona SHS-anrop lite enklare m.h.a. Camel.

Dessa konverterare och protokolladaptrar bygger vidare på [shs-protocol](ShsImplementationsVy#shs-protocol.md)-klasserna.

**Obs** Denna version beskriver en tidig version som inte riktigt motsvarar det som är planerat, men beskriver hur en camel-integration/plugin med Axels SHS Camel komponent fungerar med v1.0.0.

# Maven

För att använda dessa komponenter behövs:

```
<dependency>
    <groupId>se.inera.axel</groupId>
    <artifactId>shs-camel</artifactId>
    <version>${axel.version}</version>
</dependency>

<dependency>
    <groupId>se.inera.axel</groupId>
    <artifactId>shs-protocol</artifactId>
    <version>${axel.version}</version>
</dependency>
```

# Javadoc

Javadocen till denna komponent hittas [här](http://wiki.inera-axel.googlecode.com/git/javadoc/shs-camel/index.html)

# Processorer

I huvudsak finns i dagsläget dessa klasser som kan användas i ett camel context:

| **Klass** | **Beskrivning** |
|:----------|:----------------|
| DefaultCamelToShsMessageProcessor | Konverterar från ett camel-exchange till ett SHS-meddelande |
| DefaultShsMessageToCamelProcessor | Konverterar från ett SHS-meddelande till ett camel-exchange |
| ShsMessageToDataParListProcessor | Konverterar från ett SHS-meddelande till ett camel-exchange |
| ShsMessageTypeConverter | En [camel-typeconverter](https://camel.apache.org/type-converter.html) som konverterar ett [ShsMessage](ShsImplementationsVy#shs-protocol.md)-objekt till/från strömmar, filer, byte arrays|
| XmlConverter | En camel-typeconverter som konverterar ett SHS [XML](ShsImplementationsVy#shs-protocol.md)-objekt till/från strömmar, filer, byte arrays|

# Headers

Javaklassen _se.inera.axel.shs.processor.ShsHeaders_ innehåller header-konstanter som kan användas
för att specificera värden som Camel-headers som kommer att sättas i SHS-meddelandets _label_ och _dataparter_:
```
	public static final String FROM = "ShsLabelFrom";
	public static final String TO = "ShsLabelTo";
	public static final String PRODUCT_ID = "ShsLabelProductId";
	public static final String PRODUCT = "ShsLabelProduct";
	public static final String AGREEMENT = "ShsLabelAgreement";
	public static final String AGREEMENT_ID = "ShsLabelAgreementId";
	public static final String SUBJECT = "ShsLabelSubject";
	public static final String ORIGINATOR = "ShsLabelOriginator";
	public static final String ENDRECIPIENT = "ShsLabelEndRecipient";
	public static final String TXID = "ShsLabelTxId";
	public static final String CORRID = "ShsLabelCorrId";
	public static final String SEQUENCETYPE = "ShsLabelSequenceType";
	public static final String STATUS = "ShsLabelStatus";
	public static final String DATETIME = "ShsLabelDateTime";
	public static final String TRANSFERTYPE = "ShsLabelTransferType";
	public static final String MESSAGETYPE = "ShsLabelMessageType";
	public static final String CONTENT_ID = "ShsLabelContentId";
	public static final String CONTENT_COMMENT = "ShsLabelContentComment";
	public static final String META = "ShsLabelMeta";

	public static final String DATAPART_TYPE = "ShsDataPartType";
	public static final String DATAPART_CONTENTTYPE = "ShsDataPartContentType";
	public static final String DATAPART_FILENAME = "ShsDataPartFileName";
	public static final String DATAPART_CONTENTLENGTH = "ShsDataPartContentLength";
	public static final String DATAPART_TRANSFERENCODING = "ShsDataPartTransferEncoding";

```

# Exempel

### Asynkront flöde: fil till shs

Ett exempel på ett Camel-flöde som plockar upp filer från en specifik katalog och skickar
iväg dessa som asynkrona SHS-meddelanden till en mottagare som mappas via en mappningstjänst.

```
public class ExampleRouteBuilder extends RouteBuilder {

    @Override
    public void configure() throws Exception {

        Namespaces riv = new Namespaces("riv", "urn:riv:itintegration:registry:1");
        Namespaces addressing = new Namespaces("add", "http://www.w3.org/2005/08/addressing");
        Namespaces soapenv = new Namespaces("soapenv", "http://schemas.xmlsoap.org/soap/envelope/");

        from("file:///data/intyg/in")
        .setHeader(ShsHeaders.TO).xpath("//riv:LogicalAddress", String.class, riv)
        .validate(header(ShsHeaders.TO).isNotEqualTo(""))
        .setHeader(ShsHeaders.PRODUCT_ID, method("rivShsMapper", "mapRivServiceToShsProduct"))
        .setHeader(ShsHeaders.SEQUENCETYPE, constant(SequenceType.EVENT))
        .setHeader(ShsHeaders.TRANSFERTYPE, constant(TransferType.ASYNCH))
        .setHeader(ShsHeaders.DATAPART_TYPE, constant("xml"))
        .setHeader(ShsHeaders.DATAPART_FILENAME, header(Exchange.FILE_NAME))
        .setHeader(ShsHeaders.DATAPART_CONTENTTYPE, constant("application/xml"))
        .setHeader(ShsHeaders.DATAPART_TRANSFERENCODING, constant(TransferEncoding.BASE64))
        .bean(se.inera.axel.shs.camel.DefaultCamelToShsMessageProcessor.class)
        .to("http://shs-server:8181//axel/shs/rs")
        .log("Sent message with txId=${body} to ${in.header.ShsLabelTo}");
    }
}
```


### synkron plugin

Ett exempel på en synkron adapter som tar emot ett SHS-meddelande på en camel-endpoint, gör om det till camel-format, sätter om innehållet i meddelandet, konverterar om det till ett SHS-meddelande (svaret) och returnerar det till den som anropar endpointen.

```
<blueprint xmlns="http://www.osgi.org/xmlns/blueprint/v1.0.0" default-activation="lazy">

    <camelContext xmlns="http://camel.apache.org/schema/blueprint" id="shs-ping" managementNamePattern="#name#">
        <route id="shsPing">
            <from uri="direct-vm:shsPing" />
            <to uri="bean:shs2camelConverter"/>
            <transform>
                <simple>I'm completely operational, and all my circuits are functioning perfectly.</simple>
            </transform>
            <setHeader headerName="ShsDataPartTransferEncoding">
                <constant>binary</constant>
            </setHeader>
            <setHeader headerName="ShsDataPartFileName">
                <constant>hal9000.txt</constant>
            </setHeader>
            <setHeader headerName="ShsDataPartContentType">
                <constant>text/plain</constant>
            </setHeader>
            <to uri="bean:camel2shsConverter"/>
        </route>
    </camelContext>

    <bean id="shs2camelConverter" class="se.inera.axel.shs.camel.DefaultShsMessageToCamelProcessor" />
    <bean id="camel2shsConverter" class="se.inera.axel.shs.camel.DefaultCamelToShsMessageProcessor" />


    <service interface="se.inera.axel.shs.broker.routing.ShsPluginRegistration">
        <bean class="se.inera.axel.shs.broker.routing.ProductShsPluginRegistration">
            <property name="name" value="SHS-PING" />
            <property name="endpointUri" value="direct-vm:shsPing" />
            <property name="productIds">
                <set>
                    <value>00000000-0000-0000-0000-000000000000</value>
                </set>
            </property>
        </bean>
    </service>

</blueprint>
```

Just denna Blueprint XML-snutt kan läggas i en egen fil i [deploy-katalog](AxelKarafManual#Konfigurera.md), eller läggas in i en annan OSGi-bundle tillsammans med annan logik.

För att köra denna plugin i Apache Tomcat måste den anpassas till Spring-xml och sedan läggas in i [SHS-brokerns deploy-katalog](AxelTomcat#Konfigurera.md) eller läggas in i en annan WAR-fil som innehåller annan logik.