#!/bin/bash
#SBATCH --account=def-sushant
#SBATCH --nodes=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=32G # MEMORY PER NODE
#SBATCH --time=10:00:00 #hrs:mins:secs
#SBATCH --job-name=process_bed_files
#SBATCH --output=process_bed_files.o
#SBATCH --error=process_bed_files.e

module load python/3.10
module load scipy-stack
module load bedtools

repo_root="${PHASED_HAP_ROOT:-${SLURM_SUBMIT_DIR:-$PWD}}"
python "$repo_root/centromere_processing_scripts/process_bed_files_chr.py"
