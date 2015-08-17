

# RIV/SHS Administration

Uppläggning av nya RIV/SHS-tjänstemappningar görs lättast via admin-web-gränssnittet.
Där lägger man upp:

  * RIV-tjänstens namn (namespace, soapaction)
  * SHS ProduktId till vilken denna tjänst ska mappas.
  * HTTP-endpoint för RIV-tjänst

**Obs**
När man kör denna komponent som en WAR-fil i t.ex. Tomcat och vill kunna köra SHS till RIV-mappning så måste man  för tillfället lägga in shs produktid i en konfigurationsfil i SHS-servern för att den ska kunna hitta denna komponenent. I Apache Karaf hittar dessa komponenter varandra automatiskt.


Lista med aktuella mappningar:

![http://wiki.inera-axel.googlecode.com/git/images/screenshot-rivshs-list.png](http://wiki.inera-axel.googlecode.com/git/images/screenshot-rivshs-list.png)


Redigera en RIV/SHS-mappning:
![http://wiki.inera-axel.googlecode.com/git/images/screenshot-rivshs-edit.png](http://wiki.inera-axel.googlecode.com/git/images/screenshot-rivshs-edit.png)

