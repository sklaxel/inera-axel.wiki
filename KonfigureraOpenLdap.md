## Tjänstekatalog för SHS

Som tjänstekatalog använder SHS en nationell LDAP-katalog som driftas och förvaltas av Försökringskassan.

För Axels del gäller att man kan konfigurera en lokal LDAP-katalog om man vill:

  * Spegla den nationella katalogen för att alltid ha lokal tillgång
  * Lägga in address/produkter/tjänster som inte ska vara tillgängliga globalt
  * Ha en redundant uppsättning

Man kan konfigurera upp till 3 olika LDAP-servrar med olika URL:ar till respektive läs/skriv-areor, men default är att bara den nationella katalogen konfigureras.

Läs även i [implementationsdokumentationen](ShsImplementationsVy#shs-directory-ldap.md).

### Konfigurera Lokal LDAP för SHS

Ldap-servern måste vara LDAPv3-kompatibel och prepareras med

  1. SHS-schemat måste läggas in.
  1. En rot för SHS, L=SHS
  1. Samt importera grundstruktur från en LDIF-fil.

Schema och exempel ldif-fil ligger här:

https://code.google.com/p/inera-axel/source/browse/docs/src/main/resources/ldap