#!/bin/bash

#Este codigo es del Anexo I, para cuando nos pide cortar los 4 fastq en paralelo con 4 procesos

#SBATCH -p hpc-bio-ampere
#SBATCH -D /home/alumno07/lab3/lab-git
#SBATCH -J lab3-cut
#SBATCH --ntasks=4
#SBATCH --cpus-per-task=1

TIMEFORMAT=$'real %3Rs\tuser %3Us\tsys %3Ss'
echo "Maquina: $(hostname) | Job: $SLURM_JOB_ID | Tareas: $SLURM_NTASKS"
echo "Tamaños originales:"
ls -l Sample*.fastq
echo

time (
    for f in Sample*.fastq
    do
        srun -n 1 -c 1 --exclusive ./file-cut.sh "$f" &
    done
    wait
)
echo
echo "Tamaños tras el corte:"
ls -l Sample*.fastq
