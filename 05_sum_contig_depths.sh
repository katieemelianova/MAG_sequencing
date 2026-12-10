#!/bin/bash
#SBATCH --cpus-per-task=4
#SBATCH --mem=48GB
#SBATCH --partition=basic
#SBATCH --job-name=depths
#SBATCH --time=1-00:00:00


export OMP_NUM_THREADS=${SLURM_CPUS_PER_TASK}

module load MetaBAT/2.18-GCC-14.3.0


jgi_summarize_bam_contig_depths $1/*bam --outputDepth $1/contigs_coverage.txt --percentIdentity 98 


