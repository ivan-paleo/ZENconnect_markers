// Export metadata from a CZI image to a CSV file
// Written by IC on 2026-07-07

// Display dialog and store the selected files paths
path = File.openDialog("Select an image file");
name = File.getNameWithoutExtension(path);
dir = File.getParent(path);

// Open metadata of files
run("Bio-Formats Importer", "open=path autoscale color_mode=Default display_metadata rois_import=[ROI manager] view=[Metadata only] stack_order=Default");

// Save metadata to CSV files
// CAUTION: it will overwrite any file with the same name
saveAs("Text", dir + "/" + name + ".csv");

// Close windows
run("Close");

// Show completion message
Dialog.create("Done!");
Dialog.addMessage("Processing finished!");
Dialog.show();


// END OF MACRO