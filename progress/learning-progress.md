# Project progress

## Objective
Build and document a MATLAB classical computer-vision pipeline that locates candidate red-bordered speed-limit sign regions in road photographs.

## Implemented in the MATLAB script
- [x] Load an input image relative to the script location.
- [x] Extract RGB channels.
- [x] Generate RGB and HSV red-region masks.
- [x] Apply morphological opening and closing.
- [x] Find connected components and measure region properties.
- [x] Filter candidates by area, dimensions and aspect ratio.
- [x] Draw green bounding boxes.
- [x] Apply Canny edge detection.
- [x] Print component and candidate counts.
- [x] Save visual outputs automatically under `results/`.

## Evidence uploaded to GitHub
- [x] Original road photograph (WebP).
- [x] RGB red-mask screenshot.
- [x] HSV red-mask screenshot.
- [ ] Fresh MATLAB-exported RGB channel figure.
- [ ] Fresh MATLAB-exported cleaned mask.
- [ ] Fresh MATLAB-exported final detection figure.
- [ ] Fresh MATLAB-exported Canny figure.

## Remaining validation
- [ ] Run the revised script in MATLAB and resolve any environment-specific image-reading issue.
- [ ] Confirm all output files are generated and visually correct.
- [ ] Test a distant sign.
- [ ] Test an angled sign.
- [ ] Test multiple signs.
- [ ] Test an image without a speed-limit sign.
- [ ] Test confusing red objects.
- [ ] Record actual observations and, if ground-truth labels are available, calculate precision and recall.

## Scope boundary
The current pipeline detects candidate red regions. OCR and automatic speed-number recognition are not implemented. The displayed 80 is visible in the input photograph, not machine-read by this script.

## Current status
**Core algorithm and repository structure are documented; supplied input/mask evidence is uploaded; script execution and broader validation remain to be completed.**
