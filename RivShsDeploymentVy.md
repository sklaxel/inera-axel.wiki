## Deployment

RIV/SHS-Bryggan kan köras i samma eller i en separat (från SHS-brokern) container.
Den kräver i alla fall åtkomst till SHS-brokerns RS-tjänst-endpoint.

Se [deployment](AxelDeployment.md)-dokumentet för närmare beskrivning.


**Notera**
I dagsläget kan SHS-brokern enbart automatiskt detektera vilka SHS-tjänster  RIV/SHS-bryggan kan hantera om denna komponent och SHS-brokern är installerade i samma OSGi-container. Se [shs-router](ShsImplementationsVy#shs-router.md).