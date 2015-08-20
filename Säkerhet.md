# Säkerhet

Dels kan Axel bedrivas så att RIV och SHS endpunkterna kommunicerar direkt via HTTPS. 

Ett alternativ är att använda en reverse-proxy för SHS, som därmed terminerar SSL. Axel får i detta fall SHS meddelanden via HTTP. För detta scenario har det implementerats en avsändercertifikatvalideringsfunktion som kan aktiveras vid behov.

## Avsändercertifikatvalideringsfunktion i samband med reverse-proxy

Denna funktion är deaktiverat som standard. 

När SHS meddelanden kommer in via en reverse-proxy så kan denna funktion aktiveras vid behov med hjälp av property _shs.senderCertificateValidator.enabled_ (se [se.inera.axel.shs.broker.cfg](AxelKonfiguration#seineraaxelshsbrokercfg)). 

Avsändercertifikatvalideringsfunktionen är en funktion som validerar att < _from_ > informationen i SHS label:n av ett mottaget SHS meddelande stämmer överens med organisationsnumret i det mottagna certifikatet. Om detta inte stämmer överens så svarar Axel med HTTP 400 Bad Request, t.ex.:

_IllegalSenderException [contentId=ea0aea60-c77e-4411-9d49-86c48f7fe042, corrId=1748e920-41d2-11e5-b970-0800200c9a66, errorCode=IllegalSender, errorInfo=certificate is empty, cause=]_

Valideringsfunktionen kräver att reverse proxy:n skickar med det mottagna certifikatet som HTTP header _AxelSenderCertificate_ samt sin IP address som HTTP header _AxelCallerIp_.

Logiken är följande:

1. Om < _from_ > informationen i SHS label:n matchar AXEL serverns organisationsnummer så görs ingen validering. Detta möjliggör att lokalt inkommande SHS meddelanden, t.ex. via den lokala SHS commandline klienten eller RIV-SHS-Bryggan kan skicka in SHS meddelanden till Axel utan att behöva skicka med ovannämnda HTTP headers.   
2. Annars, så fortsätts valideringen:
	1. Validerar att HTTP header _AxelCallerIp_ finns med i listan av tillåtna IP addresser (property _shs.senderCertificateValidator.whiteList_).
	2. Validerar att < _from_ > informationen i SHS label:n matchar organisationsnumret som finns i det medskickade certifikatet (HTTP header _AxelSenderCertificate_). För detta, så extraheras sender information ifrån certifikatet med hjälp av ett pattern. Pattern definieras som property _shs.senderCertificateValidator.senderPatternInCertificate_. 

Om validering inte går bra så svarar Axel med HTTP 400 Bad Request _IllegalSenderException_.