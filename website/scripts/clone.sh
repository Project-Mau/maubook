#!/bin/bash

# Terminate if a command fails
set -e

source ../scripts/common.sh

# Remove old source files
rm -fR ${WEBSITE_CONTENT_DIR}/*
mkdir ${WEBSITE_CONTENT_DIR}/other

# Copy the source files
cp -r ../${SOURCES_DIR_ROOT}/* ${WEBSITE_CONTENT_DIR}

# Move other pages
mv ${WEBSITE_OTHER_PAGES_DIR} ${WEBSITE_CONTENT_DIR}

