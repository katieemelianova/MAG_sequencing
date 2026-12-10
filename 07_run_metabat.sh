#!/bin/bash
#
#SBATCH --cpus-per-task=24
#SBATCH --mem=200GB
#SBATCH --partition=basic
#SBATCH --job-name=metabat
#SBATCH --time=1-00:00:00

module load MetaBAT/2.18-GCC-14.3.0

# metabat2 -i A.contigs.fasta -a A.depth.txt -o A_metabat2/A_bin -t 16

metabat2 -i $1 -a $2 -o $3 -t 24


