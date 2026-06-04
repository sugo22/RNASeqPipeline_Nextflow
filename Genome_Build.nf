// Default parameter input
def species = "mus_musculus"
def assembly = "GRCm39"
def ensembl_release = "115"
def outdir = "results"
def outprefix = "genome_build"
def fasta_url = "ftp://ftp.ensembl.org/pub/release-${ensembl_release}/fasta/${species}/dna/${species}.${assembly}.dna.primary_assembly.fa.gz"
def gtf_url = "ftp://ftp.ensembl.org/pub/release-${ensembl_release}/gtf/${species}/${species}.${assembly}.${ensembl_release}.gtf.gz"

// genom download process
process download_genome {
    publishDir "results/genome"
    output:
    path "genome.fa.gz"
    path "annotation.gtf.gz"
    script:
    """    
    wget -O genome.fa.gz ${fasta_url}
    wget -O annotation.gtf.gz ${gtf_url}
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