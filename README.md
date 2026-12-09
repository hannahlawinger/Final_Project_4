# Final Project 4

**Author:** Hannah Lawinger

## Project Overview

This project analyzes the Limonade EMS dataset and produces a descriptive table (Table 1), a figure (Figure 1), and a final HTML report. The analysis is automated using R scripts and a `Makefile`.

## Dataset

**File:** `Raw_data/Limonade_EMS_all.csv`

This is the final cleaned dataset used for all analyses in the project.

## Code and File Descriptions

| File | Description |
|---|---|
| `Code/1_make_table1.R` | Reads the final dataset and generates Table 1. Saves the table as an `.rds` file in the `Output/` directory. |
| `Code/2_make_figure1.R` | Reads the final dataset and generates Figure 1. Saves the figure as a `.png` file in the `Output/` directory. |
| `Final_Project_2.Rmd` | Loads the dataset and incorporates Table 1 and Figure 1 to generate the final report. |
| `Makefile` | Automates the report-generation workflow by running the necessary commands and using the output files. |

## Generating the Final Report

The `Makefile` utilizes install which restores the package environment used for project creation. Run `make install` to install the required R packages.

To generate the final HTML report, run `make` from the project directory in a terminal.

The `Makefile` executes the report-generation workflow and produces an html report using the required output files.

The `Makefile` contains a rule to perform a docker run command that mounts a local directory called report to the container in order to retrieve the output of the report.


## Project Outputs

The project generates the following files in the `Output/` directory:

- **Table 1:** An `.rds` file containing the descriptive table.
- **Figure 1:** A `.png` image of the figure.

The final report is generated as an HTML file in the report folder.

## Docker

The Docker image can be built by running `docker build -t hannahlawinger/image_finalproject .`.

The Docker image can be run to create a report by running `docker run -it hannahlawinger/image_finalproject bash`.

The public image can be found at https://hub.docker.com/repository/docker/hannahlawinger/image_finalproject/general. 

