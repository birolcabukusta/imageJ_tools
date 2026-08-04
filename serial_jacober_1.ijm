// Perform Jacob analysis in a selected directory
// Make sure to choose the right channels to perform the analysis.
// Current code chooses C1 and C2

#@ File (label = "Output directory", style = "directory") path

list = getFileList(path);
for (i = 0; i < 500; i++) {
    open(path +'/' + list[i]);
    imageName = getTitle();
    run("Split Channels");
    img1 = "C1-"+imageName;
    img2 = "C2-"+imageName;
    //img3 = "C3-"+imageName;

    
    run("JACoP ");

    // Replace the aboce line with the following if you want full-automation
    //run("JACoP ", "imga=[" + img2 + "] imgb=[" + img3 + "] thra=16 thrb=21 pearson mm");
    
    
    
    waitForUser("Analyzed? Ready for next image?");
    
    selectWindow(img1);
    close();
    selectWindow(img2);
    close();
    //selectWindow(img3);
    //close();
}
