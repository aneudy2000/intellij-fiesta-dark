#!/bin/sh
# Gradle wrapper script for UN*X
# Copyright 2015-2021 the original author or authors.

APP_NAME="Gradle"
APP_BASE_NAME=$(basename "$0")

# Determine OS
case "$(uname -s)" in
  CYGWIN*|MINGW*|MSYS*) CYGWIN=1 ;;
  Darwin*) DARWIN=1 ;;
esac

# Resolve JAVA_HOME
if [ -n "$JAVA_HOME" ]; then
    JAVACMD="$JAVA_HOME/bin/java"
else
    JAVACMD="java"
fi

if ! command -v "$JAVACMD" > /dev/null 2>&1; then
    echo "ERROR: JAVA_HOME is not set and no 'java' command found in your PATH." >&2
    exit 1
fi

# Locate the wrapper jar
APP_HOME="$(cd "$(dirname "$0")" && pwd -P)"
WRAPPER_JAR="$APP_HOME/gradle/wrapper/gradle-wrapper.jar"

if [ ! -f "$WRAPPER_JAR" ]; then
    echo "ERROR: gradle-wrapper.jar not found at $WRAPPER_JAR" >&2
    echo "Run 'gradle wrapper --gradle-version 8.10' to generate it." >&2
    exit 1
fi

exec "$JAVACMD" \
    -classpath "$WRAPPER_JAR" \
    org.gradle.wrapper.GradleWrapperMain \
    "$@"
