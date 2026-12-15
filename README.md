# Communication Systems

Course exercises and a Group 6 optical communication seminar from the Faculty of Electronics and Telecommunications at the University of Science, Vietnam National University Ho Chi Minh City, 2026.

## Communication systems study guide

[Study guide, 86 pages](study-guide/Communication-Systems-Study-Guide.pdf) · [Quick reference, 10 pages](study-guide/Communication-Systems-Quick-Reference.pdf) · [English reading guide and reproducible example](study-guide/README.md)

The study guide connects sampling, baseband signaling, passband modulation, information theory, and error-control coding. Pages 75–77 contain 30 original practice questions in English. The worked solutions and technical notes retain the course language.

In the [ADC-to-QPSK example](study-guide/check_signal_chain.py), padding each 8-bit sample to three 3-bit blocks before coding changes the symbol rate. The script checks all nine transmitted phases and the resulting 11.7 kHz bandwidth.

## Optical Communication Systems

[Seminar report (PDF)](seminar/Optical-Communication-Systems.pdf) · [Editable report (Word)](seminar/Optical-Communication-Systems.docx)

[Seminar slides (PowerPoint)](seminar/Optical-Communication-Systems-Slides.pptx) · [Slide preview (PDF)](seminar/Optical-Communication-Systems-Slides.pdf)

The seminar connects electrical signaling and on-off keying to intensity modulation and direct detection in fiber. It compares multimode and single-mode fiber, distinguishes attenuation from dispersion, and explains how transceivers and passive optical networks change the link budget.

The worked 40 km single-mode example computes a 10.5 dB path loss and a received power of −10.5 dBm under the report assumptions. With a 3 dB reserve, 1.5 dB remains above receiver sensitivity. Timing and pulse spreading require a separate check at the operating symbol rate. The report presents this as an analytical example.

![Point-to-point intensity modulation and direct detection signal chain](seminar/figures/optical_chain.png)

The English presentation credits the four Group 6 authors and includes editable slide text and speaker notes. Open slide 5 for the power budget and slide 6 for the symbol-rate and bandwidth check.

![Slide 5 with the loss calculation and 1.5 dB margin for the illustrative 40 km link](seminar/figures/link-budget-preview.png)

## Worked exercises

| Exercise | Topic | Files |
| --- | --- | --- |
| 02 | Amplitude modulation | [PDF](exercises/Exercise-02.pdf) · [Word](exercises/Exercise-02.docx) |
| 03 | Frequency modulation | [PDF](exercises/Exercise-03.pdf) · [Word](exercises/Exercise-03.docx) |
| 04 | Digital transmission of analog signals | [PDF](exercises/Exercise-04.pdf) · [Word](exercises/Exercise-04.docx) |
| 05 | Digital baseband modulation | [PDF](exercises/Exercise-05.pdf) · [Word](exercises/Exercise-05.docx) |
| 06 | Digital passband modulation | [PDF](exercises/Exercise-06.pdf) · [Word](exercises/Exercise-06.docx) |
| 07 | Information theory | [PDF](exercises/Exercise-07.pdf) · [Word](exercises/Exercise-07.docx) |
| 08 | Linear block and convolutional coding | [PDF](exercises/Exercise-08.pdf) · [Word](exercises/Exercise-08.docx) |

Start with the report assumptions and units. For an optical link, subtract passive losses from launch power, compare the result to receiver sensitivity, and reserve remaining margin for implementation changes. Verify symbol timing separately. For modulation and coding, follow the notation and rate conventions described at the start of each exercise.

## Field and laboratory references

[Forty optical communication photographs with attribution](optical-photographs/README.md)

<img src="optical-photographs/01_optical-fiber-spools.jpg" alt="Optical fibers wound on spools." width="420" />

Optical fibers wound on spools. Credit: Christophe.Finot. [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/). [Source](https://commons.wikimedia.org/wiki/File:Bobine_Fibres_optiques.jpg).

<img src="optical-photographs/09_10gbase-sr-sfp-plus-transceiver.jpg" alt="An LR-Link 10GBASE-SR SFP+ optical transceiver." width="420" />

An LR-Link 10GBASE-SR SFP+ optical transceiver. Credit: Dmitry Nosachev. [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). [Source](https://commons.wikimedia.org/wiki/File:LR-Link_10GBASE-SR_SFP%2B_transceiver.jpg).

<img src="optical-photographs/16_field-fusion-splicing-usda.jpg" alt="A technician handles optical fiber at a fusion splicing workstation during a rural broadband upgrade in Broken Bow, Oklahoma." width="420" />

A technician handles optical fiber at a fusion splicing workstation during a rural broadband upgrade in Broken Bow, Oklahoma. Credit: Lance Cheung / U.S. Department of Agriculture. [U.S. public domain](https://creativecommons.org/publicdomain/mark/1.0/). [Source](https://commons.wikimedia.org/wiki/File:Optical_fiber_fusion_splicing_-_USDA.jpg).

<img src="optical-photographs/22_optical-time-domain-reflectometer.jpg" alt="A Yokogawa AQ7270 optical time-domain reflectometer on a calibration bench." width="420" />

A Yokogawa AQ7270 optical time-domain reflectometer on a calibration bench. Credit: Electron. [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/). [Source](https://commons.wikimedia.org/wiki/File:OTDR_-_Yokogawa_AQ7270_-_1.jpg).

<img src="optical-photographs/28_passive-fiber-distribution-cabinet.jpg" alt="An open passive fiber distribution cabinet in Klein Waabs, Germany, showing splice trays and ducts leading toward premises." width="420" />

An open passive fiber distribution cabinet in Klein Waabs, Germany, showing splice trays and ducts leading toward premises. Credit: Fabian Horst. [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). [Source](https://commons.wikimedia.org/wiki/File:2018-07-18_-_Passiver_Glasfaser_Verteiler_in_Klein_Waabs.jpg).

<img src="optical-photographs/29_home-optical-network-terminal.jpg" alt="An Orange optical network terminal that connects an optical wall outlet to home networking equipment." width="420" />

An Orange optical network terminal that connects an optical wall outlet to home networking equipment. Credit: Poudou99. [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). [Source](https://commons.wikimedia.org/wiki/File:Boitier-Fibre-Orange_-_IMG_6464.jpg).

## FAQ

**Does the worked example describe a measured link?** It uses stated component and fiber assumptions. Use actual link measurements and manufacturer data for deployment decisions.

**Where are the exercise equations and references?** The PDF and editable Word versions carry the original derivations, conventions, and numbered references. Student numbers were removed from the published copies. The seminar remains credited to Group 6.
