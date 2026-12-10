#!/bin/bash
#
#SBATCH --job-name=fastp
#SBATCH --cpus-per-task=16
#SBATCH --mem=100GB
#SBATCH --nice=0000
#SBATCH --output=fastp_%j.out
#SBATCH --error=fastp_%j.err
#SBATCH --no-requeue
#SBATCH --partition=basic
#SBATCH --time=1-00:00:00
#internal variables of memory and threads must be set inside
#sbatch .sh genome_dir interleaved_dir

WD=$PWD


module load fastp/1.3.3

fastp --in1 $1 --in2 $2 -j ${3}.json --thread 16 -l 50 -e 28 --cut_right -g --stdout > ${3}.cleaned.interleave.fastq

pigz -p 16 ${3}.cleaned.interleave.fastq
