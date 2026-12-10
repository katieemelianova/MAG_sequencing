#!/bin/bash
#
#SBATCH --cpus-per-task=24
#SBATCH --mem=150GB
#SBATCH --partition=basic
#SBATCH --job-name=gtdbclass
#SBATCH --time=1-00:00:00


ml Conda
conda activate GTDBTk-2.7.2

#gtdbtk classify_wf --genome_dir spartina_mags --out_dir spartina_mags_classifieid

gtdbtk classify_wf --genome_dir $1 --out_dir $2 --extension fa --cpus 24
