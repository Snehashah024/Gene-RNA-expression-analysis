# manipulate gene expression data 
# setwd("~/MSc project 2025/scripts.R")

# install libraries 
library(dplyr)
library(tidyverse)
library(GEOquery)

library(BiocManager)
BiocManager::install('GEOquery')
library (GEOquery)

install.packages("Matrix", dependencies = TRUE)
library(GEOquery)

library(dplyr)
library(tidyverse)
library(GEOquery)

# start reading data 
dat <-read.csv(file= "../data/GSE183947_fpkm.csv")