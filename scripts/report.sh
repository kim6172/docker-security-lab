#!/bin/bash
set -e
REPORT_JSON="./reports/trivy-report.json"
REPORT_MD="./reports/docker-security-report.md"
echo "# 🛡️ Rapport de Sécurité Docker" > "$REPORT_MD"
echo "_Généré le $(date)_" >> "$REPORT_MD"
echo "" >> "$REPORT_MD"
if [ -f "$REPORT_JSON" ]; then
echo "## Vulnérabilités détectées" >> "$REPORT_MD"
jq -r
'.Results[] | select(.Vulnerabilities != null) | .Vulnerabilities[] | "- **\
(.VulnerabilityID)** : \(.Title) \n Package : \(.PkgName) \n Sévérité : \
(.Severity)"' "$REPORT_JSON" >> "$REPORT_MD"
else
echo "Aucun rapport Trivy trouvé." >> "$REPORT_MD"
fi
# Ajout d'un sommaire simple
VCOUNT=$(jq '[.Results[] | .Vulnerabilities[]? | select(.Severity=="HIGH"
or .Severity=="CRITICAL")] | length' "$REPORT_JSON" 2>/dev/null | awk '{s+=$1}END{print s+0}')
echo "" >> "$REPORT_MD"
echo "## Résumé" >> "$REPORT_MD"
echo "Vulnérabilités totales HIGH/CRITICAL détectées : $VCOUNT" >> "$REPORT_MD"
echo "" >> "$REPORT_MD"
echo "✅ Rapport généré : $REPORT_MD"
