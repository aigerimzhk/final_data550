FROM rocker/tidyverse:4.5.1 AS base

RUN apt-get update && apt-get install -y \
    cmake \
    libnode-dev \
    libuv1-dev
    
RUN mkdir /home/rstudio/project
WORKDIR /home/rstudio/project

RUN mkdir -p renv

COPY renv.lock renv.lock
COPY .Rprofile .Rprofile
COPY renv/activate.R renv/activate.R
COPY renv/settings.json renv/settings.json

RUN mkdir renv/.cache
ENV RENV_PATHS_CACHE=renv/.cache

RUN Rscript -e "renv::restore(prompt = FALSE)"

FROM rocker/tidyverse:4.5.1

RUN apt-get update && apt-get install -y \
    cmake \
    libnode-dev \
    libuv1-dev

RUN mkdir /home/rstudio/project
WORKDIR /home/rstudio/project

COPY --from=base /home/rstudio/project .

ENV RENV_PATHS_CACHE=renv/.cache

COPY Makefile Makefile
COPY Heart-Disease-Report.Rmd Heart-Disease-Report.Rmd
COPY render_report.R render_report.R

RUN mkdir -p code output data report

COPY data/processed.cleveland.data data/


COPY code/ code/
CMD make && cp Heart-Disease-Report.html report/