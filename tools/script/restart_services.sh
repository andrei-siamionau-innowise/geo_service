#!/bin/bash
set -euo pipefail

# re-run docker containers
# $V0.0 - comma-separated ILS Maven modules: :order,:georender etc.

MAVEN_OPTS=(-Dmaven.test.skip=true -Dhttps.protocols=TLSv1.2 -Djava.awt.headless=true -Dcheckstyle.skip=true)
MAVEN_FLAGS=(--errors --fail-at-end)

MODULES_DEFAULT=":api-gateway,"
MODULES=${1:-$MODULES_DEFAULT}
SERVICES=$(echo "$MODULES" | tr ',' ' ' | tr -d ':')


# V0.0 - MAVEN BUILD
mvn -T 4C "${MAVEN_OPTS[@]}" "${MAVEN_FLAGS[@]}" clean install -pl $MODULES -am
mvn -T 4C "${MAVEN_OPTS[@]}" "${MAVEN_FLAGS[@]}" jib:dockerBuild -pl $MODULES

# 2 - DOCKER CONTAINERS DOWN
docker compose -f docker-compose.yml stop $SERVICES

# 3 - DOCKER CONTAINERS UP
docker compose -f docker-compose.yml up -d --build $SERVICES
