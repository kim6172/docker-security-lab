#!/bin/bash
set -e
REPORT_DIR="./reports"
mkdir -p "$REPORT_DIR"
IMAGE_NAME="insecure-app"
echo "=== 🔍 Scan de l’image Docker avec Trivy ==="
trivy image "$IMAGE_NAME" --format json --output "$REPORT_DIR/trivy-
report.json"
echo "=== 📋 Rapport JSON généré dans $REPORT_DIR/trivy-report.json ==="
