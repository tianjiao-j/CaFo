#!/bin/bash

for DATASET in dtd caltech101 ucf food101 fgvc eurosat pets oxford_flowers cars sun
do
  for SHOT in 1 2 4 8 16
  do
    echo "Running experiments for dataset: $DATASET with $SHOT-shot learning"
    python main.py --config configs/${DATASET}/${SHOT}shot.yaml
  done
done