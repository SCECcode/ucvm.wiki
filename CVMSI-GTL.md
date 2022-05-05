## CVMSI GTL
CVMSI (scientific name CVM-S4.26.M01) is version of the CVM-S4.26 tomography improved velocity model, with the CVM-S4 GTL added back in, in order to restore the low Vs values in the top 350m. It is not considered standard practice to add the elygtl to this model, but these plots show the effects if it is added. The primary reason it might be added is to reduce the high GTL values outside the CVM-S4 GTL region

The vertical profile plotted below is at location USC:
* LAT=34.0224
* LON=-118.2851
* STEP=1
* START_depth=0
* END_depth=1000

The second plot is for a point near Ridgecrest, outside the CVM-S4 GTL region.
* LAT=35.5
* LON=-117.5

## CVMSI
[[images/gtl_plots/cvmsi_no_z.png]]
[[images/gtl_plots/cvmsi_no_z(1).png]]

## CVMSI elygtl:ely -z 0,350
[[images/gtl_plots/cvmsi_elygtl_ely_z.png]]
[[images/gtl_plots/cvmsi_elygtl_ely_z(1).png]]

## CVMSI elygtl:ely no z parameter
[[images/gtl_plots/cvmsi_elygtl_ely_no_z.png]]
[[images/gtl_plots/cvmsi_elygtl_ely_no_z(1).png]]

## CVMSI elygtl:linear -z 0,350
[[images/gtl_plots/cvmsi_elygtl_linear_z.png]]
[[images/gtl_plots/cvmsi_elygtl_linear_z(1).png]]

## CVMSI elygtl:linear no z parameter
[[images/gtl_plots/cvmsi_elygtl_linear_no_z.png]]
[[images/gtl_plots/cvmsi_elygtl_linear_no_z(1).png]]