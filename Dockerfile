FROM rocker/r-ubuntu

RUN apt-get update && apt-get install -y \
    pandoc \
    cmake \
    libuv1-dev \
    curl \
    libcurl4-openssl-dev \
    libssl-dev \
    libxml2-dev

RUN mkdir /project
WORKDIR /project

RUN mkdir code output data report

COPY code code
COPY data data
COPY Makefile .
COPY report.Rmd .
COPY heart-disease-project.Rproj .

COPY .Rprofile .
COPY renv.lock .
RUN mkdir renv
COPY renv/activate.R renv
COPY renv/settings.json renv

RUN Rscript -e "renv::restore(prompt=FALSE)"

CMD make report.html && mv report.html report