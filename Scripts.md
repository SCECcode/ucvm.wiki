The complete UCVM distribution contains the C language executables listed above, together with several utilities bash shell and python scripts. These utility scripts wrap UCVM C language executables, and they are designed to make it easier to perform certain specific UCVM-related processing steps. The following scripts are distributed as part of UCVM

ucvm/utilities
* make_mesh_model.py
* makegrid.sh
* run_ucvm.sh
* run_query_query.sh
* time_mesh_generation.py

ucvm/examples/programs/basins
* run_basin_query_cvmh.sh
* run_basin_query_mpi_cencal_cvms.sh
* run_basin_query_mpi_cencal_cvmsi.sh
* run_basin_query_mpi_complete_cencal_cvms.sh
* run_basin_query_mpi_complete_cencal_cvms5.sh
* run_basin_query_mpi_complete_cencal_cvmsi.sh
* run_basin_query_mpi_cvms5.sh

ucvm/examples/programs/etree
* run_ucvm2etree_cvmh.sh

ucvm/examples/programs/mesh
* run_ucvm2mesh_cvmh.sh
* run_ucvm2mesh_mpi_cvmh.sh
* run_ucvm2mesh_mpi_cvmsi.sh
* run_ucvm2mesh_mpi_layer_cvms.sh
* run_ucvm2mesh_mpi_layer_cvmsi.sh

ucvm/examples/programs/ucvm
* run_ucvm_query_albacore.sh
* run_ucvm_query_albacore_c.sh
* run_ucvm_query_cca.sh
* run_ucvm_query_cca_c.sh
* run_ucvm_query_cencal.sh
* run_ucvm_query_cencal_c.sh
* run_ucvm_query_cencal_cvms.sh
* run_ucvm_query_cencal_cvms5.sh
* run_ucvm_query_cvlsu.sh
* run_ucvm_query_cvlsu_c.sh
* run_ucvm_query_cvmh.sh
* run_ucvm_query_cvmh_c.sh
* run_ucvm_query_cvmhlabn.sh
* run_ucvm_query_cvmhlabn_c.sh
* run_ucvm_query_cvms.sh
* run_ucvm_query_cvms5.sh
* run_ucvm_query_cvms5_c.sh
* run_ucvm_query_cvms_c.sh
* run_ucvm_query_cvmsi.sh
* run_ucvm_query_cvmsi_c.sh
* run_ucvm_query_ivlsu.sh
* run_ucvm_query_ivlsu_c.sh
* run_ucvm_query_wfcvm.sh

ucvm/examples/scripts/basin
* PlotZMapCVM.py
* compare_basins.py
* gen_grid.py

ucvm/examples/scripts/mesh
* dumpgrid.py
* smooth_mesh_2d.py

ucvm/examples/scripts/path
* run_cs_patch.sh

ucvm/examples/scripts/ucvm
* DEM.py
* ExtractUCVMDataSets.py
* Interpolate.py
* ParseConfig.py
* ProjUCVM.py
* Shell.py
* Vs30.py

ucvm/examples/scripts/vs30
* ParseHeader.py
* apply_yong_mapping.py
* convert_wald.sh
* int2float.py
* txt2float.py