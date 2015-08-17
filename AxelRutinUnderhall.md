# Rutinunderhåll

## Loggfiler

  * Apache Karaf: Loggfilen `axel.log` rullas automatiskt som default.
  * Apache Tomcat: Loggen skrivs till tomcats `catalina.out` som default.

Dessa loggfiler bör konfigureras att rullas, arkiveras och tas bort enligt gängse standard.


## LDAP
Underhåll av den nationella LDAP sköts av Försäkringskassan, men Axels AdminGUI administrerar egen organisations del i det trädet. Speglingen till en lokal LDAP-katalog bör ske med jämna mellanrum, och man får anpassa detta om även redigeringen av LDAP-katalogen sker på den lokala nivån. Det rekommenderas att konfigurera Axel så att redigering sker på den nationella katalogen.

## MongoDB

I stort sett ska underhåll av databas inte behövas så ofta då storleken hålls i schack genom schemalagda jobb som regelbundet arkiverar och rensar databasen från gamla meddelanden.
MongoDB kan dock behöva lite [“compact”](http://docs.mongodb.org/manual/reference/command/compact/) med jämna mellanrum av denna hantering.

Läs mer här:

  * [Backup](AxelBackup.md)
  * [shs-scheduler](ShsImplementationsVy#shs-scheduler.md)