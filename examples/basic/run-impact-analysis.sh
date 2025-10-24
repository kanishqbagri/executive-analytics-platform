#!/bin/bash

# Basic Impact Analysis Example
# This script demonstrates basic impact analysis functionality

echo "🧠 Starting Basic Impact Analysis"
echo "Analyzing PR impact on microservices..."
echo ""

# Simulate PR data
PR_DATA='{
  "prId": "12345",
  "serviceName": "user-service",
  "linesChanged": 150,
  "filesChanged": 8,
  "author": "developer@example.com",
  "title": "Add user authentication improvements"
}'

echo "📊 PR Data:"
echo "$PR_DATA" | jq '.'
echo ""

# Call impact analysis API
echo "🔍 Running impact analysis..."
curl -X POST http://localhost:8087/api/impact-analysis/predict \
  -H "Content-Type: application/json" \
  -d "$PR_DATA" \
  | jq '.'

echo ""
echo "✅ Impact analysis completed!"
