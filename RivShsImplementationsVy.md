

# Komponenter

## riv-shs-bridge

![http://wiki.inera-axel.googlecode.com/git/images/riv-shs-bridge.png](http://wiki.inera-axel.googlecode.com/git/images/riv-shs-bridge.png)

## riv-shs-webconsole

![http://wiki.inera-axel.googlecode.com/git/images/RIV-SHS%20Webconsole.png](http://wiki.inera-axel.googlecode.com/git/images/RIV-SHS%20Webconsole.png)

# Databaser

Mappningsdatabasen består av en MongoDB-collection vid namn _rivShsServiceMapping_ som har strukturen:

```
{
	"_id" : ObjectId("53020b6f52de4c117671489f"),
	"_class" : "se.inera.axel.riv.RivShsServiceMapping",
	"rivServiceNamespace" : "urn:riv:itintegration:monitoring:PingForConfigurationResponder:1:PingForConfiguration",
	"shsProductId" : "00000000-0000-0000-0000-000000000001",
	"rivServiceEndpoint" : "http://localhost:9003/CamelContext/Ping"
}
```

Denna databas hanteras genom en spring-data-mongo-instansierad RivShsServiceMappingRepository-javaböna i riv-shs-bridge.


# Tjänster

Exponerar följande tjänster:

| **Tjänst** | **Interface** | **Beskrivning** |
|:------------|:--------------|:----------------|
| riv2shs     | HTTP          | Tar emot anrop i form av RIV SOAP och konverterar till SHS |
| shs2riv     | Camel/HTTP    | Tar emot SHS-meddelanden och konverterar till RIV |
| RivShsServiceMappingRepository | Java/OSGi     | Hanterar administration av mappningsdatabasen |
| RivShsMappingService | Java/OSGi     | Mappar mellan SHS-värden och RIV-värden etc. Se RivShsAnvandningsfall |
| ShsPluginRegistration | OSGi          | Registrerar denna komponent som en synkron plugin i SHS-brokern. Läs mer [här](ShsImplementationsVy#shs-router.md) |

Interface som används av RIV/SHS konverteringsrutinerna för att mappa SHS produkt till RIV-tjänst osv:

![http://wiki.inera-axel.googlecode.com/git/images/riv-shs-api.png](http://wiki.inera-axel.googlecode.com/git/images/riv-shs-api.png)