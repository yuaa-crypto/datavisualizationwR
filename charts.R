library(ggplot2)

# Load the dataset
df<-read.csv("C:/Users/Ethnotech/Desktop/shopping.csv")

ggplot(df, aes(Age, `Purchase.Amount..USD.`)) +
  geom_point(color = "lightblue", size = 1)

ggplot(df, aes(Gender, `Purchase.Amount..USD.`, fill = Gender)) +
  geom_boxplot() +
  scale_fill_manual(values = c("Female" = "pink", "Male" = "skyblue"))

ggplot(df, aes(Age)) +
  geom_histogram(bins = 20, fill = "lightgreen", color = "white")

ggplot(df, aes(Category)) +
  geom_bar(fill = "skyblue") +
  theme_minimal()


library(dplyr)
df_line <- df %>% group_by(Age) %>% summarize(Avg_Spend = mean(Purchase.Amount..USD.))

ggplot(df_line, aes(Age, Avg_Spend)) +
  geom_line(color = "pink", size = 1)


library(plotly)

# Create a simple plot
p <- ggplot(df, aes(Age, `Purchase.Amount..USD.`)) + geom_point()

# Make it interactive
ggplotly(p)


library(shiny)

ui <- fluidPage(
  titlePanel("Shopping Data Visualization"),
  plotOutput("scatterPlot")
)

server <- function(input, output) {
  output$scatterPlot <- renderPlot({
    ggplot(df, aes(Age, `Purchase.Amount..USD.`)) + geom_point(color = "darkorange")
  })
}

shinyApp(ui, server)
