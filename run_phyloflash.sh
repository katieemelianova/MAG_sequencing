#!/bin/bash
#
#SBATCH --cpus-per-task=28
#SBATCH --mem=100GB
#SBATCH --partition=basic
#SBATCH --job-name=phyloflash
#SBATCH --time=1-00:00:00

module load Conda; conda activate phyloFlash-3.4.2

phyloFlash.pl -CPUs 28 -lib JMF-2508-06-0014-23TG72LT3g-02_pf -read1 JMF-2508-06-0014-23TG72LT3g-02.cleaned.interleave.fastq.gz -interleaved
