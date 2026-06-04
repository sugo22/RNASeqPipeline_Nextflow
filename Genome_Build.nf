//Nextflow script for building genome index for RNA-seq analysis. This script downloads the reference genome and annotation files, and builds the genome index using HISAT2.

// Default parameter input
params.outdir = "results"
params.species = "mus_musculus"
params.assembly = "GRCm39"
params.ensembl_release = "115"
params.gtf = "gencode.vM30.annotation.gtf"
params.output_prefix = "genome_build"
params.fasta_url = "ftp://ftp.ensembl.org/pub/release-${params.ensembl_release}/fasta/${params.species}/dna/${params.species}.${params.assembly}.dna.primary_assembly.fa.gz"
params.gtf_url = "ftp://ftp.ensembl.org/pub/release-${params.ensembl_release}/gtf/${params.species}/${params.species}.${params.assembly}.${params.ensembl_release}.gtf.gz"


// genom download process
process download_genome {
    publishDir "results/genome"
    output:
    path "genome.fa.gz"
    path "annotation.gtf.gz"
    script:
    """
    wget -O genome.fa.gz ${params.fasta_url}
    wget -O annotation.gtf.gz ${params.gtf_url}
    """
}    
process build_genome_index {
    publishDir "results/genome"
    input:
    path "genome.fa.gz"
    path "annotation.gtf.gz"
    output:
    path "genome_index"
    script:
    """    
    hisat2-build genome.fa.gz genome_index
    gffread annotation.gtf.gz -g genome.fa.gz -w transcripts.fa
    hisat2-build transcripts.fa genome_index
    """
}