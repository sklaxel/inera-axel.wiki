

# Introduktion

[shs-cmdline](ShsImplementationsVy#shs-cmdline.md) är en komponent som ingår i Axels SHS och kan laddas ner och användas separat för integration med en SHS-server. Den använder det specificerade SHS-protokollet, så den ska kunna användas mot olika implementationer av SHS-servrar.

Den byggs med, och paketeras, med namnet _shs-cmdline-{version}.tar.gz_ men paketeras också med i Karaf-versionen av Axel.

# Konfiguration

Filstrukturen när man packar upp den fristående zip-filen blir:

<pre>
shs-cmdline-1.0-SNAPSHOT/<br>
bin/shs<br>
etc/shs-cmdline.properties<br>
etc/shs-cmdline-log4j.properties<br>
etc/certs/<br>
lib/bin/shs-cmdline.jar<br>
</pre>

Med motsvarande struktur i Karaf-paketeringen.

Klienten konfigureras med property-filer i etc-katalogen och beskrivs närmare [här](AxelKonfiguration#shs-cmdline.properties.md)

# Användning

Scriptet _bin/shs_ startar klienten som ligger i _lib/bin/shs-cmdline.jar_ och tar som argument ett _kommando_ och några _kommando argument_ beroende på kommando:

```
bash$ bin/shs
Usage: shs [options] [command] [command options]
  Options:
    -F, --configFile
       URI to custom property file. I.e. 'file:my.properties'
       Default: classpath:shs-cmdline.properties
        --help
 ...
 ...
bash$
```

De kommandon som finns är:

| **Kommando** | **Beskrivning** |
|:-------------|:----------------|
| send         | Skickar ett asynkront meddelande till en SHS-server |
| request      | Skickar en synkron förfrågan till en SHS-server och skriver resultatet till en fil |
| fetch        | Hämtar asynkrona meddelanden från SHS-servern och skriver ner dem till fil|

## send

Exempel på att skicka ett meddelande till den lokala SHS-servern med orgnr 0000000000:
```
bash$ bin/shs send -p 00000000-0000-0000-0000-000000000000 -t 0000000000 -f 0000000000 -in etc/shs-cmdline.properties 
5f65f0f4-89ae-489b-8141-4e2b25c37db9
bash$
```

Svaret som ska komma tillbaka är _txId_ för transaktionen.

Alla kommando-argument får man fram om man skriver:
```
bash$ bin/shs --help send 
Sends an asynchronous message to an SHS Server
Usage: send [options]
  Options:
        --comment
       Content comment
    -c, --contentId
       Content id of the message
        --contentLength
       DataPart content length. Defaults to size of input file. May be specified
       when using standard input.
        --contentType
       Content type of the input file
       Default: application/octet-stream
        --corrId
       Correlation Id (Defaults to TxId of a new message)
        --dataPartType
       Defaults to filename extension of the input file
    -E, --endRecipient
       End recipient
        --fileName
       DataPart file name. Defaults to name of input file. Must be specified
       when using standard input.
    -f, --from
       From address (OrgNbr)
    -in, --inFile
       Input file. Defaults to stdin
    -m, --meta
       Meta data. The meta parameter is allowed multiple times.
       Syntax: -mkey=value
       Default: {}
    -o, --originator
       Originator (Sender)
    -p, --product
       Product (UUID)
       Default: 00000000-0000-0000-0000-000000000000
    -q, --sequenceType
       Options: [EVENT, REQUEST, REPLY, ADM]
       Default: REQUEST
        --status
       Options: [TEST, PRODUCTION]
       Default: PRODUCTION
    -s, --subject
       Subject of message
    -t, --to
       To address (OrgNbr)
        --transferEncoding
       DataPart transfer encoding
       Default: BASE64

bash$ 

```

## request

Exempel på att skicka en "ping"-förfrågan till den oss själv med orgnr 0000000000:
```
bash$ bin/shs request -p 00000000-0000-0000-0000-000000000000 -t 0000000000 -f 0000000000 -in etc/shs-cmdline.properties 
I'm completely operational, and all my circuits are functioning perfectly.
bash$ 
```
I det här fallet svarar ping-pluginen att allting fungerar som ska.

Alla kommando-argument får man fram om man skriver:
```
bash$ bin/shs --help request
Sends a synchronous request to an SHS Server and  writes the response to a file
Usage: request [options]
  Options:
        --comment
       Content comment
    -c, --contentId
       Content id of the message
        --contentLength
       DataPart content length. Defaults to size of input file. May be specified
       when using standard input.
        --contentType
       Content type of the input file
       Default: application/octet-stream
        --corrId
       Correlation Id (Defaults to TxId of a new message)
        --dataPartType
       Defaults to filename extension of the input file
    -E, --endRecipient
       End recipient
        --fileName
       DataPart file name. Defaults to name of input file. Must be specified
       when using standard input.
    -f, --from
       From address (OrgNbr)
    -in, --inFile
       Input file. Defaults to stdin
    -m, --meta
       Meta data. The meta parameter is allowed multiple times.
       Syntax: -mkey=value
       Default: {}
    -o, --originator
       Originator (Sender)
    -out, --outFile
       File name where response is written. Defaults to stdout
    -p, --product
       Product (UUID)
       Default: 00000000-0000-0000-0000-000000000000
    -q, --sequenceType
       Options: [EVENT, REQUEST, REPLY, ADM]
       Default: REQUEST
        --status
       Options: [TEST, PRODUCTION]
       Default: PRODUCTION
    -s, --subject
       Subject of message
    -t, --to
       To address (OrgNbr)
        --transferEncoding
       DataPart transfer encoding
       Default: BASE64
bash$
```

## fetch

Med fetch-kommandot listar man tillgängliga meddelanden, samt hämtar dessa från SHS-servern.

### lista meddelanden
Exempel på att lista meddelanden till oss med orgnr 0000000000 filtrerat på ett speciellt _produktId_ :
```
bash$ bin/shs fetch -l -p 00000000-0000-0000-0000-000000000000 -t 0000000000 
<?xml version="1.0" encoding="ISO-8859-1" standalone="yes"?>
<!DOCTYPE shs.message-list SYSTEM "shs-message-list-1.2.01.dtd">
<shs.message-list>
    <message tx.id="5f65f0f4-89ae-489b-8141-4e2b25c37db9" timestamp="2014-02-17T11:22:38" corr.id="5f65f0f4-89ae-489b-8141-4e2b25c37db9" content.id="318803d1-ce96-4913-9837-ee838c1cc817" from="urn:X-shs:0000000000" to="urn:X-shs:0000000000" product="urn:X-shs:00000000-0000-0000-0000-000000000000" sequence-type="request" status="production">
        <data datapartType="properties" filename="shs-cmdline.properties" no-of-bytes="343"/>
    </message>
</shs.message-list>
bash$
```

Svaret kommer i form av XML enligt SHS-specens DeliveryService-format.


### hämta meddelande
Exempel på att hämta ett meddelande baserat på _txId_ som vi fick fram vid listningen:
```
bash$ bin/shs fetch -t 0000000000 -i 5f65f0f4-89ae-489b-8141-4e2b25c37db9
bash$
```

Om allt gick bra, får vi inget direkt svar från kommandot, utan filen (eller filerna) har hämtats, packats upp och lagts i katalogen _target/shscmdline/_:

```
bash$ ls -l target/shscmdline/
total 8
-rw-r--r-- 1 bjorn bjorn  343 Feb 17 11:29 5f65f0f4-89ae-489b-8141-4e2b25c37db9-0
-rw-r--r-- 1 bjorn bjorn 1028 Feb 17 11:29 5f65f0f4-89ae-489b-8141-4e2b25c37db9-label
bash$  
```

Alla kommando-argument får man fram om man skriver:
```
bash$ bin/shs --help fetch
Fetches a list of available messages from an SHS Server
Usage: fetch [options]
  Options:
        --corrId
       Correlation Id (Defaults to TxId of a new message)
    -d, --dir
       Path to the directory where the result should be stored
    -E, --endRecipient
       End recipient
    -l, --list
       Get list of messages
       Default: false
        --maxHits
       Maximum number of messages to list or fetch
    -m, --meta
       Meta data. The meta parameter is allowed multiple times.
       Syntax: -mkey=value
       Default: {}
        --noAck
       Only include non acknowledged messages
       Default: false
    -T, --onlyTestMessages
       Only fetch test messages
       Default: false
    -o, --originalFileNames
       If omitted the transaction id will be used in file names
       Default: false
    -p, --productTypes
       The product types to fetch
       Default: []
    -s, --retrieveSingleFile
       If omitted all matching available files will be fetched
       Default: false
    -q, --sequenceType
       The type of messages to fetch (event|request|reply|adm)
        --since
       Date and time in ISO 8601 format yyyy-mm-ddThh:mm:ss. Only message that
       arrived later are included.
    -t, --to
       To address (OrgNbr)
    -i, --transactionId
       Transaction id of the message to fetch

bash$

```