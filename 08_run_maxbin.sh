#!/bin/bash
#
#SBATCH --cpus-per-task=24
#SBATCH --mem=200GB
#SBATCH --partition=basic
#SBATCH --job-name=maxbin
#SBATCH --time=1-00:00:00


module load MaxBin/2.2.7-gompi-2024a

run_MaxBin.pl -contig $1 -abund $2 -out $3 -thread 24
