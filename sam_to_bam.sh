#converting the .sam files to bam
mkdir bam_files
for s in alignments/*.sam; do
	sample=$(basename "$s" .sam)
	samtools view -bS "$s" > bam_files/"$sample".bam
done
