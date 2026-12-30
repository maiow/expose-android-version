<p align="center">
  <img src="https://github.com/maiow/expose-android-version/actions/workflows/test.yml/badge.svg"> &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; 
  <img src="https://badge.fury.io/gh/maiow%2Fexpose-android-version.svg"> &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
  <img src="https://img.shields.io/github/last-commit/maiow/expose-android-version">
</p>

This action exposes the version name and version code from your Android app's `build.gradle.kts` file as both **environment variables** (`$GITHUB_ENV`) and **step outputs** (`$GITHUB_OUTPUT`).

By default, it looks for a `build.gradle.kts` file located in the `app/` directory, or you can pass a custom path for multi-module projects.

### Inputs:

1. `EXPOSE_CODE`: Optional, default is **'true'**. If you don't want the **version code** exposed, set it to **'false'**.

2. `EXPOSE_NAME`: Optional, default is **'true'**. If you don't want the **version name** exposed, set it to **'false'**.

3. `GRADLE_FILE`: Optional, default is **'app/build.gradle.kts'**. Path to the `build.gradle.kts` file if your Android module lives in a different directory.

### Outputs & Environment Variables:

Depending on your set values, the action exposes:

* **Environment variables:** `ANDROID_VERSION_CODE` and `ANDROID_VERSION_NAME` (both as strings).
* **Step outputs:** `steps.<step_id>.outputs.version_code` and `steps.<step_id>.outputs.version_name`.

### Example:

```yaml
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout repo
        uses: actions/checkout@v4

      - name: Expose version name
        id: app_version
        uses: maiow/expose-android-version@v1.1.0
        with:
          EXPOSE_CODE: 'false'

      - name: Print extracted version
        run: |
          echo "From env: \$ANDROID_VERSION_NAME"
          echo "From output: \${{ steps.app_version.outputs.version_name }}"

```
~~~~~~~
Depending on your configuration, the action extracts `versionCode` and `versionName` from your `build.gradle.kts` file and exposes them as strings in both **environment variables** (`ANDROID_VERSION_CODE`, `ANDROID_VERSION_NAME`) and **step outputs** (`version_code`, `version_name`).

See [Android CI sample](https://github.com/maiow/AndroidCISample) for another example of usage.

