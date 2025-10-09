#first merge all the .bam into 1 file
samtools merge merged.bam bam_files/*.bam

#sort
samtools -o sorted.bam merged.bam

#index
samtools index sorted.bam

#alignments
bedtools coverage -a TriTrypDB-46_TcongolenseIL3000_2019.bed -b sorted.bam -counts > genecounts.bed

#only gene name and number of alignments
cut -f4,6 genecounts.bed > gene_alignments.txt
