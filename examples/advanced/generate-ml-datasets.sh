#!/bin/bash

# Advanced ML Dataset Generation Example
# This script demonstrates advanced synthetic data generation

echo "🤖 Starting Advanced ML Dataset Generation"
echo "Generating comprehensive ML training datasets..."
echo ""

# Configuration
DATASET_SIZE=10000
BATCH_SIZE=1000
OUTPUT_DIR="./ml-datasets"

echo "📊 Configuration:"
echo "  Dataset Size: $DATASET_SIZE records"
echo "  Batch Size: $BATCH_SIZE"
echo "  Output Directory: $OUTPUT_DIR"
echo ""

# Generate datasets
echo "🔄 Generating synthetic datasets..."

# PR Dataset
echo "  📝 Generating PR dataset..."
curl -X POST http://localhost:8089/api/synthetic-data/generate \
  -H "Content-Type: application/json" \
  -d "{
    \"datasetType\": \"pr\",
    \"recordCount\": $DATASET_SIZE,
    \"outputPath\": \"$OUTPUT_DIR/pr_dataset.json\"
  }"

# System Run Dataset
echo "  🏃 Generating system run dataset..."
curl -X POST http://localhost:8089/api/synthetic-data/generate \
  -H "Content-Type: application/json" \
  -d "{
    \"datasetType\": \"system-run\",
    \"recordCount\": $DATASET_SIZE,
    \"outputPath\": \"$OUTPUT_DIR/system_run_dataset.json\"
  }"

# E-commerce Flow Dataset
echo "  🛒 Generating e-commerce flow dataset..."
curl -X POST http://localhost:8089/api/synthetic-data/generate \
  -H "Content-Type: application/json" \
  -d "{
    \"datasetType\": \"ecommerce-flow\",
    \"recordCount\": $DATASET_SIZE,
    \"outputPath\": \"$OUTPUT_DIR/ecommerce_flow_dataset.json\"
  }"

echo ""
echo "✅ ML dataset generation completed!"
echo "📁 Datasets saved to: $OUTPUT_DIR"
