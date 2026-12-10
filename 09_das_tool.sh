#!/bin/bash
#
#SBATCH --cpus-per-task=24
#SBATCH --mem=60GB
#SBATCH --partition=basic
#SBATCH --job-name=dastool
#SBATCH --time=1-00:00:00



module load DAS_Tool/1.1.7-foss-2025a-R-4.5.1

#ls -d *_metaspades | while read i; do Fasta_to_Contig2Bin.sh --input_folder $i/metabat2_out -e fa > $i/metabat2dastool.tsv; echo "hello"; done
#ls -d *_metaspades | while read i; do Fasta_to_Contig2Bin.sh --input_folder $i/maxbin_bins/ -e fasta > $i/maxbindastool.tsv; done

#ls -d *_metaspades | while read i; do gunzip $i/semibin_out/output_bins/*fa.gz; Fasta_to_Contig2Bin.sh --input_folder $i/semibin_out/output_bins -e fa > $i/semibindastool.tsv; done


#ls -d *_metaspades | while read i; do mb=`echo $i/maxbindastool.tsv`; mt=`echo $i/metabat2dastool.tsv`; sm=`echo $i/semibindastool.tsv`; contigs=`echo $i/contigs.fasta`; DAS_Tool -i $mb,$mt,$sm -l maxbin,metabat,semibin -c $contigs -o $i/das_tool --write_bins -t 24; done


DAS_Tool -i $1,$2,$3 -l maxbin,metabat,semibin -c $4 -o $5 --write_bins -t 24
