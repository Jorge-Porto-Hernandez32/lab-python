#!/bin/bash
#SBATCH -p hpc-bio-bohr
#SBATCH -J Python
#SBATCH -D /home/alumno10/lab-python
#SBATCH --mem=16G

#Le pido 16 gigas, porque si el trabajo pesa más que la memoria asignada, SLURM lo mata y no se realiza

module load anaconda/2025.06

echo "Value=10**7"
time ipython reduc-operation-alumno10.ipynb -- 10000000

echo "Value=10**8"
time ipython reduc-operation-alumno10.ipynb -- 100000000
