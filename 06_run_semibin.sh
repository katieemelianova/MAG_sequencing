#!/bin/bash
#
#SBATCH --cpus-per-task=24
#SBATCH --mem=200GB
#SBATCH --partition=basic
#SBATCH --job-name=semibin
#SBATCH --time=1-00:00:00


module load Conda; conda activate SemiBin-2.6.1


#SemiBin2 single_easy_bin -i contigs.fa -b *.bam -o semibin_out --threads 16
#ls -d *_metaspades | while read i; do sbatch 06_run_semibin.sh $i/contigs.fasta $i/semibin_out $i/*bam; done

contigs=$1
out=$2
shift 2

SemiBin2 single_easy_bin -i "$contigs" -o "$out" --threads 24 -b "$@" --threads 24

