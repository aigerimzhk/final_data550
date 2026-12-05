# Code Description


`code/clean_data.R`
- loads and cleans the Cleveland Heart Disease dataset
- saves the cleaned dataset as a  `.rds` object in the `data/` folder

`code/table1.R`
- generates table 1 with participant characteristics
- saved as a `.rds` object in the `output/` folder

`code/figure1.R`
- generates a figure showing age and ST depression by heart disease status
- saved as a `.rds` object in the `output/` folder


`code/render_report.R`
- renders the R Markdown file to create a report


`Heart-Disease_Report.Rmd`
- contains the report introduction, table and figure

# To create a report


- run `make Heart-Disease-Report.html`

This generates the final HTML report, which compares patient characteristics 
by heart disease status and examines the relationship between age and ST depression

# To synchronize package repository


Before generating the report, run `make install` in the terminal from the project directory.

This will restore the package versions listed in the renv.lock file.

# To reproduce the report using Docker

For automated report generation navigate to project directory and run:

For Windows users:

`make docker-report-windows`

For Mac and Linux users:

`make docker-report`

The Docker image will be automatically downloaded from DockerHub.
The report will be generated and saved as **Heart-Disease-Report.html** in the
**report** directory.


The Docker image is publicly available at:

https://hub.docker.com/r/aigerimzhk/heart-disease

# To build the Docker image locally

Run `docker build -t heart-disease .`

This command builds the image using the Dockerfile provided in this repository.

You can skip this step if you only want to generate the original automated report.
