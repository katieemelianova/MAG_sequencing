#!/bin/bash
#SBATCH --job-name=multiqc
#SBATCH --cpus-per-task=1
#SBATCH --mem=10GB
#SBATCH --nice=0000
#SBATCH --output=multiqc_%j.out
#SBATCH --error=multiqc_%j.err
#SBATCH --partition=basic
#SBATCH --time=4-00:00:00
#internal variables of memory and threads must be set inside
#sbatch .sh

WD=$PWD

module purge
module load Conda; conda activate MultiQC-1.35

rsync *zip $TMPDIR
rsync *html $TMPDIR

pushd $TMPDIR

multiqc . -o .

popd

rsync $TMPDIR/multiqc_report.html .
