#!/bin/bash
#
#SBATCH --cpus-per-task=24
#SBATCH --mem=100GB
#SBATCH --partition=basic
#SBATCH --job-name=checkm
#SBATCH --time=1-00:00:00

module load CheckM2

#checkm2 predict -i JMF-2508-06-0057-23TG72LT3g-08_metaspades/das_tool_DASTool_bins -o JMF-2508-06-0057-23TG72LT3g-08_metaspades/das_tool_checkm -x fa

checkm2 predict -i $1 -o $2 -x fa

