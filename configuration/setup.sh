#!/usr/bin/env bash

# Liquibase runs on its own Java 21, which does not know this Java 25 flag
JDK_JAVA_OPTIONS=$(printf '%s' "${JDK_JAVA_OPTIONS:-}" | sed 's/-XX:+UseCompactObjectHeaders//g')
export JDK_JAVA_OPTIONS

cd liquibase
sh ./migrate.sh
if [ $? -ne 0 ]; then
  echo "ERROR: Liquibase migrations failed. Aborting build."
  exit 1
fi

cd ..
[ -n "$MANAGED_IDENTITY_USERNAME" ] && ./mi.sh "$MANAGED_IDENTITY_USERNAME"
