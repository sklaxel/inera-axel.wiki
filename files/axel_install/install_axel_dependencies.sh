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


export DEBIAN_FRONTEND="noninteractive"
aptitude install -q -y maven git openjdk-7-jdk tomcat6 mongodb slapd ldap-utils



