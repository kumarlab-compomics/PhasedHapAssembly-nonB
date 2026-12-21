#!/bin/bash
#SBATCH --account=def-sushant
#SBATCH --nodes=1
#SBATCH --cpus-per-task=32
#SBATCH --mem=150G # MEMORY PER NODE
#SBATCH --time=10:00:00 #hrs:mins:secs
#SBATCH --job-name=create_density_plots
#SBATCH --output=create_density_plots.o
#SBATCH --error=create_density_plots.e

module load python/3.11
module load scipy-stack

repo_root="${PHASED_HAP_ROOT:-${SLURM_SUBMIT_DIR:-$PWD}}"
python "$repo_root/analysis_scripts/flanking_sv_mei_analysis/create_density_plots_flanks.py"
