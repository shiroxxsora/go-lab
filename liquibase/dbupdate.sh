PGPASSWORD=user
PGUSER=postgres
PGHOST=localhost
PGPORT=5432
PGDATABASE="golab"

LIQUIBASE_SCHEMA=public

# current directory
CURRENT_DIR=$(pwd)
#echo ${CURRENT_DIR}

/usr/local/liquibase-4.33.0/liquibase \
        --password=${PGPASSWORD} \
        --username=${PGUSER} \
        --url="jdbc:postgresql://${PGHOST}:${PGPORT}/${PGDATABASE}" \
        --liquibaseSchemaName=${LIQUIBASE_SCHEMA} \
        --defaultSchemaName=public \
        --referenceDriver=org.postgresql.Driver \
        --logLevel=DEBUG \
        --changeLogFile=./liquibase.xml $* \
        -Dpguser=${PGUSER} \
        -Dcurrent_dir=${CURRENT_DIR}
