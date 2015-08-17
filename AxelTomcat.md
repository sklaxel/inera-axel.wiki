# Axel i Apache Tomcat

## Förberedelser

Se under rubriken Förbedelser i [AxelInstallation](AxelInstallation).

## Manuell installation:

  1. Följ instruktionerna för Apache Tomcat för att få igång en Tomcat-instans.
  1. Extrahera axel-war-`[version]`.tar.gz
  1. Deploya de önskade war filerna från den extraherade katalogen axel-war-`[version]`/webapps
    * shs-broker-`[version]`.war
    * riv-shs-`[version]`.war
    * riv-ssek-`[version]`.war
    * monitoring-war-`[version]`.war
    * hawtio-default-`[hawtio-version]`.war
  1. Skapa index i Mongodatabasen genom att köra
    * `axel-war-[version]/docs/mongo/createIndexes.sh`
  1. Konfigurera

Klar!


## Konfigurera

Konfigurationsparametrar beskrivs generellt i detta [dokument](AxelKonfiguration).

För Tomcat gäller:

  * Konfigurationsfilerna ligger i `${axel.home}/etc`
  * Vissa integrationskomponenter ligger i `${axel.home}/deploy`
  * Alla properties kan ligga i samma fil, men de kan också ligga i samma filstruktur som beskrivs [här](AxelKonfiguration).


`axel.home` **måste** sättas som en system property eller som en servlet context parameter, och är per default relativt webappens root-katalog.

T.ex. kan man lägga in något av följande i start-scriptet `TOMCAT/bin/catalina.sh` eller `TOMCAT/bin/setenv.sh`:

Detta gör att filerna tas från WEB-INF-katalogen:
```
export CATALINA_OPTS="-Daxel.home=WEB-INF"
```


För att peka ut en extern filkatalog (rekommenderas) så måste man prefixa med `file:` så här:
```
export CATALINA_OPTS="-Daxel.home=file:/opt/axel/"
```

## Exempel på automatiserad installation från source

Axel finns installerad i en testmiljö hos NMT. I denna miljö byggs och installeras Axel från source. De installationsskript som används i den miljön finns tillgängliga här:

[files/axel\_install/axel\_deploy.sh](files/axel_install/axel_deploy.sh)

[files/axel\_install/init\_databases.sh](files/axel_install/init_databases.sh)

[files/axel\_install/install\_axel\_dependencies.sh](files/axel_install/install_axel_dependencies.sh)

[files/axel\_install/settings.sh](files/axel_install/settings.sh)

## Beskrivning av Axels war paketering

När Axel byggs skapas det ett distributionspaket anpassat för att använda när man vill installera Axel i en web container. Bygger man Axel från source så är sökvägen till paketet `inera-axel/platforms/war/distribution-war/target/axel-war-[version].tar.gz` och i Maven har paketet groupId `se.inera.axel.war` och artifactId `distribution-war`.

### /bin

Innehåller körbara skript.

  * `shs` - skript för att köra Axels SHS-kommandoradsklient

### /docs

Innehåller information och konfigurationsfiler för Mongodatabasen och Axels LDAP-katalog.

#### /docs/ldap

  * `axel-sytemtest.ldif` - LDAP data som används i Axels systemtestmiljöer när FitNesse testerna körs
  * `install-openldap-ubuntu.sh` - Exempelskript för att installera openldap för att användas i en testinstallation av Axel. **OBS** kör ej om Open LDAP används sedan tidigare på maskinen eftersom det då finns risk att data försvinner.
  * `axel-update.ldif` - Konfiguration av adminanvändare och olcSuffix som används av `install-openldap-ubuntu.sh`
  * `shs.schema` - LDAP schema för SHS 1.2
  * `shs.schema` - LDAP schema för SHS 1.2 i ldif format

#### /docs/mongo

  * `README` - README fil som beskriver hur man använder filerna i katalogen
  * `createIndexes.js` - Skript för att skapa upp index i Axels mongodatabas
  * `createIndexes.sh` - Körbart skript som exekverar `createIndexes.js` i utpekad Mongodatabas

### /webapps

  * `shs-broker-[version].war` - SHS-brokern inklusive administrationsgränssnitt
  * `riv-shs-[version].war` - RIV/SHS-bryggan inklusive administrationsgränssnitt
  * `riv-ssek-[version].war` - RIV/SSEK-bryggan inklusive administrationsgränssnitt
  * `monitoring-war-[version].war` - Komponenter för övervakning av Axel t.ex. PingForConfiguration och Axel Health View MBean.
  * `hawtio-default-[hawtio-version].war` - Hawtio inklusive Jolokia http://hawt.io/ för övervakning och konfiguration av Axel och ingående komponenter såsom Apache Camel.