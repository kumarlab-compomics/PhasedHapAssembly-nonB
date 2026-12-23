# PhasedHapAssembly-nonB

## Citation

If you use this code in your research, please cite our paper in *Genome Research*.

> Turco A, Boev NB, Kumar S. 2026. Diversity and genomic organization of non-B DNA motifs in haplotype-resolved human genome assemblies. *Genome Res* doi: [10.1101/gr.282171.126](https://doi.org/10.1101/gr.282171.126).

**BibTeX**

```bibtex
@article{Turco2026NonBDNA,
  author  = {Turco, Alexander and Boev, Nadejda B. and Kumar, Sushant},
  title   = {Diversity and genomic organization of {non-B DNA} motifs in haplotype-resolved human genome assemblies},
  journal = {Genome Research},
  year    = {2026},
  doi     = {10.1101/gr.282171.126}
}
```

**Original preprint** — [bioRxiv, version 1 (March 7, 2026)](https://www.biorxiv.org/content/10.64898/2026.03.05.709836v1.full)

## Overview

We analyzed **130 haplotype-resolved genome assemblies from 65 individuals** provided by the Human Genome Structural Variation Consortium (HGSVC). The six classes of non-B DNA motifs we studied were inverted repeats (IRs), mirror repeats (MRs), direct repeats (DRs), A-phased repeats (APRs), G-quadruplexes (G4s), and Z-DNA motifs.

![Overview of haplotype-resolved non-B DNA annotation](figures/workflow_fig.png)

The scripts and notebooks cover genome-wide motif annotation, predicted structural stability, and motif distributions in regulatory elements, centromeres, segmental duplications, structural variants (SVs), and mobile element insertions (MEIs).

## Using the scripts

We ran the scripts independently or in small groups on a high-performance computing cluster. The [repository guide](#repository-guide) links to the scripts for each analysis.

- **Inputs.** Set the file paths, reference genome, and batch identifiers for your data. The figure notebooks read precomputed results from local paths. The full input datasets and intermediate tables are stored separately.
- **Slurm.** Review the account, resource requests, array ranges, and module names before submitting jobs. Submit the Python jobs from the repository root. To submit them from another directory, first run `export PHASED_HAP_ROOT=/absolute/path/to/PhasedHapAssembly-nonB` with the path to your clone.
- **Software.** Individual steps use SAMtools, BamTools, BEDTools, seqtk, R, and the tools listed below. The annotation jobs look for `./gfa` and `Quadron.lib` in the working directory. The Python scripts and notebooks use pandas, NumPy, SciPy, statsmodels, seqfold, Matplotlib, seaborn, statannotations, and UpSetPlot.

## Motif annotation and analysis tools

| Tool | Use |
| --- | --- |
| [Quadron](https://github.com/aleksahak/Quadron) | Predict G4 motifs and assign stability scores. |
| [Non-B gfa (Non-B Motif Search Tool)](https://github.com/abcsFrederick/non-B_gfa) | Annotate IRs, MRs, DRs, APRs, and Z-DNA motifs. |
| [seqfold](https://github.com/Lattice-Automation/seqfold) | Estimate the minimum free energy of predicted IR structures. |
| [Genomic Centromere Profiling (GCP)](https://github.com/GiuntaLab/GCP-Centeny) | Annotate CENP-B boxes and characterize higher-order repeat arrays. |

## HGSVC assembly data

| Annotation Tool | Alignment Reference | Batch                    | Number of Haplotypes | Data Source |
|-----------------|---------------------|--------------------------|----------------------|-------------|
| nBMST & Quadron | CHM13v2.0 & GRCh38  | 20230818_verkko_batch1   | 76                   | [Verkko Batch 1](https://ftp.1000genomes.ebi.ac.uk/vol1/ftp/data_collections/HGSVC3/working/20230818_verkko_batch1/) |
| nBMST & Quadron | CHM13v2.0 & GRCh38  | 20230927_verkko_batch2   | 30                   | [Verkko Batch 2](https://ftp.1000genomes.ebi.ac.uk/vol1/ftp/data_collections/HGSVC3/working/20230927_verkko_batch2/) |
| nBMST & Quadron | CHM13v2.0 & GRCh38  | 20240201_verkko_batch3   | 24                   | [Verkko Batch 3](https://ftp.1000genomes.ebi.ac.uk/vol1/ftp/data_collections/HGSVC3/working/20240201_verkko_batch3/) |
| **Total**       |                     |                          | **130**              |             |

## Repository guide

### 1. [Preprocessing aligned assemblies](preprocessing_aligned_assemblies/)

`phased_haplotype_alignments_20230818_verkko_batch1.sh` filters the haplotype BAM files, splits alignments by chromosome, and converts them to FASTA. The example uses the GRCh38 filenames for batch 1. Adjust the input pattern for other batches and references.

### 2. [Genome-wide motif annotation](annotation_scripts_wholegenome/)

- `find_nonb_motifs_haplotype_array.sh` runs non-B gfa on haplotype FASTA files.
- `nonoverlapping_motifs.py` merges overlapping motif intervals.
- `run_quadron.sh` predicts G4 motifs with Quadron.
- `process_quadron_files.py` converts Quadron output to filtered CSV files for each haplotype.
- `quadron_to_bed.py` converts G4 calls to BED format and merges overlapping intervals by strand.
- `process_gquad_beds_quadron.py` and `process_bed_files.py` summarize G4 and non-B gfa motif coverage, respectively.

### 3. [IR free energy prediction](IR_free_energy_processing_seqfold/)

The following scripts use seqfold to estimate the free energy of IR sequences from non-B gfa annotation tables.

- [`MEI_and_SVs/process_free_energies_chunks_array.py`](IR_free_energy_processing_seqfold/MEI_and_SVs/process_free_energies_chunks_array.py) processes MEI and SV annotations.
- [`whole_genome/process_free_energies_chunks_array_wholegenome.py`](IR_free_energy_processing_seqfold/whole_genome/process_free_energies_chunks_array_wholegenome.py) processes genome-wide annotations.

### 4. [Centromere analysis](centromere_processing_scripts/)

- `create_centromere_bed.py` generates haplotype-specific BED files from HGSVC centromere coordinates.
- `extract_haplotype_centromeres.sh` extracts the corresponding sequences from the unaligned haplotype assemblies.
- `find_nonb_motifs_haplotype_array.sh` runs non-B gfa on centromeric sequences.
- `nonoverlapping_motifs.py` merges overlapping intervals, and `process_bed_files_chr.py` summarizes motif coverage by chromosome.

### 5. [SV and MEI flanks](flank_extraction_processing_scripts/)

- `extract_flanks_newest_arrayjob.sh` extracts 2-kb sequences upstream and downstream of SV breakpoints.
- `flanks_to_fasta.py` converts the extracted sequences from CSV to FASTA for motif annotation.
- `add_metadata.py` links motif annotations in MEI flanks to mobile element metadata.

### 6. [Locus and breakpoint analyses](analysis_scripts/)

- [`CDKN1A_cruciform_analysis`](analysis_scripts/CDKN1A_cruciform_analysis/) contains annotations and code for the IR stability analysis at the *CDKN1A* locus.
- [`flanking_sv_mei_analysis`](analysis_scripts/flanking_sv_mei_analysis/) contains code for plotting motif densities around SV breakpoints.

### 7. [Figure notebooks](main_figures_and_supplementary_notebooks/)

- [`HGSVC_nonB_figures.ipynb`](main_figures_and_supplementary_notebooks/HGSVC_nonB_figures.ipynb) groups analyses by main figure. The regulatory element and segmental duplication plots in this notebook use odds ratios.
- [`HGSVC_nonB_supplementary_figures.ipynb`](main_figures_and_supplementary_notebooks/HGSVC_nonB_supplementary_figures.ipynb) contains additional plots for regulatory elements, centromeres, and segmental duplications.
