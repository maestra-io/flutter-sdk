#!/bin/bash

# Add changelog to the index and create a commit
common_yaml="maestra/pubspec.yaml"
current_version=$(grep -E '^version: ' "$common_yaml" | cut -d':' -f2)

# Update maestra_android dependency
if ! grep -q "path: '../maestra_android'" "$common_yaml"; then
  sed -i '' "s/  maestra_android:.*/  maestra_android:\n    path: '..\/maestra_android'/" $common_yaml
fi

# Update maestra_ios dependency
if ! grep -q "path: \"..\/maestra_ios\"" "$common_yaml"; then
  sed -i '' "s/  maestra_ios:.*/  maestra_ios:\n    path: \"..\/maestra_ios\"/" $common_yaml
fi

# Update maestra_platform_interface dependency in common yaml
if ! grep -q "path: \"..\/maestra_platform_interface\"" "$common_yaml"; then
  sed -i '' "s/  maestra_platform_interface:.*/  maestra_platform_interface:\n    path: \"..\/maestra_platform_interface\" /" $common_yaml
fi

android_yaml="maestra_android/pubspec.yaml"
# Update maestra_platform_interface dependency in android yaml
if ! grep -q "path: \"..\/maestra_platform_interface\"" "$android_yaml"; then
  sed -i '' "s/  maestra_platform_interface:.*/  maestra_platform_interface:\n    path: \"..\/maestra_platform_interface\" /" $android_yaml
fi

ios_yaml="maestra_ios/pubspec.yaml"
# Update maestra_platform_interface dependency in ios yaml
if ! grep -q "path: \"..\/maestra_platform_interface\"" "$ios_yaml"; then
  sed -i '' "s/  maestra_platform_interface:.*/  maestra_platform_interface:\n    path: \"..\/maestra_platform_interface\" /" $ios_yaml
fi

echo 'Local dependencies updated'
