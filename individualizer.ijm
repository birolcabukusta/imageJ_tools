// 
// Go through the ROI manager to "Duplicate" and "Clear outside" to 
// save individual cells in a selected directory


// Open directory
setBackgroundColor(0,0,0);
#@ File (label = "Output directory", style = "directory") output
waitForUser("Draw boundries","Done?");

for (i=0; i<roiManager("count"); i++){
    roiManager("Select",i);
	run("Duplicate...","duplicate");
	run("Clear Outside");
	name = getTitle() + random();
	saveAs("Tiff", output+"/"+name);
	close();
    
}
close();

roiManager("select all");
roiManager("delete");
