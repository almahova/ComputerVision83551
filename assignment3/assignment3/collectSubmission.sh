#!/bin/bash
set -euo pipefail

CODE=(
	# Transformer implementation files
	"icv83551/transformer_layers.py"
	"icv83551/classifiers/transformer.py"
	"icv83551/captioning_solver_transformer.py"

	# Self-Supervised Learning implementation files
	"icv83551/simclr/contrastive_loss.py"
	"icv83551/simclr/data_utils.py"
	"icv83551/simclr/utils.py"
	"icv83551/simclr/model.py"

	# DDPM implementation files
	"icv83551/unet.py"
	"icv83551/gaussian_diffusion.py"
	"icv83551/ddpm_trainer.py"
	"icv83551/emoji_dataset.py"
	"icv83551/clip_dino.py"
)

NOTEBOOKS=(
	"Transformer_Captioning.ipynb"
	"Self_Supervised_Learning.ipynb"
	"DDPM.ipynb"
	"CLIP_DINO.ipynb"
)

PDFS=(
  	"Transformer_Captioning.ipynb"
	"Self_Supervised_Learning.ipynb"
	"DDPM.ipynb"
	"CLIP_DINO.ipynb"
)

FILES=( "${CODE[@]}" "${NOTEBOOKS[@]}" )
ZIP_FILENAME="a3_code_submission.zip"
PDF_FILENAME="a3_inline_submission.pdf"

for FILE in "${FILES[@]}"
do
	if [ ! -f ${FILE} ]; then
		echo -e "Required file ${FILE} not found, Exiting."
		exit 0
	fi
done

echo -e "### Zipping file ###"
rm -f ${ZIP_FILENAME}
zip -q "${ZIP_FILENAME}" -r ${NOTEBOOKS[@]} $(find . -name "*.py") -x "makepdf.py"

echo -e "### Creating PDFs ###"
python makepdf.py --notebooks "${PDFS[@]}" --pdf_filename "${PDF_FILENAME}"

echo -e "### Done! Please submit ${ZIP_FILENAME} and ${PDF_FILENAME} to Gradescope. ###"