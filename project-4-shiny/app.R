library(shiny)
library(tidyverse)

ui <- fluidPage(
  titlePanel("Social Data Explorer"),
  sidebarLayout(
    sidebarPanel(
      selectInput("variable", "Choose Variable:",
                  choices = c("Age" = "age", "Education" = "education", "Income" = "income")),
      selectInput("country", "Select Country:",
                  choices = c("Germany", "France", "UK"), selected = "Germany")
    ),
    mainPanel(
      plotOutput("distPlot"),
      tableOutput("summaryTable")
    )
  )
)

server <- function(input, output) {
  # Placeholder reactive dataset: replace with actual data frame loaded from data/
  data <- reactive({
    tibble(
      age = sample(18:80, 200, replace = TRUE),
      education = sample(0:20, 200, replace = TRUE),
      income = rnorm(200, mean = 30000, sd = 8000),
      country = sample(c("Germany", "France", "UK"), 200, replace = TRUE)
    )
  })

  output$distPlot <- renderPlot({
    df <- data() %>% filter(country == input$country)
    var <- sym(input$variable)
    ggplot(df, aes(x = !!var)) +
      geom_histogram(bins = 30, fill = '#2b8cbe', color = 'white') +
      theme_minimal() +
      labs(title = paste('Distribution of', input$variable), x = input$variable, y = 'Count')
  })

  output$summaryTable <- renderTable({
    df <- data() %>% filter(country == input$country)
    df %>% summarize(
      N = n(),
      Mean = mean(.data[[input$variable]], na.rm = TRUE),
      SD = sd(.data[[input$variable]], na.rm = TRUE)
    )
  })
}

shinyApp(ui = ui, server = server)
