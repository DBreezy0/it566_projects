#!/bin/bash

declare -r SRC_DIR="src"
declare -r CONFIG_FILE="config/app_config.yaml"
declare -r TOOLS="git python3 pipenv"

check_tools() {
   echo "Checking for required tools..."
   for tool in $TOOLS
   do
      command -v $tool &> /dev/null && echo "$tool: OK" || echo "$tool: MISSING"
   done
}

install() {
   pipenv install
}

initdb() {
   cd database
   ./initialize_database.sh
   cd ..
}

runmain() {
   pipenv run python3 $SRC_DIR/main.py -c $CONFIG_FILE
}

process_arguments() {
   case $1 in
      --checktools)
         check_tools
         ;;
      --install)
         install
         ;;
      --initdb)
         initdb
         ;;
      --runmain)
         runmain
         ;;
      *)
         echo "Usage: ./build.sh [ --checktools | --install | --initdb | --runmain ]"
   esac
}

process_arguments "$1"