#!/bin/bash
#
#SBATCH --cpus-per-task=28
#SBATCH --mem=200GB
#SBATCH --partition=basic
#SBATCH --job-name=spartina_assemble
#SBATCH --time=2-00:00:00

ml SPAdes/4.2.0-GCC-14.3.0

metaspades.py --12 $1 -o $2 -t 28 -m 200
