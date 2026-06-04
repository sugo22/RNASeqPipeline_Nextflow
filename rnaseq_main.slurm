#!/bin/bash
#SBATCH --job-name=RNASEQ_main
#SBATCH --output=mainnf.out
#SBATCH --mem=8000
#SBATCH -c 1

#JOB LOG HEADER
perl -E 'say"="x80'; echo "JOB STARTED: `date`"; echo "NODE: `hostname`"; echo "SCRIPT ${0}:"; cat $0; perl -E 'say"="x80'

#SOFTWARE REQUIREMENTS
if [-d work/ .nextflow.log .nextflow/]; then
    rm -r work/ .nextflow.log .nextflow/ mainnf.out
fi

#VARIABLES

# COMMAND(s) TO RUN
nextflow run Genome_Build.nf --outdir results

#JOB LOG FOOTER
perl -E 'say"="x80'; echo "JOB COMPLETED: `date`"; perl -E 'say"="x80'
