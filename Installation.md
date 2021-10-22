# Overview of Installation Options
UCVM was developed to support seismic simulations run on high-performance computing systems, so it is designed to compile and run on Linux-based computers. Before installing UCVM, please be aware that there are several ways to get access to UCVM without installing the software on your own Linux computer. Below, we outline several of the options:

1. Query UCVM velocity models, without installing UCVM, using the UCVM website.
[SCEC UCVM Web viewer](https://scec.org/research/UCVM)

2. Run UCVM in Docker on you laptop. Users can install free Docker software on most computers (e.g. Linux, MacOS, Windows) then run an UCVM Docker image in a terminal window on their computer. Instructions for using the ucvm_docker images are found here:
[UCVM Docker Images](https://github.com/sceccode/ucvm_docker)

3. Install UCVM on Linux system Advanced users that want to install many of the UCVM models, or that want to run large parallel queries of the CVM models, should install the UCVM software on a Linux system. UCVM software is developed on [USC Center for Advanced Research Computing (CARC)](https://https://carc.usc.edu/) Linux cluster which provide MPI libraries. The UCVM software framework has several MPI-based executables. These executables are built using the automake system if the required MPI libraries are found in the installation computing environment. The following materials describe how to install UCVM on a Linux system.

## Required Computing Environment

## Installation on Linux System