#!/bin/bash

echo "Running build_runner..."

# Generate JSON serialization
flutter packages pub run build_runner build --delete-conflicting-outputs

# Generate dependency injection
flutter packages pub run build_runner build --delete-conflicting-outputs

echo "Build completed successfully!"