#@ File (label = "Input directory", style = "directory") input

list = getFileList(input);
// list = Array.sort(list);
//for (i = 0; i < list.length; i++) {
setBatchMode(true);
run("Set Measurements...", "area mean perimeter display redirect=None decimal=3");
for (i = 0; i < list.length ;  i++) {
    open(input + "/"+ list[i]);
	roiManager("reset");
	run("select lipid droplets [f1]");
	//roiManager("multi-measure measure_all append");
	roiManager("Deselect");
	roiManager("Measure");
	//close();
    }
saveAs("Results", input + "/Results.csv");    
