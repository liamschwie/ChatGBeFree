#!/bin/sh
# Builds the rootful, rootless and RootHide packages into packages/.
# RootHide needs RootHide's Theos fork (https://github.com/roothide/theos); point THEOS_ROOTHIDE at it.
set -eu
cd "$(dirname "$0")/.."
THEOS_ROOTHIDE=${THEOS_ROOTHIDE:-$HOME/theos-roothide}

rm -rf packages
make clean package FINALPACKAGE=1 THEOS_PACKAGE_SCHEME=
make clean package FINALPACKAGE=1 THEOS_PACKAGE_SCHEME=rootless
make clean package FINALPACKAGE=1 THEOS_PACKAGE_SCHEME=roothide THEOS="$THEOS_ROOTHIDE"
make clean
ls -1 packages
