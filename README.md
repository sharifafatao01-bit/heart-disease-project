# Heart Disease Project

This repo uses the UCI Heart Disease data (Cleveland site): https://archive.ics.uci.edu/dataset/45/heart+disease

## Contents
- `data/`: the data (`processed.cleveland.data`) and its data dictionary (`heart-disease.names`)
- `code/`: R scripts
- `output/`: generated table and figure files
- `report/`: empty folder where the Docker container saves the report
- `report.Rmd`: the final report
- `Makefile`: builds the report
- `Dockerfile`: builds the Docker image

## How to generate the final report
Run this in the terminal from the repo folder:

    make report.html

## What the report contains
A short summary of the Cleveland data: a table of mean age, cholesterol, resting blood pressure, and maximum heart rate by heart disease status, and a boxplot of maximum heart rate by disease status.

## Where the code is
- Table: `code/01_make_table.R`
- Figure: `code/02_make_figure.R`
- Report rendering: `code/03_render_report.R`

## Synchronizing the package repository

This project uses `renv` to manage R package versions. To install the
exact packages used to create the report, run this from the repo folder:

    make install

This runs `renv::restore()` using the `renv.lock` file. After that, generate the report with:

    make report.html

## Docker

The Docker image is on DockerHub: https://hub.docker.com/r/sharifaf/heart-disease-project

### Building the image
From the repo folder, run:

    docker build -t sharifaf/heart-disease-project .

You can also skip building and download the image instead:

    docker pull sharifaf/heart-disease-project

### Running the automated version (creating the report)
The empty `report/` folder in this repo is mounted into the container, and the compiled report is saved there. Docker Desktop must be running.

Mac / Linux:

    make docker-report

Windows (git bash):

    make docker-report-windows

When it finishes, open `report/report.html`.