#!/bin/bash
#SBATCH --account=def-sushant
#SBATCH --nodes=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=32G # MEMORY PER NODE
#SBATCH --time=3:00:00 #hrs:mins:secs
#SBATCH --job-name=process_gquad_beds
#SBATCH --output=process_gquad_beds.o
#SBATCH --error=process_gquad_beds.e

module load python/3.10
module load scipy-stack
module load bedtools

repo_root="${PHASED_HAP_ROOT:-${SLURM_SUBMIT_DIR:-$PWD}}"
python "$repo_root/annotation_scripts_wholegenome/process_gquad_beds_quadron.py"
