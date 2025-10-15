volcano_plots.r contains r code to generate a volcano plot from RNAseq data. 

This code requires that you have done a differential expression analysis to compare the transcriptomes of 2 samples, and have the results saved to a .csv file with the following columns:
	genes: gene names
	log2FC: log2 fold-change values
	FDR: false discovery rate values

Default parameters:
	Significantly up-regulated genes: log2FC > 1 and FDR < 0.05
	Significantly down-regulated genes: log2FC < -1 and FDR < 0.05
	Significantly up-regulated genes are plotted in red, significantly down-regulated genes are plotted in blue, and all other genes are plotted in grey
	The 10 most highly up- and down-regulated genes (based on log2FC values) are additionally labelled with their gene name on the volcano plot
