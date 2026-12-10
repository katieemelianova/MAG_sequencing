#!/bin/bash
#
#SBATCH --cpus-per-task=32
#SBATCH --mem=150GB
#SBATCH --partition=basic
#SBATCH --job-name=spartina_unmapped
#SBATCH --time=1-00:00:00

module load snakemake
module load BWA/0.7.19-GCCcore-14.3.0
module load SAMtools/1.25-GCC-14.3.0

snakemake -s Snakemake.remove_plant_reads run --cores 32

