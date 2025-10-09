awk -F'\t' 'NR>1 {
    sum[$1] += $6;          # column 6 is the count
    count[$1]++;             # count occurrences
    desc[$1] = $5;           # column 5 is description
} 
END {
    OFS="\t"
    print "Gene_ID", "Description", "Average_Count"
    for (gene in sum) 
        print gene, desc[gene], sum[gene]/count[gene]
}' genecounts.bed > average_counts_per_gene.txt

