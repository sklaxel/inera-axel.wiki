Det enklaste sättet att installera en Axel-server är att få tag i, och packa upp distributionsfilen
`axel-1.0-SNAPSHOT.tar.gz` på lämpligt ställe:

```
$ tar xvfz axel-1.0-SNAPSHOT.tar.gz -C /opt
```

Konfigurationsfiler ligger då i
`/opt/axel-1.0-SNAPSHOT/etc`

Starta sedan med:

```
$ /opt/axel-1.0-SNAPSHOT/bin/axel start
```