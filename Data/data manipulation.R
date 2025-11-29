
#setwd("~/MSc project 2025/Data")
library(Biostrings)
install.packages('BiocManager')
library(BiocManager)
BiocManager::install('Biostrings')
library(Biostrings)
.libPaths()
install.packages("Matrix", dependencies = TRUE)
BiocManager::install("Biostrings")
library(Biostrings)

dnastring <-DNAString('AGTCTGCAGT')
rev_com <-reverseComplement(dnastring)
print(rev_com)


# unzip the data 
install.packages("R.utils")
library(R.utils)

gunzip("C:/Users/Rahul kumar shah/OneDrive/Documents/MSc project 2025/Data/GSE183947_fpkm.csv.gz", remove = TRUE)

## reading the data 

data <-read.csv(file= "../Data/GSE183947_fpkm.csv")

# loading the libraries 
library(dplyr)
library(tidyverse)
library(GEOquery)

# check dimension of data frame 
dim(data)

# get the metadata by using GEO query package 
gse<-getGEO(GEO= 'GSE183947',GSEMatrix = TRUE)
gse

metadata<-pData(phenoData(gse[[1]]))
metadata
head(metadata)

# subset the metadata (extracting the columns which we are required)
metadatasubset <-select(metadata,c(1,10,11,17))

# now using pipe operator from dplyr 
metadata.modified<-metadata %>%
  select(1,10,11,17)%>%
  # to view the starting rows head()
  
  # renaming the columns 
  rename(tissue=characteristics_ch1,Metastasis=characteristics_ch1.1)%>%
  
  # mutate the columns 
  mutate(tissue= gsub("tissue:", " ",tissue))%>%
  mutate(Metastasis= gsub("metastasis:"," ",Metastasis ))
  
  
# re frame our GEO data in order join with metadata 

head(data)
data.long<-data%>%
  rename(Gene=X)%>%
  gather(.,key = 'samples', value='FPKM', -Gene)

# joining the data with metadata 

data.final<-data.long%>%
  left_join(metadata.modified, by= c("samples"="description"))


# now exploring the gene expression in data 
data.final%>%
  filter(Gene == 'ZFX')%>%
  head()
# finding the mean fpkm or expression value of each tissue (breast or normal)for each gene 

data.final%>%
  filter(Gene == "BRCA1")%>%
  group_by(Gene,tissue)%>%
  summarize(mean_FPKM = mean(FPKM),
            median_FPKM = median(FPKM))


              
