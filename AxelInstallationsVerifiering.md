Det säkraste sättet att kontrollera att en ny eller uppdaterad installation fungerar är att göra ett par olika anrop från tjänsteplattformen till utvalda SHS-tjänster och tvärtom.


Man kan också:
  * Med JConsole eller liknande ansluta sig till resp. tomcat-installation och verifiera att rätt antal tjänster och camel-context är aktiva.
  * Prova status-tjänsten och PingForConfguration, som ska göra detta automatiskt (under utveckling)
  * Prova att administrera RIV/SHS-mappningstabell, LDAP, SHS -produkt och överenskommelser.
  * Prova att skicka ett SHS ping-meddelande till sig själv.