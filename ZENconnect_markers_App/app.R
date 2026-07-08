# Shiny app to calculate marker distances to define the sample holders in Zeiss' ZENconnect software
# Written by Ivan Calandra

###############################################################################################################


#####################
# 1. Load libraries #
#####################

library(readODS)
library(shiny)
library(tidyverse)
library(writexl)


###############################################################################################################


################
# 2. Define UI #
################

ui <- fluidPage(

  # 2.1. Application title
  titlePanel("Calculate marker distances to define sample holders in Zeiss' ZEN Connect software"),

  sidebarLayout(

    # 2.2. Sidebar
    sidebarPanel(

      # Define settings of file(s)
      h5(HTML("<b>Choose the settings of your file(s)</b>")),
      h5("If you are unsure, the easiest is to open a file with a text editor and check."),
      splitLayout(cellWidths = c("50%", "50%"),
                  uiOutput("FieldSeparator"),
                  uiOutput("DecSeparator")
      ),

      # Show message if both separators are identical
      # uiOutput() is necessary to allow updating from the input
      # (to check if the separators are identical and throw a warning)
      uiOutput("Separators"),

      # Upload file(s)
      fileInput("InputFiles", "Choose CSV file(s) of metadata exported from CZI files",
                multiple = TRUE, accept = c(".csv")),

      # Separator line
      hr(style = "border-top: 1px solid #000000;"),

      # LEIZA logo
      img(src = "Leiza_Logo_Deskriptor_CMYK_rot_LEIZA.png", height = 150),

      # Separator line
      hr(style = "border-top: 1px solid #000000;"),

      # GitHub
      splitLayout(cellWidths = c("50%", "50%"),
                  actionButton("GitHub", "ZENconnect_markers",
                               icon = icon("github", lib = "font-awesome"),
                               onclick = "window.open('https://github.com/ivan-paleo/ZENconnect_markers', '_blank')"),
                  h5(HTML("&#129152; Infos and help"))
                  ),

      # Version number / date - ADJUST WITH NEW VERSION / DATE
      # Credits
      splitLayout(cellWidths = c("50%", "50%"),
                  h5("v0.1.0 (2026-07-08)"),
                  h5("By Ivan Calandra")
      ),

      # Width of the sidebar (default = 2)
      width = 3
    ),

    # 2.3. Main panel
    # tableOutput() and downloadButton()s
    mainPanel(
      fluidRow(
        h2("Overview of marker coordinates and distances"),
        tableOutput("TableMarkers"),
        downloadButton("downloadXLSX", "Download data to XLSX"),
        downloadButton("downloadODS", "Download data to ODS")
      )
    )
  )
)


###############################################################################################################


##########################
# 3. Define server logic #
##########################

