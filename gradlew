#!/bin/sh

# Add default JVM options here. You can also use JAVA_OPTS and GRADLE_OPTS to pass JVM options to this script.
DEFAULT_JVM_OPTS=""

# Use the same directory that contains this script.
APP_HOME=$(cd `dirname $0` && pwd)

# Use "java" from the path if JAVA_HOME is not set.
if [ -n "$JAVA_HOME" ]; then
  JAVA_EXE="$JAVA_HOME/bin/java"
else
  JAVA_EXE="java"
fi

# Check that the expected java executable exists.
if [ ! -x "$JAVA_EXE" ]; then
  echo "Error: Java installation not found. Please set JAVA_HOME to point to a Java installation." >&2
  exit 1
fi

# Change to the expected application home and run the application.
cd "$APP_HOME" || exit
exec "$JAVA_EXE" $DEFAULT_JVM_OPTS $JAVA_OPTS $GRADLE_OPTS -jar \
  "gradle/wrapper/gradle-wrapper.jar" \
  -Dorg.gradle.home="$APP_HOME" \
  "$@"