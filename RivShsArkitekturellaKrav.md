## Övergripande arkitekturella krav

Övergripande krav på implementationen specificeras i [detta dokument](AxelArkitekturellaKrav.md).

## RIV/SHS

  * Denna modul konverterar SOAP/RIV-anrop på en HTTP-endpoint till SHS 1.2-anrop via en mappningstabell där en RIV-tjänst motsvarar en SHS-produkt.

  * SHS-fel blir SOAP-fault.

  * Modulen kan också konvertera ett SHS-anrop till ett RIV-anrop och skicka till motsvarande RIV-endpoint.

  * Dessa konverterare ska göras så "generella" att det går att kombinera med andra protokoll-konverterarer (t.ex. SSEK eller vanlig FTP), och att det går att göra en generell mappningstabell mellan dessa protokoll.  _(Detta är i dagsläget, v1.0.0, inte gjort än, så dessa konverterare är enbart inbyggda i denna modul och kan bara göra RIV/SHS-konvertering.)_