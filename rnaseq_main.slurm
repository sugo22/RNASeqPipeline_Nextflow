#!/bin/bash
#SBATCH --job-name=RNASEQ_main
#SBATCH --output=mainnf.out
#SBATCH --error=mainnf.err
#SBATCH --mem=8000
#SBATCH -c 1

#JOB LOG HEADER
perl -E 'say"="x80'; echo "JOB STARTED: `date`"; echo "NODE: `hostname`"; echo "SCRIPT ${0}:"; cat $0; perl -E 'say"="x80'

#SOFTWARE REQUIREMENTS

#VARIABLES
nextflow run main.nf --str 'Bonjour le monde'

# COMMAND(s) TO RUN


#JOB LOG FOOTER
perl -E 'say"="x80'; echo "JOB COMPLETED: `date`"; perl -E 'say"="x80'
