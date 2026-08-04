/*
 * Macro template to process multiple images in a folder
 */

#@ File (label = "Input directory", style = "directory") input
#@ File (label = "Output directory", style = "directory") output
// #@ String (label = "File suffix", value = ".tif") suffix

// See also Process_Folder.py for a version of this code
// in the Python scripting language.

list = getFileList(input);
// list = Array.sort(list);
//for (i = 0; i < list.length; i++) {
setBatchMode(true);
for (i = 0; i < list.length ;  i++) {

    run("Bio-Formats Importer", "open=" + input + "/"+ list[i] + " color_mode=Default rois_import=[ROI manager] view=[Hyperstack] stack_order=Default");
    //run("Save", "[" + output+list[i]+".tiff]");
    saveAs("Tiff", output + "/" + list[i] + ".tif");
    close();
    }
