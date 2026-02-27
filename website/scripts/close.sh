#!/bin/bash

# Terminate if a command fails
set -e

source ../scripts/common.sh

# Move back other pages
rm -fr ../${WEBSITE_OTHER_PAGES_DIR_ROOT}
mv ${WEBSITE_CONTENT_DIR}/${WEBSITE_OTHER_PAGES_DIR} ../${WEBSITE_OTHER_PAGES_DIR_ROOT}

# Move back sources
rm -fr ../${SOURCES_DIR_ROOT}/*
mv ${WEBSITE_CONTENT_DIR}/* ../${SOURCES_DIR_ROOT}/
