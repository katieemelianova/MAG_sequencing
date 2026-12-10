#!/bin/bash
#
#SBATCH --cpus-per-task=24
#SBATCH --mem=100GB
#SBATCH --partition=basic
#SBATCH --job-name=sp_map
#SBATCH --time=2-00:00:00

module load BWA/0.7.19-GCCcore-14.3.0
module load SAMtools/1.25-GCC-14.3.0


##ls JMF-2508-06-0014-23TG72LT3g-02_spartina_unmapped.fastq | while read f; do ls *_metaspades/contigs.fasta | while read i; do echo $f; outdir=`dirname $i`; outbam="$outdir/JMF-2508-06-0014-23TG72LT3g-02.bam"; sbatch 04_map_to_assembly.sh $i $f $outbam; done; done
##ls JMF-2508-06-0017-23TG72LT3g-03_spartina_unmapped.fastq | while read f; do ls *_metaspades/contigs.fasta | while read i; do echo $f; outdir=`dirname $i`; outbam="$outdir/JMF-2508-06-0017-23TG72LT3g-03.bam"; sbatch 04_map_to_assembly.sh $i $f $outbam; done; done
##ls JMF-2508-06-0028-23TG72LT3g-04_spartina_unmapped.fastq | while read f; do ls *_metaspades/contigs.fasta | while read i; do echo $f; outdir=`dirname $i`; outbam="$outdir/JMF-2508-06-0028-23TG72LT3g-04.bam"; sbatch 04_map_to_assembly.sh $i $f $outbam; done; done
##ls JMF-2508-06-0031-23TG72LT3g-05_spartina_unmapped.fastq | while read f; do ls *_metaspades/contigs.fasta | while read i; do echo $f; outdir=`dirname $i`; outbam="$outdir/JMF-2508-06-0031-23TG72LT3g-05.bam"; sbatch 04_map_to_assembly.sh $i $f $outbam; done; done
##ls JMF-2508-06-0034-23TG72LT3g-06_spartina_unmapped.fastq | while read f; do ls *_metaspades/contigs.fasta | while read i; do echo $f; outdir=`dirname $i`; outbam="$outdir/JMF-2508-06-0034-23TG72LT3g-06.bam"; sbatch 04_map_to_assembly.sh $i $f $outbam; done; done
##ls JMF-2508-06-0048-23TG72LT3g-07_spartina_unmapped.fastq | while read f; do ls *_metaspades/contigs.fasta | while read i; do echo $f; outdir=`dirname $i`; outbam="$outdir/JMF-2508-06-0048-23TG72LT3g-07.bam"; sbatch 04_map_to_assembly.sh $i $f $outbam; done; done
##ls JMF-2508-06-0057-23TG72LT3g-08_spartina_unmapped.fastq | while read f; do ls *_metaspades/contigs.fasta | while read i; do echo $f; outdir=`dirname $i`; outbam="$outdir/JMF-2508-06-0057-23TG72LT3g-08.bam"; sbatch 04_map_to_assembly.sh $i $f $outbam; done; done
##ls JMF-2508-06-0071-23TG72LT3g-09_spartina_unmapped.fastq | while read f; do ls *_metaspades/contigs.fasta | while read i; do echo $f; outdir=`dirname $i`; outbam="$outdir/JMF-2508-06-0071-23TG72LT3g-09.bam"; sbatch 04_map_to_assembly.sh $i $f $outbam; done; done
##ls JMF-2508-06-0092-23TG72LT3g-10_spartina_unmapped.fastq | while read f; do ls *_metaspades/contigs.fasta | while read i; do echo $f; outdir=`dirname $i`; outbam="$outdir/JMF-2508-06-0092-23TG72LT3g-10.bam"; sbatch 04_map_to_assembly.sh $i $f $outbam; done; done
#ls JMF-2508-06-0095-23TG72LT3g-01_spartina_unmapped.fastq | while read f; do ls *_metaspades/contigs.fasta | while read i; do echo $f; outdir=`dirname $i`; outbam="$outdir/JMF-2508-06-0095-23TG72LT3g-01.bam"; sbatch 04_map_to_assembly.sh $i $f $outbam; done; done

#bwa index $1
bwa mem -t 24 -p $1 $2 | samtools sort --threads 24 -o $3 -
samtools index $3
