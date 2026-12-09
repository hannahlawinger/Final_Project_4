FROM rocker/tidyverse:4.5.1 as base

RUN apt-get update && apt-get install -y pandoc cmake libnode-dev libuv1-dev


RUN mkdir /project
WORKDIR /project

RUN mkdir Code
RUN mkdir Output
RUN mkdir Raw_data

COPY Raw_data Raw_data
COPY Code Code
COPY Makefile .
COPY Output Output
COPY Final_Project_2.Rmd . 
COPY .Rprofile .
COPY renv.lock . 
RUN mkdir renv
COPY renv/activate.R renv
COPY renv/settings.json renv

RUN Rscript -e "renv::restore(prompt=FALSE)"
RUN mkdir report

CMD make 