#!/bin/bash

set -e  # Exit immediately on error

cd /mnt/N10TB/af/collabfold

export PATH="/mnt/N10TB/af/collabfold/localcolabfold/colabfold-conda/bin:$PATH"

echo "Welcome to the automated script for Alphafold 2 structural simulation requests with a predefined template. This script will automatically create a .fasta file as an input, make sure to provide a .pdb file for the template when asked. Templates should be placed inside the folder /mnt/N10TB/af/collabfold/templates"

echo

echo "Keep in mind that the title of the pdb file has to highlight the chain of the protein that is being used as a template e.g. 5qas_A.pdb instead of only 5qas.pdb. The input fasta file has to have the same name and the same chain highlight as the template, e.g: >5qas_A , with the amino acid sequence below. "

echo 

echo "Please write the name of the sequence file (without extension), make sure to add the underline and the chain letter:"
read filename

echo "Please write the amino acid sequence:"
read sequence

echo "Please provide the path for the template, templates should be .pdb or .cif files placed inside the folder /mnt/N10TB/af/collabfold/templates/<YOUR TEMPLATE NAME> "
read template

input_dir="/mnt/N10TB/af/collabfold/inputs"
output_base_dir="/mnt/N10TB/af/collabfold/outputs"
template_path="${template}"

#FASTA file with the user input
input_file="${input_dir}/${filename}.fasta"
output_dir="${output_base_dir}/${filename}"
log_file="${output_dir}/run.log"

mkdir -p "${input_dir}" 
mkdir -p "${output_dir}" 

echo ">${filename}" > "${input_file}"
echo "${sequence}" >> "${input_file}"

echo "FASTA file created in inputs directory with the name ${filename}.fasta"

colabfold_batch \
    --templates \
    --custom-template-path "${template_path}/" \
    --amber \
    "${input_file}" \
    "${output_dir}" > "${log_file}" 2>&1

if [ $? -eq 0 ]; then
    echo "Alphafold2 prediction using a predefined template completed successfully."
    echo
    echo "The best prediction is generated as a pdb file inside the ouput folder, as the relaxed structure with the best (lowest) confidence ranking."
    echo
    echo "Results have been saved to ${output_dir}."
else
    echo "An error occurred during ColabFold prediction. Please check the input and try again, keep in mind that the files need to be properly named."
    echo "To find out more about the error, check the log file at:"
    echo "${log_file}"
fi

