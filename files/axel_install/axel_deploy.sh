#!/bin/bash

MYNAME=$(whoami)
if [[ $MYNAME != "root" ]]
then
    echo "you need to be root to do this"
    echo "try: sudo $0 $1 $2 $3"
    exit 1
fi

BASEDIR=$(dirname $0)
. ${BASEDIR}/settings.sh


#DEPLY webapps
deploy_wars() {
    for SRC in ${GIT_DIR}/platforms/war/distribution-war/target/dependencies/*${VERSION}.war
    do
        DST="${WEBAPP_DIR}/"
        DST+=$( basename ${SRC%-war-*} )
        echo rm -rf ${DST} ${DST}.war
        rm -rf ${DST} ${DST}.war
        echo cp ${SRC} ${DST}.war
        cp ${SRC} ${DST}.war
    done
}
configuration_setup() {
    #create home dir for config files
    mkdir -p $CONFIG_DIR
    mkdir -p $DEPLOY_DIR

    cd $CONFIG_DIR
    cp $GIT_DIR/platforms/karaf/distribution/src/main/distribution/etc/se.inera.axel.* $CONFIG_DIR
    cp $GIT_DIR/platforms/karaf/distribution/src/main/distribution/etc/healthChecks.yaml $CONFIG_DIR
    cp -r $GIT_DIR/platforms/karaf/distribution/src/main/distribution/etc/certs $CONFIG_DIR
    cp ${GIT_DIR}/platforms/war/shs-broker-war/src/main/webapp/WEB-INF/deploy/{ping,rivshs}-plugin-context.xml ${DEPLOY_DIR}

    sed 's|healthCheck.configuration=.*|healthCheck.configuration=${axel.home}/etc/healthChecks.yaml|' $CONFIG_DIR/se.inera.*.cfg  -i
    sed 's|nodeId=|nodeId=axel|' $CONFIG_DIR/se.inera.*.cfg  -i
    sed 's|\(^.*ehcache.config.location.*$\)|#\1|' $CONFIG_DIR/se.inera.*.cfg  -i
    sed 's|\(keyStoreParameters.resource\)=\(.*\)|\1=${axel.home}/etc/\2|' $CONFIG_DIR/se.inera.*.cfg  -i
    sed 's|\(trustStoreParameters.resource\)=\(.*\)|\1=${axel.home}/etc/\2|' $CONFIG_DIR/se.inera.*.cfg  -i

    #configure mongodb
    MONGOCFG="mongodb.uri=mongodb://${MONGO_DB_HOST}/${MONGO_DB_NAME}?w=1"
    sed "s|mongodb.uri=.*|${MONGOCFG}|" $CONFIG_DIR/se.inera.axel.mongodb.cfg -i

    #create setenv first run
    if [ -e $SETENV ]
    then
        echo -n ; # nop
    else
        echo '#!/bin/sh' > $SETENV
        echo "export CATALINA_OPTS=\"-Daxel.home=file:${AXEL_HOME}\"" >> $SETENV
    fi
}
build_wars() {
    return 0
    if [ -e $GIT_DIR ]
    then
        cd $GIT_DIR
        echo "git pull --rebase"
        su $BUILD_USER -c "git pull --rebase"
    else
        su $BUILD_USER -c "mkdir -p ${BUILD_DIR}"
	echo "cloning git repo \(${GIT_REPO}\)"
        su $BUILD_USER -c "git clone ${GIT_REPO} ${GIT_DIR}"
    fi
    echo "build"
    su $BUILD_USER -c "cd ${GIT_DIR}; mvn clean install -DskipTests"
    return $?
}


if build_wars
then
    $TOMCAT_STOP
    deploy_wars $WARS
    configuration_setup
    $TOMCAT_START
    echo "Thats it, All done!!"
else
    echo "could not redeploy wars, since build failed."
fi

