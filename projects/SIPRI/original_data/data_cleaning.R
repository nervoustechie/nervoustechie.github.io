rm(list=ls())
library(readxl)
library(openxlsx)
library(dplyr)
library(tidyr)

current <- read_excel("SIPRI-Milex-data-1949-2024_2.xlsx", sheet = "Current US$")
perc <- read_excel("SIPRI-Milex-data-1949-2024_2.xlsx", sheet = "Share of GDP")
pc <- read_excel("SIPRI-Milex-data-1949-2024_2.xlsx", sheet = "Per capita")
govt <- read_excel("SIPRI-Milex-data-1949-2024_2.xlsx", sheet = "Share of Govt. spending")
constant <- read_excel("SIPRI-Milex-data-1949-2024_2.xlsx", sheet = "Constant (2023) US$")
regional <- read_excel("SIPRI-Milex-data-1949-2024_2.xlsx", sheet = "Regional totals")




# 'Current' dataset cleaning
View(current)
colnames(current) <- as.character(current[5, ])
current$Notes <- NULL
current <- current[-c(1:6), ]

current[current == "..."] <- NA
current[current == "xxx"] <- NA
# current <- drop_na(current)
View(current)

current_long <- current %>% pivot_longer(cols = -Country, names_to = "Year", values_to = "Expenditure")
current_long <- current_long %>%
  mutate(Year = as.integer(Year))
write.csv(current_long, "current_long.csv")
write.csv(current, "current_wide.csv")




# 'Perc' dataset cleaning
View(perc)
colnames(perc) <- as.character(perc[5, ])
perc$Notes <- NULL
# current <- drop_na(current)
perc <- perc[-c(1:5), ]
perc[perc == "..."] <- NA
View(perc)

perc_long <- perc %>% pivot_longer(cols = -Country, names_to = "Year", values_to = "%")
perc_long <- perc_long %>%
  mutate(Year = as.integer(Year))
write.csv(perc_long, "perc_long.csv")
write.csv(perc, "perc_wide.csv")




# 'pc' cleaning
View(pc)
colnames(pc) <- as.character(pc[6, ])
pc$Notes <- NULL
pc <- pc[-c(1:6), ]
pc <- drop_na(pc)
pc[pc == "..."] <- NA
pc_long <- pc %>% pivot_longer(cols = -Country, names_to = "Year", values_to = "%")
write.csv(pc_long, fileEncoding = "UTF-8", file = "pc_long.csv")
write.csv(pc, fileEncoding = "UTF-8", file = "pc_wide.csv")


# 'govt' cleaning
View(govt)
colnames(govt) <- as.character(govt[7, ])
govt$Notes <- NULL
govt$`Reporting year` <- NULL
govt <- govt[-c(1:7), ]
govt <- drop_na(govt)
govt[govt == "..."] <- NA

govt_long <- govt %>% pivot_longer(cols = -Country, names_to = "Year", values_to = "%")
write.csv(govt_long, file = "govt_long.csv", fileEncoding = "UTF-8")
write.csv(govt, file = "govt.csv", fileEncoding = "UTF-8")

# 'constant'
View(constant)
colnames(constant) <- as.character(constant[5, ])
constant$`NA` <- NULL
constant$Notes <- NULL
constant <- constant[-c(1:6), ]
constant <- drop_na(constant)
constant[constant == "..."] <- NA
constant[constant == "xxx"] <- NA
constant_long <- constant %>% pivot_longer(cols = -Country, names_to = "Year", values_to = "Expenditure")
write.csv(constant_long, file = "constant_long.csv", fileEncoding = "UTF-8")
write.csv(constant, file = "constant_wide.csv", fileEncoding = "UTF-8")

# 'regional'
View(regional)
regional_notes <- data.frame(note = regional[(1:11), 1])
colnames(regional) <- as.character(regional[13, ])
regional <- regional[-c(1:13), ]
regional$`NA` <- NULL
regional$`Omitted countries` <- NULL
regional$`1991` <- as.numeric(regional$`1991`)
regional$`2024 (current prices)` <- as.numeric(regional$`2024 (current prices)`)

View(regional)
write.csv(regional, file = "regional_wide.csv", fileEncoding = "UTF-8")
regional_long <- regional %>% pivot_longer(cols = -Region, names_to = "Year", values_to = "Expenditure")
regional_long <- regional_long %>%
  mutate(Year = as.integer(Year))
write.csv(regional_long, file = "regional_long.csv", fileEncoding = "UTF-8")



# Wide → Long
library(tidyr)
df_long <- pivot_longer(df, cols = -Country, names_to = "Year", values_to = "Expenditure")

# Saving the data (wide) into .csv files for processing
write.csv(govt, file = "govt_wide", fileEncoding = "UTF-8")

write.csv(constant, file = "constant_wide", fileEncoding = "UTF-8")
write.csv(perc, file = "perc_wide", fileEncoding = "UTF-8")
write.csv(pc, file = "pc_wide", fileEncoding = "UTF-8")
write.csv(current, file = "current_wide", fileEncoding = "UTF-8")