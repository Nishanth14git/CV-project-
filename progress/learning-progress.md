# Project progress

## Objective

Build and document a MATLAB classical computer-vision pipeline that identifies candidate red-bordered speed-limit-sign regions in road photographs.

## Implemented in the repository script

- [x] Load an input image relative to the script location.
- [x] Extract and display RGB channels.
- [x] Generate RGB and HSV red-region masks.
- [x] Apply morphological opening and closing.
- [x] Find connected components and measure region properties.
- [x] Filter candidate regions by area, dimensions and aspect ratio.
- [x] Draw bounding boxes around accepted candidates.
- [x] Apply Canny edge detection.
- [x] Save diagnostic figures and edge-map output under `results/`.

## Supplied visual evidence committed

- [x] Original road photograph.
- [x] RGB red-mask screenshot.
- [x] HSV red-mask screenshot.
- [x] Candidate bounding-box screenshot.
- [x] Canny edge-detection screenshot.

## Still to generate from a MATLAB run

- [ ] RGB channel exploration PNG.
- [ ] Cleaned RGB mask PNG.
- [ ] Side-by-side RGB/HSV comparison PNG.
- [ ] Fresh candidate bounding-box PNG.
- [ ] Binary Canny edge-map PNG.
- [ ] Inspect all outputs and commit regenerated files if suitable.

## Validation still required

- [ ] Execute the script in the target MATLAB release.
- [ ] Test a distant sign.
- [ ] Test an angled sign.
- [ ] Test multiple signs.
- [ ] Test an image without a speed-limit sign.
- [ ] Test confusing red objects.
- [ ] Record actual observations and labelled ground-truth counts before reporting performance metrics.

## Scope boundary

The current pipeline detects candidate red regions using colour and geometry. OCR and automatic speed-number recognition are not implemented. The visible “80” is present in the input photograph; it is not read by the program.

## Current status

**Core implementation and repository documentation are present. Five evidence images (input, RGB mask, HSV mask, candidate bounding-box screenshot and Canny screenshot) are committed. Execution, fresh generated figures and broader validation remain outstanding.**
