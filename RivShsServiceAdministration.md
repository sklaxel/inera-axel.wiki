

# RIV/SHS Administration

Uppläggning av nya RIV/SHS-tjänstemappningar görs lättast via admin-web-gränssnittet.
Där lägger man upp:

  * RIV-tjänstens namn (namespace, soapaction)
  * SHS ProduktId till vilken denna tjänst ska mappas.
  * HTTP-endpoint för RIV-tjänst

**Obs**
När man kör denna komponent som en WAR-fil i t.ex. Tomcat och vill kunna köra SHS till RIV-mappning så måste man  för tillfället lägga in shs [produktid i en konfigurationsfil](RivShsServiceAdministration#Statisk_konfiguration_i_Tomcat.md) i SHS-servern för att den ska kunna hitta denna komponenent. I Apache Karaf hittar dessa komponenter varandra automatiskt.

## Lista

Lista med aktuella mappningar:

![http://wiki.inera-axel.googlecode.com/git/images/screenshot-rivshs-list.png](http://wiki.inera-axel.googlecode.com/git/images/screenshot-rivshs-list.png)

## Redigera

Redigera en RIV/SHS-mappning:
![http://wiki.inera-axel.googlecode.com/git/images/screenshot-rivshs-edit.png](http://wiki.inera-axel.googlecode.com/git/images/screenshot-rivshs-edit.png)

## Statisk konfiguration i Tomcat

I en Tomcat-installation av Axel hittar inte (i dagsläget) SHS-servern automatiskt de SHS till RIV-mappningar som görs i mappningsdatabasen.
Denna konfigurationsfil kan läggas i Axels _${axl.home}/deploy_-katalog,
med värdena för _productId_ och _endpointUri_ anpassade för den aktuella installationen.

(Detta gäller bara åt hållet från SHS till RIV).

${axl.home}/deploy/rivshs-plugin-context.xml:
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

Läs mer på [shs-router](ShsImplementationsVy#shs-router.md).