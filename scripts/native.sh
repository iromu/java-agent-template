#!/usr/bin/env bash
DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
echo $DIR
cd $DIR/..

source "$HOME/.sdkman/bin/sdkman-init.sh"
sdk install java 24-graalce
sdk use java 24-graalce

chmod +x mvnw

./mvnw --version
native-image --version
java -version

GRAALVM_HOME=$HOME/.sdkman/candidates/java/current

./mvnw clean package -U -Pnative -DskipTests=true -DspringJavaFormatSkip=true -T 1
./target/ProjectName
