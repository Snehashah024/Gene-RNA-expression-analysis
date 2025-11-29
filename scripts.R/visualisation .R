##setwd("~/MSc project 2025/scripts.R")

# visualization of gene expression (GSE183947)
# loading the libraries 
library(tidyverse)
library(ggplot2)

# ggplot working 
# ggplot(data,aes(x= ,y= ))+
# geom_col(type of plot you want) ()

data.final %>%
  filter(Gene == "BRCA1")%>%
  ggplot(.,aes (x = samples,y = FPKM,fill = tissue ))+
  geom_col()

# density plot graph
data.final%>%
  filter(Gene == "BRCA1")%>%
  ggplot(., aes(x= FPKM, fill= tissue ))+
  geom_density(alpha=0.5)
  

# scatter plot (to see the gene expression of 2 genes| to see the correlation  )
data.final%>%
  filter (Gene== 'BRCA1'| Gene== 'BRCA2')%>%
  spread(key = Gene , value = FPKM)%>%
  ggplot(., aes(x= BRCA1, y = BRCA2 , color = tissue   ))+
  geom_point()+
  geom_smooth(method= 'lm', se= FALSE)
# this scatter plot shows the correlation between genes , we have to  do correlation test to see whether correlation is significant or not 

# heat map 
 geneofinterest<- data.final$Gene
 pdf('heatmap.pdf',width=10,height=8)
 data.final%>%
   filter(Gene %in% geneofinterest)%>%
   ggplot(., aes(x= samples,y = Gene ,fill = FPKM ))+
   geom_tile()+
   scale_fill_gradient(low='white',high='red')
 dev.off()


 