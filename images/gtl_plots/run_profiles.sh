#!/bin/bash
# Script for running depth profile plots
#
# Configuration Changes:
# Set the UCVM installation, and the model config file directories
#
# The script can be re-run for different sites by
# changing the site number for each selected site
#
#
UCVM_CONF_PATH=/project/scec_608/maechlin/ucvm22/conf
CVMS5_PATH=/project/scec_608/maechlin/ucvm22/model/cvms5/data
CCA_PATH=/project/scec_608/maechlin/ucvm22/model/cca/data

# String to change
# gtl = off
# gtl = on
#
#
# Define resolution of profile
#
STEP=1
START_depth=0
END_depth=1000
# Start with Site at USC in LA Basin
# This is the latlong for USC
#
#SITE_NUM=1
#LAT=34.0224
#LON=-118.2851
#
# Re-run script with site ne
SITE_NUM=2
LAT=35.5
LON=-117.5
#
## Test Cases 1
# Test cvm-h with and without GTL set in ucvm.conf
# Test cvmh- with and without elygtl:ely
# Test cvmh with and without elygtl:Linear
#
MODEL=cvmh
LABEL=cvmh_gtl_false_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvmh
LABEL=cvmh_gtl_false_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvmh,elygtl:ely
LABEL=cvmh_gtl_false_elygtl_ely_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvmh,elygtl:ely
LABEL=cvmh_gtl_false_elygtl_ely_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvmh,elygtl:linear
LABEL=cvmh_gtl_false_elygtl_linear_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvmh,elygtl:linear
LABEL=cvmh_gtl_false_elygtl_linear_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

#
# Change to cvmh_gtl to true in ucvm.conf file
#
sed -i 's/cvmh_param=USE_GTL,False/cvmh_param=USE_GTL,True/' ${UCVM_CONF_PATH}/ucvm.conf

# Re-test CVM-H with gtl set on
#
MODEL=cvmh
LABEL=cvmh_gtl_true_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvmh
LABEL=cvmh_gtl_true_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvmh,elygtl:ely
LABEL=cvmh_gtl_true_elygtl_ely_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvmh,elygtl:ely
LABEL=cvmh_gtl_true_elygtl_ely_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvmh,elygtl:linear
LABEL=cvmh_gtl_true_elygtl_linear_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvmh,elygtl:linear
LABEL=cvmh_gtl_true_elygtl_linear_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

#
# Change to cvmh_gtl back to False in ucvm.conf file
#
sed -i 's/cvmh_param=USE_GTL,True/cvmh_param=USE_GTL,False/' ${UCVM_CONF_PATH}/ucvm.conf

## Test Cases 2
# Test cvm-s4 with native gtl
# Test cvm-s4- with elygtl:ely
# Test cvm-s4 with elygtl:Linear
#

MODEL=cvms
LABEL=cvms_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvmh
LABEL=cvms_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvms,elygtl:ely
LABEL=cvms_elygtl_ely_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvms,elygtl:ely
LABEL=cvms_elygtl_ely_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvms,elygtl:linear
LABEL=cvms_elygtl_linear_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvms,elygtl:linear
LABEL=cvms_elygtl_linear_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png


## Test Cases 3
# Test cvm-s5 with and without GTL set in model/cvms5/data/config
# Test cvm-s5- with and without elygtl:ely
# Test cvm-s5 with and without elygtl:Linear
#
MODEL=cvms5
LABEL=cvms5_gtl_false_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvms5
LABEL=cvms5_gtl_false_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvms5,elygtl:ely
LABEL=cvms5_gtl_false_elygtl_ely_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvms5,elygtl:ely
LABEL=cvms5_gtl_false_elygtl_ely_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvms5,elygtl:linear
LABEL=cvms5_gtl_false_elygtl_linear_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvms5,elygtl:linear
LABEL=cvms5_gtl_false_elygtl_linear_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png


