library(dplyr)
library(stringr)

# importing sdrf file with links to fastq files
sdrf <- read.delim("Downloads/E-MTAB-7657.sdrf.txt")
View(sdrf)
df <- data.frame(sdrf)
View(df)

# add column Id to 6h rows to allow consistent manipulation
df <- df %>%
  mutate(Source.Name = if_else(
    str_sub(Source.Name, 4, 4) == "6",
    paste0(Source.Name, " lane 1"),
    Source.Name
  )
  )

# remove lanes 2-4 from 14 and 26hrs
lane_1 <- df %>%
  filter(grepl("1$", as.character(.[[1]])))
View(lane_1)

# produce txt of URLs to download
writeLines(df$Comment.FASTQ_URI., "fastq_links.txt")

# files downloaded in bash

# renaming fastq files to timepoint
file.rename(
  from = paste0(lane_1$Comment.ENA_RUN.,".fastq.gz"),
  to = paste0(lane_1$Source.Name, ".fastq.gz")
)