server <- function(input, output) {

  # 3.1 Define settings of file(s)
  # Field separator input with radio buttons
  output$FieldSeparator <- renderUI({
    radioButtons("fileSep", "Field separator",
                 choiceNames = c("semi-colon (;)", "comma (,)", "tab (⇥)", "space ( )"),
                 choiceValues = c(";", ",", "\t", " "),
                 selected = ",")
  })

  # Decimal separator input with radio buttons
  output$DecSeparator <- renderUI({
    radioButtons("fileDec", "Decimal separator",
                 choiceNames = c("period (.)", "comma (,)"),
                 choiceValues = c(".", ","),
                 selected = ".")
  })

  # Message if field and decimal separators are identical (comma)
  output$Separators <- renderUI({
    if (input$fileSep == input$fileDec) h5(HTML("<p style='color:red;'>Make sure to select different values for the field and decimal separators</p>"))
  })


  # 3.2 Read and format data
  # Use reactive() to use input file
  metadata <- reactive({

    # Ensure that CSV file(s) has (have) been uploaded before proceeding
    req(input$InputFiles)

    # create output data.frame
    df_out <- data.frame(matrix(nrow = nrow(input$InputFiles), ncol = 12))
    colnames(df_out) <- c("CSVfile", "Instrument",
                          paste0("Marker", rep(1:3, each = 2), c("_X", "_Y"), "_µm"),
                          paste0("Dist", rep(c("1-2", "2-3"), each = 2), c("_X", "_Y"), "_mm"))

    # Read uploaded CSV file(s) one by one
    for (i in seq_len(nrow(input$InputFiles))) {

      # Some values contain comma, which creates more columns than it should
      # read max number of fields
      ncol <- max(count.fields(input$InputFiles$datapath[[i]], sep = input$fileSep))

      # read files and fill empty cells with NA
      temp <- read.table(input$InputFiles$datapath[[i]], header = TRUE, sep = input$fileSep, dec = input$fileDec,
                         col.names = paste0("V", 1:ncol), fill = TRUE,
                         comment.char = "", fileEncoding = "ISO8859-1")

      # Get filename based on input
      df_out[i, "CSVfile"] <- input$InputFiles$name[[i]]

      # Get microscope type
      MicType <- temp[temp$V1 == "Appliance|Data|ShuttleAndFindData|Calibration|MicroscopeType", "V2"]

      # Based on microscope type, get the instrument name from the appropriate field
      df_out[i, "Instrument"] <- ifelse(MicType == "LM",
                                        temp[temp$V1 == "Information|Instrument|Microscope|Name", "V2"],
                                        temp[temp$V1 == "Information|Instrument|Microscope|System", "V2"])

      # Get marker coordinates
      df_out[i, 3:8] <- c(
        temp[temp$V1 == "Appliance|Data|ShuttleAndFindData|Calibration|Marker|StageXPosition #1", "V2"],
        temp[temp$V1 == "Appliance|Data|ShuttleAndFindData|Calibration|Marker|StageYPosition #1", "V2"],
        temp[temp$V1 == "Appliance|Data|ShuttleAndFindData|Calibration|Marker|StageXPosition #2", "V2"],
        temp[temp$V1 == "Appliance|Data|ShuttleAndFindData|Calibration|Marker|StageYPosition #2", "V2"],
        temp[temp$V1 == "Appliance|Data|ShuttleAndFindData|Calibration|Marker|StageXPosition #3", "V2"],
        temp[temp$V1 == "Appliance|Data|ShuttleAndFindData|Calibration|Marker|StageYPosition #3", "V2"]
      )
    }

    # Convert types
    df_out <- type_convert(df_out)

    # Calculate differences, based on instrument
    ## EVO
    ## diff1-2_X = X1 - X2
    ## diff1-2_Y = Y2 - Y1
    df_out[df_out$Instrument == "EVO 25", ] <- filter(df_out, Instrument == "EVO 25") %>%
                                               mutate(`Dist1-2_X_mm` = (Marker1_X_µm - Marker2_X_µm) / 1000,
                                                      `Dist1-2_Y_mm` = (Marker2_Y_µm - Marker1_Y_µm) / 1000,
                                                      `Dist2-3_X_mm` = (Marker2_X_µm - Marker3_X_µm) / 1000,
                                                      `Dist2-3_Y_mm` = (Marker3_Y_µm - Marker2_Y_µm) / 1000)

    ## LSM
    ## diff1-2_X = X2 - X1
    ## diff1-2_Y = Y2 - Y1
    df_out[df_out$Instrument == "Axio Imager.Z2 Vario", ] <- filter(df_out, Instrument == "Axio Imager.Z2 Vario") %>%
                                                         mutate(`Dist1-2_X_mm` = (Marker2_X_µm - Marker1_X_µm) / 1000,
                                                                `Dist1-2_Y_mm` = (Marker2_Y_µm - Marker1_Y_µm) / 1000,
                                                                `Dist2-3_X_mm` = (Marker3_X_µm - Marker2_X_µm) / 1000,
                                                                `Dist2-3_Y_mm` = (Marker3_Y_µm - Marker2_Y_µm) / 1000)

    ## Smartzoom
    ## diff1-2_X = X1 - X2
    ## diff1-2_Y = Y1 - Y2
    df_out[df_out$Instrument == "Smartzoom 5", ] <- filter(df_out, Instrument == "Smartzoom 5") %>%
                                                    mutate(`Dist1-2_X_mm` = (Marker1_X_µm - Marker2_X_µm) / 1000,
                                                           `Dist1-2_Y_mm` = (Marker1_Y_µm - Marker2_Y_µm) / 1000,
                                                           `Dist2-3_X_mm` = (Marker2_X_µm - Marker3_X_µm) / 1000,
                                                           `Dist2-3_Y_mm` = (Marker2_Y_µm - Marker3_Y_µm) / 1000)

    # return output
    return(df_out)
  })


  # 3.3 Render table, with 3 digits for numbers
  output$TableMarkers <- renderTable({
    metadata()
  }, digits = 3)


  # 3.4 Define what happens when clicking on the download buttons
  # 3.4.1. Metadata table to ODS
  output$downloadODS <- downloadHandler(

    # Create file name for file to be downloaded
    filename = function() {
      paste0("Markers-diff_", Sys.Date(), ".ods")
    },

    # Define content
    content = function(file){
      readODS::write_ods(metadata(), file)
    }
  )

  # 3.4.2. Metadata table to XLSX
  output$downloadXLSX <- downloadHandler(
    filename = function() {
      paste0("Markers-diff_", Sys.Date(), ".xlsx")
    },
    content = function(file){
      writexl::write_xlsx(metadata(), file)
    }
  )

}


###############################################################################################################


##########################
# 4. Run the application #
##########################

# Run the application
shinyApp(ui = ui, server = server)


# END OF CODE #
