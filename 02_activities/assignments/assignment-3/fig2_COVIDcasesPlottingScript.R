# Fig 2: COVID-19 cases in Toronto
# data source: https://open.toronto.ca/dataset/covid-19-cases-in-toronto/

# load libraries
library(ggplot2)
library(dplyr)

# load data
cov_df <- read.csv("~/Desktop/Grad_Courses/DSI/visualization/02_activities/assignments/assignment-3/COVID19-cases.csv")
head(cov_df)

# for this plot, I want to plot the number of cases per month by age group
cov_df$Episode.Date <- as.Date(cov_df$Episode.Date)
cov_df$YearMonth <- format(cov_df$Episode.Date, "%Y-%m") # extract year and month

# get number of cases per month by year and by age group
cov_df <- cov_df %>% 
  group_by(YearMonth, Age.Group) %>%
  summarise(n_cases=n())

unique(cov_df$Age.Group) 

plot_covCases <- ggplot(cov_df, 
                        aes(x=YearMonth, 
                            y=n_cases, 
                            group=Age.Group,  # group and colour by age
                            colour=Age.Group)) + 
  geom_point(alpha=0.5) + # plot points
  geom_path() + # connect points
  labs(x = "Month", y = "Number of cases",
       title = "Number of COVID-19 cases in Toronto by month") + # axes and plot labels
  
  scale_color_viridis_d(option = "viridis") + 
  
  # font and plot theme settings
  theme_classic() +
  theme(axis.text.x = element_text(size=10, angle = 45, vjust=0.5),
        axis.text.y = element_text(size=12),
        axis.title = element_text(size=20),
        plot.title = element_text(size=25),
        legend.text = element_text(size=10),
        legend.title = element_text(size=12))

plot_covCases # print the plot to view

# save the plot
png("fig2_COVIDcases.png",
    res=300, width = 15, height = 9, units = "in")
plot_covCases
dev.off()


