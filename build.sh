#!/bin/bash

echo "[INFO]====================================="
echo "[INFO]DeployForge Builder Started"
echo "[INFO]====================================="
echo

echo "[INFO]Installed Versions"
echo

node -v
npm -v
git --version
echo

#CLONING--------------------------------------
set -e
set -o pipefail
echo "[INFO]CLONING..."
echo
if [ -z "${REPO_URL}" ]; then
    echo "[ERROR]The url of repository is not set as an environment variable"
    exit 1
fi
echo
git clone --depth 1 "${REPO_URL}" .

rm -rf .git

echo "[INFO]Checking .git..."
echo

#INSTALLING------------------------------------

echo "[INFO]INSTALLING..."
npm install
echo

#BUILDING--------------------------------------

echo "[INFO]BUILDING..."
echo
if [ -z "${BUILD_COMMAND}" ]; then
    echo "[ERROR]Build command for the repository is not set as an environment variable"
    exit 1
fi
echo
eval "${BUILD_COMMAND}"
echo

#VERIFYING------------------------------------------
echo "[INFO]VERIFYING..."
echo
if [ -d "${OUTPUT_DIR}" ]; then
  echo "[INFO]found output directory"
else
  echo "[ERROR]output directory not found or isn't set as an environment variable"
  echo
  echo "[ERROR]Builder failed"
  exit 1
fi
echo

echo "[INFO]Builder finished successfully."