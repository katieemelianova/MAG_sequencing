#!/bin/bash
#
#SBATCH --cpus-per-task=24
#SBATCH --mem=60GB
#SBATCH --partition=basic
#SBATCH --job-name=binette
#SBATCH --time=1-00:00:00


module load Conda; conda activate Binette-1.3.0

#ls -d *_metaspades | while read i; do mb=`echo $i/maxbindastool.tsv`; mt=`echo $i/metabat2dastool.tsv`; sm=`echo $i/semibindastool.tsv`; contigs=`echo $i/contigs.fasta`; DAS_Tool -i $mb,$mt,$sm -l maxbin,metabat,semibin -c $contigs -o $i/das_tool --write_bins -t 24; done

binette --contig2bin_tables $1 $2 $3 --contigs $4 --outdir $5 --checkm2_db /lisc/opt/sw/software/CheckM2/1.1.0-foss-2024a/CheckM2_database/uniref100.KO.1.dmnd --threads 24
