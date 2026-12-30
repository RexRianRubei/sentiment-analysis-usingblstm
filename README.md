# Sentiment Analysis Using BLSTM

Author: Muhammad Fahriansah

## What is the project about?

Can a Bidirectional LSTM classify short social media texts as positive,
neutral or negative? The data has 499 rows (199 neutral, 166 positive,
134 negative). A majority-class guess is right on about 39.9% of all rows.
The goal is to make an existing notebook reproducible.

## Is there a related publication?

No. The analysis comes from a Kaggle notebook by ireddragonicy, used
without code changes:
https://www.kaggle.com/code/ireddragonicy/sentiment-analysis-text-using-blstm

## What is in the repository?

| Path | Content |
|------|---------|
| `notebooks/` | Original notebook |
| `config/`, `workflow/` | Settings and Snakemake workflow |
| `metadata/` | Data source, checksums, data dictionary |
| `containers/` | Dockerfile and Apptainer recipe |
| `pixi.toml`, `pixi.lock` | Software environment |
| `.github/workflows/` | Automatic reproduce check |

## What hardware does it need?

A Linux (linux-64) computer or WSL2. No GPU is needed. The notebook runs
in about one minute on the author's laptop, after installation.

## How do I reproduce the analyses?

You need Pixi, a Kaggle account and a Kaggle login
(`pixi exec kaggle auth login`). The notebook reads a Kaggle path, so link
it once:

    git clone https://github.com/RexRianRubei/sentiment-analysis-usingblstm.git
    cd sentiment-analysis-usingblstm
    sudo mkdir -p /kaggle/input/datasets/mdismielhossenabir/sentiment-analysis
    sudo ln -sfn "$PWD/data/raw/sentiment_analysis.csv" /kaggle/input/datasets/mdismielhossenabir/sentiment-analysis/sentiment_analysis.csv
    pixi run reproduce

## What outputs should I expect?

`results/report.html`, with data exploration, training curves, a
classification report, confusion matrices and word clouds. Scores can
differ slightly between machines.

Limitation: the notebook fits the tokenizer on all data before the
train/test split, so test information leaks into preprocessing.

## How can I contact the authors?

Open an issue on this GitHub repository.

## Data availability

The data are on Kaggle
(https://www.kaggle.com/datasets/mdismielhossenabir/sentiment-analysis),
listed under the MIT license, downloaded on 2026-12-29. Raw data are not
stored in this repository. Checksums are in `metadata/checksums.sha256`.

## License

- Code written for this project: MIT (`LICENSE`).
- Documentation text: CC BY 4.0.
- Data: MIT, as listed by its provider.
- Notebook: belongs to its author, under the license shown on its Kaggle page.

## Use of Generative AI

Claude (Anthropic) was used to help with the setup steps, commands,
workflow files and documentation.

## How to cite

See `CITATION.cff`.
