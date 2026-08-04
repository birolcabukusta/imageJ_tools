#'
#' CLEAN UP JACOP OUTPUT
#' GET RID OF ORIGINAL MANDERS COEFFICIENT
#' KEEP ONLY THE THRESHOLDED M1 AND M2
#'

library(readtext)
library(stringr)
library(reshape2)
library(dplyr)


text <- readtext('~/Desktop/jacob_output.txt')
# or replace with the file name you saved.

text2 <- text$text
text2 <- str_replace_all(text2, '\\*{45,55}', '\n')
text2 <- str_replace_all(text2, 'Manders\' Coefficients \\(original\\)\\:\nM1=[0-9].[0-9]{1,3} \\(fraction of A overlapping B\\)\nM2=[0-9].[0-9]{1,3} \\(fraction of B overlapping A\\)\n', '\n')
text2 <- str_replace_all(text2, 'Pearson\'s Coefficient:', '\n')
text2 <- str_replace_all(text2, '.\\(fraction of . overlapping .\\)', '\n')
text2 <- str_replace_all(text2, 'Manders\' Coefficients \\(using threshold value of ... for imgA','\n');
text2 <- str_replace_all(text2, 'Manders\' Coefficients \\(using threshold value of .. for imgA','\n');
text2 <- str_replace_all(text2, 'Manders\' Coefficients \\(using threshold value of . for imgA','\n');
text2 <- str_replace_all(text2, '.and . for imgB\\):', '\n')
text2 <- str_replace_all(text2, '.and .. for imgB\\):', '\n')
text2 <- str_replace_all(text2, '.and ... for imgB\\):', '\n')
#text2 <- str_replace_all(text2, ' ', '_')
for(i in 1:10000) text2 <- str_replace_all(text2, '\n\n', '\n')
text2 <- str_replace_all(text2, '=', '\n')
text2 <- str_replace(text2, '\n', '')
writeLines(text2, '~/Desktop/jacop_cleanedup.txt')

# DONE


#' Array the data and  
#' PLOT THE RESULTS

library(ggplot2)
library(ggsignif)

n_dims = 6
# this is because c('ImageA','ImageB','M1_string','M1_value','M2_string','M2_value')

filename <- 'jacop_cleanedup.txt'
rowLength <- length(readLines(filename))/n_dims


data <- t(array(readLines('jacop_cleanedup.txt'), dim = c(n_dims, rowLength)))
data <- as.data.frame(data)
View(data) #check

#export if needed
data %>% select(c(1,2,4,6)) ->data_export
colnames(data_export) = c('ImageA','ImageB','M1','M2')
data_export %>% 
   write.csv('~/Desktop/LD_C1_Scarlet-AKAP11_C12.csv')
   
# plot
#data = data %>%
#   melt(id.vars = c(1:2), measure.vars = c(4,6)) %>% 
#   mutate(value = as.numeric(value)) 
#
#ggplot(data, aes(variable, value)) +  
#   geom_boxplot(outlier.alpha = 0) +
#   geom_jitter(width = 0.2) 
#ggplot(data, aes(sample, M2)) +  
#  geom_boxplot() +
#  geom_jitter(width = 0.2) 
