# Generera SSL certifikat för test

## Generera ett eget CA certifikat (Certificate Authority)

```
sudo openssl genrsa -des3 -out ca.key 4096
sudo openssl req -new -x509 -days 3650 -key ca.key -out ca.crt
```

## Generera en servernyckel och ett CSR (Certificate Signing Request)

```
sudo openssl genrsa -des3 -out axel-test-server.key 4096
sudo openssl req -new -key axel-test-server.key -out axel-test-server.csr
```

## Signera begäran om certifikatsignering (csr) med det egna CA certifikatet

```
sudo openssl x509 -req -days 3650 -in axel-test-server.csr -CA ca.crt -CAkey ca.key -CAcreateserial -CAserial ca.seq -out axel-test-server.crt
```

## Exportera certifikat i pkcs12 format

```
sudo openssl pkcs12 -export -in axel-test-server.crt -inkey axel-test-server.key -out axel-test-server.p12
```

## Skapa en java keystore (jks) och lägg in det egna CA-certifkatet som trusted

### Skapa en tom java keystore

```
keytool -genkey -alias dummy -keystore axel-test-server.jks
keytool -delete -alias dummy -keystore axel-test-server.jks
```

### Importera pkcs12 nycklar i keystoren

```
keytool -v -importkeystore -srckeystore axel-test-server.p12 -srcstoretype PKCS12 -destkeystore axel-test-server.jks -deststoretype JKS
```

### Importera CA-certifkatet i keystoren

```
keytool -importcert -alias ca_crt -keypass password -file ca.crt -keystore axel-test-server.jks -storepass password
```

## Test av ssl-konfiguartionen med opensll

Om man inte har någon pem fil så kan man skapa en genom att lägga in certifkatet och nyckel filen efter varandra i en ny fil.
```
cat axel-test-client.crt axel-test-client.key > axel-test-client.pem
```


Testa konfigurationen genom att skapa en ssl koppling mot servern.
```
openssl s_client -CAfile ca.pem -cert axel-test-client.pem -showcerts -connect localhost:8089
```


## Referenser

  * [http://www.tc.umn.edu/~brams006/selfsign.html](http://www.tc.umn.edu/~brams006/selfsign.html)
  * [http://www.webfarmr.eu/2010/04/import-pkcs12-private-keys-into-jks-keystores-using-java-keytool/](http://www.webfarmr.eu/2010/04/import-pkcs12-private-keys-into-jks-keystores-using-java-keytool/)