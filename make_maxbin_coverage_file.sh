ls -d *_metaspades | while read i; do tail -n +2 $i/contigs_coverage.txt | cut -f 1,4 > $i/contigs_coverage_maxbin.txt; done
