#!/usr/bin/env bash
set -euo pipefail

# Assign input values to variables
GRADLE_FILE="${IN_GRADLE_FILE:-app/build.gradle.kts}"
EXPOSE_CODE="${IN_EXPOSE_CODE:-true}"
EXPOSE_NAME="${IN_EXPOSE_NAME:-true}"

# Check if the build.gradle.kts file exists
if [ ! -f "$GRADLE_FILE" ]; then
    echo "::error file=${GRADLE_FILE}::Error: ${GRADLE_FILE} file not found."
    exit 1
fi

# Echo the input values
echo "EXPOSE_CODE is $EXPOSE_CODE, EXPOSE_NAME is $EXPOSE_NAME"

# Check if EXPOSE_CODE is true for extracting Android version code
if [ "$EXPOSE_CODE" = 'true' ]; then
    # Extract Android version code as string
    ANDROID_VERSION_CODE=$(grep -E '^[[:space:]]*versionCode[[:space:]]*=' "$GRADLE_FILE" | head -n 1 | sed -E 's/.*=[[:space:]]*([0-9]+).*/\1/' || true)
    if [ -z "$ANDROID_VERSION_CODE" ] || [[ ! "$ANDROID_VERSION_CODE" =~ ^[0-9]+$ ]]; then
        echo "::error file=${GRADLE_FILE}::Error: Unable to extract version code."
        exit 1
    fi

    # Expose the extracted Android version code as an environment variable and step output
    echo "ANDROID_VERSION_CODE=$ANDROID_VERSION_CODE" >> "$GITHUB_ENV"
    echo "version_code=$ANDROID_VERSION_CODE" >> "$GITHUB_OUTPUT"
fi

# Check if EXPOSE_NAME is true for extracting version name
if [ "$EXPOSE_NAME" = 'true' ]; then
    # Extract Android version name
    ANDROID_VERSION_NAME=$(grep -E '^[[:space:]]*versionName[[:space:]]*=' "$GRADLE_FILE" | head -n 1 | sed -E 's/.*=[[:space:]]*["'\'']([^"'\'']+)["'\''].*/\1/' || true)
    if [ -z "$ANDROID_VERSION_NAME" ]; then
        echo "::error file=${GRADLE_FILE}::Error: Unable to extract version name."
        exit 1
    fi

    # Expose the extracted Android version name as an environment variable and step output
    echo "ANDROID_VERSION_NAME=$ANDROID_VERSION_NAME" >> "$GITHUB_ENV"
    echo "version_name=$ANDROID_VERSION_NAME" >> "$GITHUB_OUTPUT"
fi

