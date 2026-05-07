#!/bin/bash
#SBATCH --job-name=rk4_convergence
#SBATCH --output=rk4_output.log
#SBATCH --time=01:00:00
#SBATCH --mem=8G

# Load the MATLAB module (adjust this command based on specific Athena documentation)
module load matlab

# Execute the MATLAB script silently in batch mode
matlab -nodisplay -nosplash -nodesktop -r "run('convergence_test.m'); exit;"