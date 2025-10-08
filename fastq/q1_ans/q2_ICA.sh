#Assess the numbers and quality of the raw sequence data based on the output(s) of fastqc
for uzip in *.zip; do
	unzip "$uzip" -d unzipped_files
done
