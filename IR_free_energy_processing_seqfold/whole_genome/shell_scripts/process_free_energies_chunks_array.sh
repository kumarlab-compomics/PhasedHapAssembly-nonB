#!/bin/bash
#SBATCH --account=def-sushant
#SBATCH --nodes=1
#SBATCH --cpus-per-task=32
#SBATCH --mem=100G # MEMORY PER NODE
#SBATCH --time=48:00:00 #hrs:mins:secs
#SBATCH --job-name=process_free_energies_chunks_array
#SBATCH --output=process_free_energies_chunks_array_%A_%a.o
#SBATCH --error=process_free_energies_chunks_array_%A_%a.e
#SBATCH --array=0-129


module load python/3.11
module load scipy-stack

repo_root="${PHASED_HAP_ROOT:-${SLURM_SUBMIT_DIR:-$PWD}}"
python "$repo_root/IR_free_energy_processing_seqfold/whole_genome/process_free_energies_chunks_array_wholegenome.py" "${SLURM_ARRAY_TASK_ID:?Slurm array task ID required}"
