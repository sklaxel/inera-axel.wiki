# Driftinstruktioner

Axels olika komponenter kan installeras och köras i olika typer av applikationsservrar, och handhavandet skiljer sig därför åt.
På det stora hela är dock mycket likt mellan de olika miljöerna.

Axel är i första hand utvecklat och designat utifrån en [OSGi-miljö](http://en.wikipedia.org/wiki/OSGi) med [Apache Karaf](http://karaf.apache.org/), såsom t.ex. [Apache ServiceMix](http://servicemix.apache.org/), [RedHat JBoss Fuse](http://www.redhat.com/products/jbossenterprisemiddleware/fuse/), [Talend ESB](http://www.talend.com/products/esb) etc, så för att få maximal nytta av de komponenter och integrationspriniciper vi utgått ifrån så rekommenderas en sådan miljö.

Vissa komponenter ([SHS](ArkitekturShs.md), [RIV/SHS-brygga](ArkitekturRivShsBryggan.md)) är också färdigpaketerade i WAR-filer som ska vara färdiga att deploya i [Apache Tomcat](http://tomcat.apache.org/) eller någon annan liknande applikationsserver.

De komponenter som Axel är uppbyggd av (framförallt olika konverterare, shs-protokollsadaptrar, shs-kommanderadsklienter och liknande) kan användas fristående av utvecklare och kan paketeras i komponenter som deployas i Axel eller i egna projekt. Se [Utvecklar-instruktionerna](AxelIntegrationsUtveckling.md).

# Dokumentets delar

Dokumentet är uppdelat i följande delar:
  * [Installation](AxelInstallation.md)
  * [Konfiguration](AxelKonfiguration.md)
  * [Verifiering](AxelInstallationsVerifiering.md)
  * [Loggning](AxelLoggning.md)
  * [Övervakning](AxelOvervakning.md)
  * [Backup](AxelBackup.md)
  * [Rutinunderhåll](AxelRutinUnderhall.md)
  * [Web console](AxelAdministration.md)