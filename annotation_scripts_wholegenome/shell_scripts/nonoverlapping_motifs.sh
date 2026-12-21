#!/bin/bash
#SBATCH --account=def-sushant
#SBATCH --nodes=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=64G # MEMORY PER NODE
#SBATCH --time=3:00:00 #hrs:mins:secs
#SBATCH --job-name=nonoverlapping_motifs
#SBATCH --output=nonoverlapping_motifs.o
#SBATCH --error=nonoverlapping_motifs.e

module load python/3.10
module load scipy-stack
module load bedtools

repo_root="${PHASED_HAP_ROOT:-${SLURM_SUBMIT_DIR:-$PWD}}"
python "$repo_root/annotation_scripts_wholegenome/nonoverlapping_motifs.py"
