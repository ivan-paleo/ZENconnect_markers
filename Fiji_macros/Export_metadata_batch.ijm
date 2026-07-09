// Export metadata from CZI images in a folder to CSV files
// Written by IC on 2026-07-07

// Specify input directory
inputPath = getDirectory("Choose a directory");

// Get list of files
list = getFileList(inputPath);

// Loop through files
for (i = 0; i < list.length; i++) {
	
	// Only CZI files
	if (endsWith(list[i], ".czi")) {
        
        // Get file path and name without extension
        filePath = inputPath + list[i];
        fileName = File.getNameWithoutExtension(filePath);
        
        // Open metadata of image
        run("Bio-Formats Importer", "open=filePath autoscale color_mode=Default display_metadata rois_import=[ROI manager] view=[Metadata only] stack_order=Default");

        // Save metadata to CSV file
        // CAUTION: it will overwrite any file with the same name
        saveAs("Text", inputPath + "/" + fileName + ".csv");
        
        // Close windows
        run("Close"); 
	}
}

// Show completion message
Dialog.create("Done!");
Dialog.addMessage("Processing finished!");
Dialog.show();


// END OF MACRO