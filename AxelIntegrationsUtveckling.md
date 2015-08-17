# Integrationsutveckling

Integration med Axel SHS görs idag enklast med:

  * [SHS Camel](ShsCamelManual)
  * [SHS kommandoradsklient](ShsCmdlineManual)


Axel har några möjligheter att lägga till egna anpassade integrationskomponenter:

  * Apache Karaf
    1. OSGi-bundles
    1. WAR-filer
    1. Deploya [Spring- eller OSGi Blueprint-filer](ShsCamelManual#synkron_plugin) i Karafs [deploy-katalog](AxelKarafManual#Konfigurera)
  * Apache Tomcat
    1. WAR-filer
    1. Deploya Spring-filer i SHS-brokerns [deploy-katalog](AxelTomcat#Konfigurera).
  * Utnyttja annan applikationsservers/containers möjligheter för att installera och köra komponenter.

## Synkron SHS Plugin / Responder

För att göra en synkron SHS responder måste man konfigurera SHS Brokerns router-modul så att den vet vilka SHS-tjänster som motsvarar vilken responder. Exempel finns på [shs-router](ShsImplementationsVy#shs-router).