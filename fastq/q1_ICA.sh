#perform a quality check on the gzip compressed fastq format paired-end raw sequence data using the installed fastqc programme
for fq in *.fq.gz; do
	fastqc "$fq" -o  quality_check/
done
