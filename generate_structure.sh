#!/bin/bash

FEATURE_NAMES=("auth" "orders" "ai_assistant")

for FEATURE in "${FEATURE_NAMES[@]}"; do
  echo "📦 Creating structure for: $FEATURE"

  BASE_DIR="lib/features/$FEATURE"

  # DATA Layer
  mkdir -p $BASE_DIR/data/dto
  mkdir -p $BASE_DIR/data/models
  mkdir -p $BASE_DIR/data/repositories
  mkdir -p $BASE_DIR/data/datasource

  touch $BASE_DIR/data/dto/${FEATURE}_dto.dart
  touch $BASE_DIR/data/models/${FEATURE}_model.dart
  touch $BASE_DIR/data/repositories/${FEATURE}_repository_impl.dart
  touch $BASE_DIR/data/datasource/${FEATURE}_remote_data_source.dart
  touch $BASE_DIR/data/datasource/${FEATURE}_remote_data_source_impl.dart

  # DOMAIN Layer
  mkdir -p $BASE_DIR/domain/entities
  mkdir -p $BASE_DIR/domain/repositories
  mkdir -p $BASE_DIR/domain/usecases

  touch $BASE_DIR/domain/entities/${FEATURE}_entity.dart
  touch $BASE_DIR/domain/entities/${FEATURE}_failure.dart
  touch $BASE_DIR/domain/repositories/i_${FEATURE}_repository.dart
  touch $BASE_DIR/domain/usecases/${FEATURE}_usecases.dart

  # PRESENTATION Layer
  mkdir -p $BASE_DIR/presentation/bloc
  mkdir -p $BASE_DIR/presentation/pages
  mkdir -p $BASE_DIR/presentation/widgets

  touch $BASE_DIR/presentation/bloc/${FEATURE}_bloc.dart
  touch $BASE_DIR/presentation/pages/${FEATURE}_page.dart
  touch $BASE_DIR/presentation/widgets/${FEATURE}_widget.dart

  echo "✅ Done: $FEATURE"
done