#!/bin/bash
#SBATCH --account=def-sushant
#SBATCH --nodes=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G # MEMORY PER NODE
#SBATCH --time=1:00:00 # hrs:mins:secs
#SBATCH --job-name=create_centromere_bed
#SBATCH --output=create_centromere_bed.o
#SBATCH --error=create_centromere_bed.e

module load python/3.10
module load scipy-stack
module load bedtools

repo_root="${PHASED_HAP_ROOT:-${SLURM_SUBMIT_DIR:-$PWD}}"
python "$repo_root/centromere_processing_scripts/create_centromere_bed.py"
