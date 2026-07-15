#!/bin/bash

echo "====================================="
echo " DeployForge Builder Started"
echo "====================================="

echo "Current Directory:"
pwd
echo


echo "Installed Versions"
echo

node -v
npm -v
git --version
echo

#CLONING--------------------------------------
set -e
set -o pipefail
echo "CLONING..."
echo
if [ -z "${REPO_URL}" ]; then
    echo "REPO_URL environment variable is not set"
    exit 1
fi
echo
git clone --depth 1 "${REPO_URL}" .

rm -rf .git
echo

#INSTALLING------------------------------------

echo "INSTALLING..."
npm install
echo

#BUILDING--------------------------------------

echo "BUILDING..."
echo
if [ -z "${BUILD_COMMAND}" ]; then
    echo "BUILD_COMMAND environment variable is not set"
    exit 1
fi
echo
eval "${BUILD_COMMAND}"
echo

#VERIFYING------------------------------------------
echo "VERIFYING..."
echo
if [ -d "${OUTPUT_DIR}" ]; then
  echo "found output directory"
else
  echo "output directory not found"
  echo
  echo "Builder failed"
  exit 1
fi
echo

echo "Builder finished successfully."