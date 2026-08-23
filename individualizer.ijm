// 
// Go through the ROI manager to "Duplicate" and "Clear outside" to 
// save individual cells in a selected directory


// Open directory
setBackgroundColor(0,0,0);

#@ File (label = "Select the directory where images are", style = "directory") input
#@ File (label = "Select the directory where output (individual cells) will be saved", style = "directory") output


filelist = getFileList(input) 
for (i = 0; i < lengthOf(filelist); i++) {
    if (endsWith(filelist[i], ".tif")) { 
        open(input + File.separator + filelist[i]);
		waitForUser("Draw boundries","Done?");
		if(roiManager("count") == 0)
			showMessage("ROI manager empty, move to the next image");
		else{
			for (ii=0; ii<roiManager("count"); ii++){
		    	roiManager("Select",ii);
				run("Duplicate...","duplicate");
				run("Clear Outside", "stack");
				name = getTitle() + random();
				saveAs("Tiff", output+"/"+name);
				close();
			}
			roiManager("select all");
			roiManager("delete");
		}
}
close();


    } 
}


