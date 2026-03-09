#!/bin/bash

cd /mnt/N10TB/af/collabfold

export PATH="/mnt/N10TB/af/collabfold/localcolabfold/colabfold-conda/bin:$PATH"

echo "Welcome to the automated script for Alphafold 2 structural simulation requests. This script will automatically create a .fasta file as an input"

echo

# Ask for the name of the file
echo "Please write the name of the sequence file (without extension):"
read filename

# Ask for the amino acid sequence
echo "Please write the amino acid sequence:"
read sequence

# Define paths
input_dir="/mnt/N10TB/af/collabfold/inputs"
output_base_dir="/mnt/N10TB/af/collabfold/outputs"

# Create the FASTA file with the user input
input_file="${input_dir}/${filename}.fasta"
output_dir="${output_base_dir}/${filename}"

mkdir -p "${input_dir}" # Ensure the inputs directory exists
mkdir -p "${output_dir}" # Create the output directory for this run

echo ">${filename}" > "${input_file}"
echo "${sequence}" >> "${input_file}"

echo "FASTA file created in inputs directory with the name ${filename}.fasta"

# Run colabfold_batch command
colabfold_batch --amber "${input_file}" "${output_dir}"

# Inform the user of the output location
if [ $? -eq 0 ]; then
    echo "Alphafold2 prediction completed successfully."
    echo
    echo "The best prediction is generated as a pdb file inside the ouput folder, as the relaxed structure with the lowest rank."
    echo
    echo "Results have been saved to ${output_dir}."
else
    echo "An error occurred during ColabFold prediction. Please check the input and try again."
fi

