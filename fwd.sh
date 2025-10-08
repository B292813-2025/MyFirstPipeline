mkdir -p alignments

for fq1 in fastq/*_1.fq.gz; do
    fq2="${fq1/_1/_2}"
    sample=$(basename "$fq1" _1.fq.gz)
    bowtie2 -x Tcongo_genome/Tcongo_index -1 "$fq1" -2 "$fq2" -S alignments/"$sample".sam
done


