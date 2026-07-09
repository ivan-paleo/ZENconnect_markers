
<!-- TOC ignore:true -->
# Instructions for using the ImageJ/Fiji macros

<!-- TOC ignore:true -->
## Table of content

<!-- TOC -->

- [Purpose](#purpose)
- [Instructions](#instructions)

<!-- /TOC -->


---


# Purpose
This folder contains macros for [ImageJ2/Fiji](https://imagej.net/software/fiji/) to extract original metadata from CZI microscope images into CSV files using the [Bio-Formats Importer](https://imagej.net/formats/bio-formats).  
The macro [Export_metadata.ijm](/Export_metadata.ijm) exports metadata for a single image file into a CSV file, while the macro [Export_metadata_batch.ijm](/Export_metadata_batch.ijm) exports metadata for all the image files from one folder into CSV files (1 CSV file per image file).

For more info on ImageJ/Fiji, see [https://github.com/ivan-paleo/publish-micro-image/blob/main/How-tos/ImageJ2-Fiji.md](https://github.com/ivan-paleo/publish-micro-image/blob/main/How-tos/ImageJ2-Fiji.md).  


# Instructions
To run them, in Fiji, go to `Plugins > Macros > Run...` and select the macro file you want to run.  

><p align="center" width="100%">
>    <img src="../screenshots/macros_run.png"><br>
>    <i>Open the App from within RStudio.</i>
></p>

Select an image file (in CZI format) if you want to run the macro for single images ([Export_metadata.ijm](/Export_metadata.ijm)).  
Select a folder with CZI images if you want to run the macro for batch processing (the macro [Export_metadata_batch.ijm](/Export_metadata_batch.ijm)). Only images in CZI formats will be processed. In other words, the folder selected for batch processing may include other file formats, which will be ignored.

One CSV file of the original metadata is exported in the same folder for each CZI image. Each CSV file is given the same name as the CZI image is has been exported from (except for the extension). **Note that it will overwrite any existing CSV file with the same name without warning.**

During processing some windows will pop up and close automatically.  
At the end of the processing, a message will indicate the completion of the processing. Click *OK* to exit.

><p align="center" width="100%">
>    <img src="../screenshots/macros_finished.png"><br>
>    <i>Open the App from within RStudio.</i>
></p>

