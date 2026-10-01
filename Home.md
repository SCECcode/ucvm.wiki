## Overview of SCEC UCVM
This wiki documents SCEC's UCVM source code repository for UCVM v25.7. This version of UCVM integrates new velocity models, improves the installation proces, and incorporated GitHub Actions for CI testing workflow.

The SCEC Unified Community Velocity Model (UCVM) software is used to access information, including estimated Vp and Vs seismic wave velocities and density, about the earth's crust. 

UCVM provides seismic velocity information for several California regions. Seismic velocities of rocks and sediments at shallow depths determine how strongly an area will shake. By assigning velocities to rock types in the 3-D geologic model, geologists can gain an understanding of the extent of areas of low shear velocity that are most likely to experience localized strong shaking and future earthquake damage. An important application for UCVM is for use in computer simulations of California earthquakes.

The Unified Community Velocity Model (UCVM) software framework is a collection of software tools designed to provide a standard interface to multiple, alternative, California velocity models. UCVM development is an interdisciplinary research collaboration involving geoscientists, computer scientists, and software developers. UCVM is used in high resolution 3D wave propagation simulations for California.

This version of UCVM includes several new velocity models developed by collaborating research organizations, including the USGS, University of Wisconsin, LLNL, and others. A list of the available models are posted here: [Registered CVMs](https://github.com/SCECcode/ucvm/wiki/Registered-CVMs). Descriptions of each model and references are posted here: [Model-Specific-Notes](https://github.com/SCECcode/ucvm/wiki/Model-Specific-Notes). For authoritative information about how these models were developed and guidance on their appropriate use, please refer to the original model developers. 

Velocity models that can be queried by UCVM are identified by both a descriptive name and an abbreviation that is used in UCVM commands. Users should first locate the model of interest by its descriptive name, then use the corresponding abbreviation to access it within UCVM. 

To separate the UCVM software from the original model software and data, we have committed the UCVM software into its own GitHub repository, and now most models are stored in their own GitHub repositories. The UCVM installation process retrieves data from multiple GitHub repositories, including the collection of GitHub repositories listed below.

## Collection of repositories in UCVM ecosystem

1. This UCVM github repository is for the [UCVM core package](https://github.com/SCECcode/ucvm.git) that provides the UCVM command line interfaces and linkable APIs.

2. These CVM velocity models are managed in their own github repositories 
* [CVM-S4 (cvms)](https://github.com/SCECcode/cvms) 
* [CVM-S4.26 (cvms5)](https://github.com/SCECcode/cvms5) 
* [CVM-S4.26.M01 (cvmsi)](https://github.com/SCECcode/cvmsi)
* [CVM-H v15.1.1 (cvmh)](https://github.com/SCECcode/cvmh) 
* [CVM-H v15.1.1 Basins](https://github.com/SCECcode/cvmhbn)
  (Inner Borderland Basin (cvmhibbn), LA Basin (cvmhlabn), Ridge Basin (cvmhrbn), Salton Trough Basin (cvmhstbn), San Bernardino Basin (cvmhsbbn), San Gabriel Basin (cvmhsgbn), Santa Barbara Channel Basin (cvmhsbcbn), Santa Maria Basin (cvmhsmbn), Ventura Basin (cvmhvbn))
* [ALBACORE (albacore)](https://github.com/SCECcode/albacore)
* [CANVAS (canvas)](https://github.com/SCECcode/canvas)
* [CCA-06 (cca)](https://github.com/SCECcode/cca)
* [USGS San Francisco Bay Region Velocity Model (sfcvm)](https://github.com/SCECcode/sfcvm)
* [San Jacinto Fault Zone (sjfz)](https://github.com/SCECcode/sjfz)

* [SSIP Coachella Valley (cvlsu)](https://github.com/SCECcode/cvlsu)
* [SSIP Imperial Valley (ivlsu)](https://github.com/SCECcode/ivlsu)

* [UW Parkfield (uwpkfcvm)](https://github.com/SCECcode/uwpkfcvm)
* [UW Statewide (uwlinca)](https://github.com/SCECcode/uwlinca)
* [UW San Francisco Bay (uwsfbcvm)](https://github.com/SCECcode/uwsfbcvm)

* [Wasatch Front Utah (wfcvm)](https://github.com/SCECcode/wfcvm)
* [San Joaquin Basin (sjqbn)](https://github.com/SCECcode/sjqbn)

* [Multi-Scale Statewide California (muscalnc)](https://github.com/SCECcode/muscalnc)
* [ShakeOut Scenario 2.0 (shakeout2)](https://github.com/SCECcode/shakeout2)

The following models are not distributed as part of the standard UCVM distribution, because of their large size and limited utility. Please contact UCVM developers if you need access to these:

* [CS173 (cs173)](https://github.com/SCECcode/cs173)
* [CS173-H (cs173h)](https://github.com/SCECcode/cs173h)
* [CS248 (cs248)](https://github.com/SCECcode/cs248)

3. UCVM matplotlib-based plotting scripts are located in the [UCVM plotting package](https://github.com/SCECcode/ucvm_plotting) github repository. These scripts currently use Python 3.

4. Scripts for retrieving and running UCVM Docker images are located in the [UCVM Docker repository](https://github.com/SCECcode/ucvm_docker) github repository. 

5. Scripts for access and manipulate the UCVM metadata files generated by the UCVM core and by the UCVM plotting scripts [UVM metadata utilities](https://github.com/SCECcode/ucvm_metadata_utilities).

## Changes in UCVM v26.10

Several New models has been added or revived: uwpkfcvm, sjqbn, muscalnc, shakeout2. NetCDF datatype and non-regular depth spacing are supported.


## Changes in UCVM v25.7
Starting with this UCVM v25.7 release, we have updated UCVM to use a new version of PROJ, called PROJ 8.1.1. The USGS [CenCal](https://github.com/SCECcode/cencal) velocity model, which was previously accessible through UCVM, depends on an earlier version of PROJ, so this model is no longer included in UCVM. However, the newer USGS San Francisco Bay Region velocity model v21.1, which is an updated version of the CenCal model, is available in this UCVM release.

SCEC has also developed several high-resolution, large-scale regional velocity models for use in CyberShake simulations, including CS173, CS173-H, and CS248. These models are maintained in UCVM to support reproducibility of previous CyberShake runs. Because of their size (over 100 GB) and their specific design for CyberShake workflows, they are not included in the standard UCVM distribution.

If you need access to these models, please contact the UCVM development team at [software@scec.org](mailto:software@scec.org), or open an issue on the [UCVM GitHub repository](https://github.com/SCECcode/ucvm), and we will assist you with installation.

## Documentation
UCVM is distributed as open-source scientific software. It can be installed compiled and run on most Linux-based computer systems if the system includes software development tools including Python, C, and Fortran compilers, and other software tools.
* [UCVM Github wiki](https://github.com/sceccode/ucvm/wiki) is the main UCVM documentation.
* [UCVM SCECpedia Wiki Documentation](http://strike.scec.org/scecpedia/UCVM) contains additional documentation describing previous versions of UCVM.
 
## Software and User Support
Issue Tracking:
* GitHub: [UCVM Github Issues](https://github.com/SCECcode/ucvm/issues)
Email:
* Contact: software [at] scec [dot] usc [dot] edu

## Project Support
UCVM was developed with support from National Science Foundation (NSF), US Geological Survey (USGS), and other sources.

## UCVM Developers
Contributors to UCVM development are listed in the [Credits](https://github.com/SCECcode/ucvm/blob/main/CREDITS.md) file.

## Acknowledging Use of UCVM Software
References, citations, and acknowledgements help us obtain continued support for the development of the UCVM software. If you use the UCVM software in your research, please include the citation of the UCVM paper in the references/bibliography section of your publication. This is more effective than you providing in-text acknowledgements.

* Preferred Reference: Small, P., Gill, D., Maechling, P. J., Taborda, R., Callaghan, S., Jordan, T. H., Ely, G. P., Olsen, K. B., & Goulet, C. A. (2017). The SCEC Unified Community Velocity Model Software Framework. Seismological Research Letters, 88(5). doi:10.1785/0220170082

* Preferred Citation: The SCEC Unified Community Velocity Model Software, Release Date: 6 November 2021, https://doi.org/10.5281/zenodo.5651277

* Example Acknowlegement: We would like to acknowledge the use of the SCEC Unified Community Velocity Model Software (Small 2017) in this research.

## License
The UCVM software is released using a BSD-3 open-source license. Please see the [LICENSE.md](https://github.com/SCECcode/ucvm/blob/main/LICENSE.md) file for distribution license and disclaimers. The underlying velocity models may be released under their own open-source license.
