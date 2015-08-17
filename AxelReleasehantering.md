# Skapa en Axel-release

En Axel release skapas av `axel-release`-jobbet i Jenkins. För närvarande är konfigurationen gjord så att en release skapas när man manuellt promotar ett bygge av `axel`-jobbet i Jenkins. Det innebär att när ett axelbygge blivit grönt och gått igenom alla automatiska och manuella tester som man vill göra innan man skapar en release så får man gå in i Jenkins och manuellt promota det aktuella axel bygget. Det gör man genom att navigera till det aktuella bygget av axel och sedan klicka sig in på `Promotion Status`. Där kan man sedan trigga `axel-release`-jobbet genom att klicka på `Approve` knappen.

![http://wiki.inera-axel.googlecode.com/git/images/release-promote-axel-build.png](http://wiki.inera-axel.googlecode.com/git/images/release-promote-axel-build.png)

I Jenkins är `axel`-jobbet konfigurerat att starta `axel-release`-jobbet när `axel`-bygget blir manuellt promotat. `axel`-jobbet skickar med Git commiten som ska skapas en release av till `axel-release` bygget.

![http://wiki.inera-axel.googlecode.com/git/images/release-promoted-result.png](http://wiki.inera-axel.googlecode.com/git/images/release-promoted-result.png)

`axel-release`-jobbet är ett parametriserat jobb som tar en parameter som heter `MAJOR_VERSION` som tillsammans med byggnumret för `axel-release`-jobbet bildar den aktuella version av Axel som skapas av det aktuella bygget. Det innebär att om MAJOR\_VERSION har värdet `0.0` och byggnumret för `axel-release` är `50` så blir den aktuella Axelversionen `0.0.50`. Releasebygget deployar alla axelmoduler till Nexus med den aktuella versionen inklusive Karaf och war distributionerna av Axel. Karafdistributionen kopieras även över till shs-interop servern där den sedan manuellt får deployas.

# Checka ut en releaseversion av Axel

För varje releasad version av Axel skapas en branch i Git som heter `axel-release-[axel version]`. Så för att checka ut en specifik version av Axel och titta på källkoden så får man först clona Axels git repo och sedan checka ut den aktuella releasebranchen.

```
git fetch
git checkout axel-release-0.0.8
```

# En mer detaljerad beskrivning av axel-release jobbet

När `axel-release` jobbet triggas av en manuell promotion av ett axel bygge så rensas först workspacet och Axels Git repo clonas. Därefter skapas en lokal Git branch.

```
git checkout -b axel-release-$MAJOR_VERSION.$BUILD_NUMBER
```


Därefter används Mavens version plugin för att uppdatera Mavenversionen i alla Axels pomfiler med korrekt version. När det är gjort startas ett bygge av Axel och modulerna deployas till Nexus. Om bygget lyckas så pushas den lokala releasebranchen till Axels Git repo och om det fallerar så tas den lokala Git branchen bort. Är bygget lyckat så kopieras distributionen till Axels shs-interop server så att man där sedan manuellt kan deploya den releasade versionen av Axel.

För att lista alla releasade versioner av Axel kan följande kommando användas.

```
 % git branch --remote --list 'origin/axel-release*'
  origin/axel-release-0.0.6
  origin/axel-release-0.0.7
  origin/axel-release-0.0.8
```