# Change to cvms5_gtl_true file
# This test requires a manual change in the model/data/config file
#
# Change to cvms5 gtl to on
#
sed -i 's/gtl = off/gtl = on/' ${CVMS5_PATH}/config

MODEL=cvms5
LABEL=cvms5_gtl_true_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvms5
LABEL=cvms5_gtl_true_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvms5,elygtl:ely
LABEL=cvms5_gtl_true_elygtl_ely_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvms5,elygtl:ely
LABEL=cvms5_gtl_true_elygtl_ely_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvms5,elygtl:linear
LABEL=cvms5_gtl_true_elygtl_linear_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvms5,elygtl:linear
LABEL=cvms5_gtl_true_elygtl_linear_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

# Change to cvms5 gtl back to off
#
sed -i 's/gtl = on/gtl = off/' ${CVMS5_PATH}/config

## Test Cases 4
# Test cvm-si (CVM-S4.26.M01 with native gtl and with ely
# Test cvm-s4- with elygtl:ely
# Test cvm-s4 with elygtl:Linear
#

MODEL=cvmsi
LABEL=cvmsi_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvmsi
LABEL=cvmsi_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvmsi,elygtl:ely
LABEL=cvmsi_elygtl_ely_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvmsi,elygtl:ely
LABEL=cvmsi_elygtl_ely_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvmsi,elygtl:linear
LABEL=cvmsi_elygtl_linear_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cvmsi,elygtl:linear
LABEL=cvmsi_elygtl_linear_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

## Test Cases 5
# Test cca with and without GTL set in model/cca/data/config
# Test cca with and without elygtl:ely
# Test cca with and without elygtl:linear
#
MODEL=cca
LABEL=cca_gtl_false_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cca
LABEL=cca_gtl_false_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cca,elygtl:ely
LABEL=cca_gtl_false_elygtl_ely_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cca,elygtl:ely
LABEL=cca_gtl_false_elygtl_ely_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cca,elygtl:linear
LABEL=cca_gtl_false_elygtl_linear_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cca,elygtl:linear
LABEL=cca_gtl_false_elygtl_linear_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png


# Change to cvms5_gtl_true file
# This test requires a manual change in the model/data/config file
#
# Change to cca gtl to on
#
sed -i 's/gtl = off/gtl = on/' ${CCA_PATH}/config

MODEL=cca
LABEL=cca_gtl_true_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cca
LABEL=cca_gtl_true_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cca,elygtl:ely
LABEL=cca_gtl_true_elygtl_ely_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cca,elygtl:ely
LABEL=cca_gtl_true_elygtl_ely_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cca,elygtl:linear
LABEL=cca_gtl_true_elygtl_linear_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=cca,elygtl:linear
LABEL=cca_gtl_true_elygtl_linear_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

# Change to cca gtl back to off
#
sed -i 's/gtl = on/gtl = off/' ${CCA_PATH}/config

## Test Cases 6
# Test 1d
# Test 1d - with elygtl:ely
#

MODEL=1d
LABEL=1d_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=1d
LABEL=1d_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=1d,elygtl:ely
LABEL=1d_elygtl_ely_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=1d,elygtl:ely
LABEL=1d_elygtl_ely_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=1d,elygtl:linear
LABEL=1d_elygtl_linear_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

## Test Cases 7
# Test bbp1d
# Test bbp1d - with elygtl:ely
#

MODEL=bbp1d
LABEL=bbp1d_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=bbp1d
LABEL=bbp1d_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=bbp1d,elygtl:ely
LABEL=bbp1d_elygtl_ely_no_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=bbp1d,elygtl:ely
LABEL=bbp1d_elygtl_ely_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png

MODEL=bbp1d,elygtl:linear
LABEL=bbp1d_elygtl_linear_z_${SITE_NUM}

plot_depth_profile.py -s ${LAT},${LON} -b ${START_depth} -e ${END_depth} -d vs,vp,density -v ${STEP} -c ${MODEL} -z 0,350 -t ${LABEL} -o ~/test_ucvm_plotting/${LABEL}.png
