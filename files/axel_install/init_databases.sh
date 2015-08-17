#!/bin/bash

MYNAME=$(whoami)
if [[ $MYNAME!="root" ]]
then
    echo "you need to be root to do this"
    echo "try: sudo $0 $1 $2 $3"
    exit 1
fi


BASEDIR=$(dirname $0)
. ${BASEDIR}/settings.sh

#configure ldap db
ldapmodify -Y EXTERNAL -H ldapi:/// -f $LDAP_CONF_DIR/axel-update.ldif
ldapadd -Y EXTERNAL -H ldapi:/// -f $LDAP_CONF_DIR/shs-schema.ldif
ldapadd -D "cn=admin,l=SHS" -w ldap -f $LDAP_CONF_DIR/axel-systemtest.ldif

#configure mongodb
mongo $MONGO_DB_HOST:$MONGO_DB_PORT/$MONGO_DB_NAME "$GIT_DIR/docs/target/classes/mongo/createIndexes.js"



