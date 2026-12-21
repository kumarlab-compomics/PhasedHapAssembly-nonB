#!/bin/bash
#SBATCH --account=def-sushant
#SBATCH --nodes=1
#SBATCH --cpus-per-task=32
#SBATCH --mem=150G # MEMORY PER NODE
#SBATCH --time=2:00:00 #hrs:mins:secs
#SBATCH --job-name=mei_sv_free_energies
#SBATCH --output=mei_sv_free_energies_%A_%a.o
#SBATCH --error=mei_sv_free_energies_%A_%a.e
#SBATCH --array=0-129


module load python/3.11
module load scipy-stack

repo_root="${PHASED_HAP_ROOT:-${SLURM_SUBMIT_DIR:-$PWD}}"
python "$repo_root/IR_free_energy_processing_seqfold/MEI_and_SVs/process_free_energies_chunks_array.py" "${SLURM_ARRAY_TASK_ID:?Slurm array task ID required}"
