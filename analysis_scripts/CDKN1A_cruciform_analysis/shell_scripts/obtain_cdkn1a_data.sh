#!/bin/bash
#SBATCH --account=def-sushant
#SBATCH --nodes=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=32G # MEMORY PER NODE
#SBATCH --time=1:00:00 #hrs:mins:secs
#SBATCH --job-name=obtain_cdkn1a_data
#SBATCH --output=obtain_cdkn1a_data.o
#SBATCH --error=obtain_cdkn1a_data.e

module load python/3.11
module load scipy-stack

repo_root="${PHASED_HAP_ROOT:-${SLURM_SUBMIT_DIR:-$PWD}}"
python "$repo_root/analysis_scripts/CDKN1A_cruciform_analysis/obtain_cdkn1a_data.py"
