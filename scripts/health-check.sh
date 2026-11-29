#!/bin/bash
set -e

ENDPOINT=${1:-http://localhost:8080}

echo "Checking health at ${ENDPOINT}/api/v1/health ..."
curl -f -s -i "${ENDPOINT}/api/v1/health"
echo ""
