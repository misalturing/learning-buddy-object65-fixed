#!/bin/bash

set -e

echo "--- Starting Gemini Agent Run ---"

gemini -y -m "${GEMINI_MODEL:-gemini-1.5-pro-latest}" -p "$(cat /app/prompt.txt)"

echo "--- Gemini Agent Run Finished ---"