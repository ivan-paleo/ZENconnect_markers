
<!-- TOC ignore:true -->

# ZENconnect_markers

<!-- TOC ignore:true -->

## Table of content

<!-- TOC -->

- [ZENconnect_markers](#zenconnect_markers)
    - [Table of content](#table-of-content)
- [Purpose](#purpose)
- [How to use the App](#how-to-use-the-app)
    - [On the LEIZA server TO ADJUST](#on-the-leiza-server-to-adjust)
    - [Locally with RStudio](#locally-with-rstudio)
        - [Pre-requisites](#pre-requisites)
        - [Download the repository](#download-the-repository)
        - [Start the App](#start-the-app)
    - [Saving](#saving)
- [Operating instructions](#operating-instructions)
    - [Side bar](#side-bar)
    - [Evolution of T and H over time for the selected period](#evolution-of-t-and-h-over-time-for-the-selected-period)
    - [Descriptive statistics of T and H data for the selected period](#descriptive-statistics-of-t-and-h-data-for-the-selected-period)
- [Calculation](#calculation)
- [How to adapt the App](#how-to-adapt-the-app)
- [How to contribute](#how-to-contribute)
- [License](#license)

<!-- /TOC -->


---


*The releases are available and citable on Zenodo* **(TO ADJUST)**  
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.XXX.svg)](https://doi.org/10.5281/zenodo.XXX)


---


# Purpose

This repository contains a [**Shiny App**](ZENconnect_markers_App/app.R) to calculate marker distances from CZI microscope images.  

Zeiss' Shuttle-and-Find ("S&F") module for the ZEN imaging software is a correlative interface designed to integrate images from different microscopes and/or at different stages. By calibrating so-called "sample holders", *i.e.* by saving the current stage coordinates (XY in 2D) of 3 reference markers into the image metadata, it is possible to relocate the image. The markers are usually located on the sample holder; but it is also possible to define them directly on the sample/object (but the software still refers to "sample holders"). For more info, see [Calandra et al. 2019](https://doi.org/10.1007/s12520-019-00801-y).

In order to overlay S&F calibrated images in the [ZENconnect module](https://www.zeiss.com/microscopy/en/products/software/zeiss-zen/zen-connect-toolkit.html), it is necessary to create a sample holder with the distances in X and Y between pairs of markers. When defining a sample holder per sample, it is necessary to calculate many differences, and this is very error-prone (typing errors, issues with units, etc.). This Shiny App will make it easier.

The process works in 2 steps:  
1. Extract metadata from CZI files into CSV files:  
This part is done in [ImageJ2/Fiji](https://imagej.net/software/fiji/). For more info on ImageJ/Fiji, see [https://github.com/ivan-paleo/publish-micro-image/blob/main/How-tos/ImageJ2-Fiji.md](https://github.com/ivan-paleo/publish-micro-image/blob/main/How-tos/ImageJ2-Fiji.md).  
Macros for extracting metadata from a single file or from multiple files in batch are available in the folder [`Fiji_macros`](/Fiji_macros/) of this repository.  
To run them, in Fiji, go to `Plugins > Macros > Run...` and select the macro file you want to run. 
Select an image file (in CZI format) or a folder with CZI images.  
Using the [Bio-Formats Importer](https://imagej.net/formats/bio-formats), a CSV file of the original metadata for each CZI image with the same name as the CZI image (except for the extension) is exported in the same folder. Note that it will overwrite any existing CSV file with the same name (without warning).

2. Extract marker coordinates from CSV files and calculate marker distances:  
This part is done with the Shiny App. Instructions are given in the section [How to use the App](#how-to-use-the-app).

The first part of the process (Fiji macros) works with any CZI file. The second part, however, is designed only for the following Zeiss microscopes available at the [TraCEr lab](https://www.leiza.de/forschung/infrastrukturen/labore/tracer) / [IMPALA](https://www.leiza.de/forschung/infrastrukturen/labore/impala):  
- [EVO 25](https://www.zeiss.com/microscopy/en/products/sem-fib-sem/sem/evo.html) scanning electron microscope  
- [Smartzoom 5](https://www.zeiss.com/metrology/en/systems/industrial-microscopy/light-and-digital-microscopes/smartzoom-5.html) digital microscope  
- [AxioImager.Z2 Vario](https://www.zeiss.com/microscopy/en/products/light-microscopes/widefield-microscopes/axio-imager-2-for-materials.html) widefield microscope

The reason is that the stage have different coordinate systems (see section [Calculation](#calculation)).  

If you would like to adapt the App to your needs, check the sections [How to adapt the App](#how-to-adapt-the-app), [How to contribute](#how-to-contribute) and [License](#license).


---


# How to use the App

## On the LEIZA server (TO ADJUST)
**The easiest is to run the App on the LEIZA server:** [https://tools.leiza.de/xxx](https://tools.leiza.de/xxx)

## Locally with RStudio
Alternatively, the App can also be run locally using RStudio.  
This option is especially useful if you intend to edit the App (see sections [How to adapt the App](#how-to-adapt-the-app) and [How to contribute](#how-to-contribute)).

### Pre-requisites
The Shiny App is written in [Shiny](https://shiny.posit.co/) using [RStudio](https://posit.co/products/open-source/rstudio/), so you first need to download and install [R](https://www.r-project.org/) and [RStudio](https://posit.co/download/rstudio-desktop/). But fear not, **no knowledge of R/Rstudio is needed to run the App**!


### Download the repository
There are two ways to get the App: 
1. Download my [GitHub repository](https://github.com/ivan-paleo/ZENconnect_markers/archive/refs/heads/main.zip) or its latest [release](https://github.com/ivan-paleo/ZENconnect_markers/releases) as a ZIP archive, and unzip it. You can access the repository with the source code by clicking on the button in the side bar of the App (see [side bar](#side-bar)).  
2. [Fork and clone](https://happygitwithr.com/fork-and-clone.html) my [GitHub repository](https://github.com/ivan-paleo/ZENconnect_markers).


### Start the App
1.  Open the file [ZENconnect_markers.Rproj](ZENconnect_markers.Rproj) with RStudio.
2.  Open the file `ZENconnect_markers_App\app.R` from within RStudio by clicking on it in the `Files` panel.

><p align="center" width="100%">
>    <img src="screenshots/open_app.png"><br>
>    <i>Open the App from within RStudio.</i>
></p>

3.  Run the App by clicking on the button `Run App` in the top right corner.

><p align="center" width="100%">
>    <img src="screenshots/run_app.png"><br>
>    <i>Run the App from within RStudio.</i>
></p>

4.  The App will open in a new RStudio window. I recommend to open the App in your browser (click on `Open in Browser` at the top to open the App), and to maximize the window (or at least make it large enough so that the fields do not overlap).

><p align="center" width="100%">
>    <img src="screenshots/app_overview.png"><br>
>    <i>App freshly opened.</i>
></p>

5.  Enter the information as explained in the following section ([Operating instructions](#operating-instructions)).


## Saving
**In both cases (LEIZA server and local), neither input nor output is saved in the App.** If you close the App (or the browser tab), all input and output will be deleted (but no file will be deleted from your computer).  
**In order to save the ouput, use the download buttons** (see [Operating instructions](#operating-instructions)).

---


# Operating instructions

## Side bar

><p align="center" width="100%">
>    <img src="screenshots/app_sidebar.png"><br>
>    <i>Sidebar.</i>
></p>

First, choose the field and decimal separators for the file(s) containing temperature (T) and relative humidity (H) data.   
*Field separator* refers to the symbol used to separate values (usually comma, semi-colon, tab or space), while the *decimal separator* is the symbol used to mark decimals (usually comma or period).  
If you are unsure, simply open a file with a text editor and check which symbols are used. Alternatively, you can try out after importing file(s) as the files will be reprocessed interactively if you change the separators.  
Using wrong separators will throw errors in the main panel.  

><p align="center" width="100%">
>    <img src="screenshots/app_wrong-separators1.png"><br>
>    <i>Error hinting at an inappropriate choice of separators for the selected file(s).</i>
></p>

Alternatively, it can lead to meaningless output in the main panel (see below for meaningful outputs).

><p align="center" width="100%">
>    <img src="screenshots/app_wrong-separators2.png"><br>
>    <i>Meaningless output hinting at an inappropriate choice of separators for the selected file(s).</i>
></p>

If you intend to import several files, make sure that they all use the same separators.  
For obvious reasons, **the field and decimal separators must be different**. If you select `comma` for both, a warning will appear. Note that it is not an error, i.e. the code will run, but will very likely lead to issues.

><p align="center" width="100%">
>    <img src="screenshots/app_identical-separators.png"><br>
>    <i>Warning if both field and decimal separators are identical.</i>
></p>

Second, select the file(s) (**only CSV and TXT formats are supported**) containing temperature (T) and humidity (H) data.  
Make sure that **all files all have column names containing 'Date', 'Temparature', and 'Humidity'**.  
**Dates and times must be specified following one of these formats**:  
- 'dd/mm/YYYY HH:MM:SS', e.g. '17/03/2026 15:26:00'  
- 'YYYY-mm-dd HH:MM:SS', e.g. '2026-03-17 15:26:00' (= ISO 8601)  

**Only degrees Celcius (°C) and percentge relative humidity (%rH) are accepted currently for temperature and humidity, respectively.**  
After importing the files, output will be displayed automatically in the main panel. Note that it may take a few seconds to load if there is a lot of data to process.

Last, select the period you are interesting in using the calendar widget. The output will be updated automatically.

Click the icon *T-H_datalogger* to open the repository on GitHub.


## Evolution of T and H over time for the selected period
The upper graph shows the evolution of temperature over the selected time period in red. The lower graph shows the evolution of humidity over the same period in blue.  

><p align="center" width="100%">
>    <img src="screenshots/app_graph.png"><br>
>    <i>Main panel output of the evolution of T and H over time for the selected period.</i>
></p>

In case the files contain non-continuous data (interruption of data logging), straight lines will connect the recorded data. 

><p align="center" width="100%">
>    <img src="screenshots/app_graph-non-continuous.png"><br>
>    <i>Evolution of T and H over time for the selected period with non-continuous data being connected with a straight line.</i>
></p>

**Click on the buttons below the graphs to download them to PDF (vector) or PNG (raster).** This is the only way to save the output (see section [Saving](#saving)). 


## Descriptive statistics of T and H data for the selected period
The table shows summary/descriptive statistics of temperature and humidity over the selected time period:  

- Min. = minimum value  
- 1st Qu. = first quartile  
- Median = median  
- Mean = arithmetic mean  
- 3rd Qu. = third quartile  
- Max. = maximum value

All calculations are performed by the R function [`summary()`](https://www.rdocumentation.org/packages/base/versions/3.6.2/topics/summary). Within this function, the arithmetic mean is calculated with the R function [`mean()`](https://www.rdocumentation.org/packages/base/versions/3.6.2/topics/mean), while all other statistics are calculated with the R function [`quantile()`](https://www.rdocumentation.org/packages/stats/versions/3.6.2/topics/quantile).

**Click on the buttons below the table to download it to XLSX or ODS.** This is the only way to save the output (see section [Saving](#saving)). 

><p align="center" width="100%">
>    <img src="screenshots/app_stats.png"><br>
>    <i>Main panel output of the descriptive statistics of T and H over time for the selected period.</i>
></p>


---


# Calculation
This is how the stage coordinates are oriented in each microscope:

><p align="center" width="100%">
>    <img src="screenshots/Axes-microscopes.png"><br>
>    <i>Orientation of stage coordinates for each microscope.</i>
></p>

The calculation of the distances is different between the instruments and follows these formulas:
- EVO 25  
$X dist_{1-2} = X_{marker1} - X_{marker2}$  
$Y dist_{1-2} = Y_{marker2} - X_{marker1}$  
and similarly for the X and Y distances between markers 2 and 3

- Smartzoom 5  
$X dist_{1-2} = X_{marker1} - X_{marker2}$  
$Y dist_{1-2} = Y_{marker1} - X_{marker2}$  
and similarly for the X and Y distances between markers 2 and 3

- AxioImager.Z2 Vario  
$X dist_{1-2} = X_{marker2} - X_{marker1}$  
$Y dist_{1-2} = Y_{marker2} - X_{marker1}$  
and similarly for the X and Y distances between markers 2 and 3


---


# How to adapt the App
I have tried to make the code of the App as clear as possible and to comment it as much as possible. This is surely not perfect, but I hope this will be enough for future developments and adaptations.

If you would like to adapt the App to your needs, feel free to do so on your own (see section [Download the repository](#download-the-repository)). Nevertheless, **I would appreciate if you would be willing to [contribute](#how-to-contribute)**! You can also get in touch with me directly.


---


# How to contribute
I appreciate any comment from anyone (expert or novice) to improve this App, so do not be shy!  
There are three possibilities to contribute.

1.  Submit an issue: If you notice any problem or have a question, submit an [issue](https://docs.github.com/en/issues/tracking-your-work-with-issues/learning-about-issues/about-issues). You can do so [here](https://github.com/ivan-paleo/T-H_datalogger/issues).  
2.  Propose changes: If you know how to write a [Shiny App](https://shiny.posit.co/), please propose edits as a [pull request](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/about-pull-requests) (abbreviated "PR").
3.  Send me an email: For options 1-2, you need to create a GitHub account. If you do not have one and do not want to sign up, you can still write me an email (Google me to find my email address).

By participating in this project, you agree to abide by our [code of conduct](CONDUCT.md).


---


# License

[![CC BY-NC-SA 4.0](https://img.shields.io/badge/License-CC%20BY--NC--SA%204.0-lightgrey.svg)](http://creativecommons.org/licenses/by-nc-sa/4.0/)

This work is licensed under a [Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International License](http://creativecommons.org/licenses/by-nc-sa/4.0/). See [LICENSE](LICENSE).

Author: Ivan Calandra

[![CC BY-NC-SA 4.0](https://licensebuttons.net/l/by-nc-sa/4.0/88x31.png)](http://creativecommons.org/licenses/by-nc-sa/4.0/)


---


*License badge, file and image from Soler S. cc-licenses: Creative Commons Licenses for GitHub Projects, <https://github.com/santisoler/cc-licenses>.*
