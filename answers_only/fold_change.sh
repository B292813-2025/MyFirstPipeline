#get gene name and raw count
cut -f1,6 genecounts.bed > original_data.txt

#fold change
awk -F'\t' 'NR==FNR && NR>1 {number = $3 + 0
if (number>0) avg[$1] = number
desc[$1] = $2
next}
($1 in avg) {number2 = avg[$1] + 0
if (number2>0) {fc = $2/number2; print $1, desc[$1], fc}
else {print $1, desc[$1], "NA"}}' average_counts_per_gene.txt original_data.txt > fold_change.txt

#sort largest to smallest
awk '{print $NF, $0}' fold_change.txt | sort -k1 -nr | cut -d' ' -f2- > fold_change_sorted.txt

