# Assignment 3: 
## Figure 2: Trend by month in the number of cases per age group
June 2026

Data source used: [COVID cases in Toronto](https://open.toronto.ca/dataset/covid-19-cases-in-toronto/)

### 1. What software did you use to create your data visualization?
    For this plot, I used the ggplot2 package on R.

### 2. Who is your intended audience? 
    A more formal report. This is slightly more complex than figure 1, and would probably be better suited for professionals (e.g., healthcare professionals or epidemiologists).
    
### 3. What information or message are you trying to convey with your visualization? 
    The trend over time in the number of COVID-19 cases for a given age group in the span of the months/years when the data was collected. The figure is showing that in the middle of the pandemic (late summer 2020-winter 2021), the younger age groups had a higher rate of infection, while towards the end of the pandemic, the overal number of cases declined and the trend shifted to older age groups having higher numbers of cases.

### 4. What aspects of design did you consider when making your visualization? How did you apply them? With what elements of your plots? 
    - Aesthetic: Whether the plot is visually pleasing and do not have unecessary details. This time, it is necessary to use the different colours to visualize the trends for the different age groups.
    - Substantive: the form of visualization (i.e., barplot? scatterplot?, etc.) to use in order to represent the data. The trend line makes more sense than the barplot here to visualize the change over time. And, because the data is split into groups, using points make the figure less crowded compared to using stacked/dodged barplots.
    - Perceptual: whether the form of plot can communicate the message (i.e., the trend for different age groups in number of cases throughout the pandemic)


### 5. How did you ensure that your data visualizations are reproducible? If the tool you used to make your data visualization is not reproducible, how will this impact your data visualization? 
    I used another coding language and documented the exact script I used to make the plot, and used in-line comments. If the tool is not reproducible, then it again will call into question the validity of the data being represented by the plot. It will also be difficult to check whether there has been a mistake or not in the visualization, especially if the plot contains more complex data showing averages/trends rather than just point estimates.
    
### 6. How did you ensure that your data visualization is accessible?  
    Axes and plot title are clearly labeled and the font is clear and sizes are big enough. I used the gradient package from R to make sure that the colours used are different enough shades from each other so that they can be visualized and represent different groups even if the plot has to be printed/shown in grayscale.
    
### 7. Who are the individuals and communities who might be impacted by your visualization?  
    People who are living in Toronto might want to know the general trend of COVID-19 infections among age groups.

### 8. How did you choose which features of your chosen dataset to include or exclude from your visualization? 
    I did not exclude any entry/rows. I incorporated only another variable (column) that was not in figure 1. The column I used to represent the date of cases is the episode date, not the reported date, because an infection might be reported after the case occur and therefore would not be representative of the number of ongoing cases at the given time.\

### 9. What ‘underwater labour’ contributed to your final data visualization product?
    - People who are involved in tracking and maintaining COVID-19 infection records
    - Those who develop and maintain the R packages used to process the data and make the plot 
    - Those who develop the graphic colour palletes that are accessible to public
    