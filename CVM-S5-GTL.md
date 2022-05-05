## CVM-S5 GTL
CVM-S5 (scientific name is CVM-S4.26) is a tomopgraphy improved version of CVM-S4. The tomography produced a cell-based velocity model with an option GTL that is set off by default. The GTL is enabled in the model/config file. The elygtl can also be added to this model.

The first vertical profile plotted below is at location USC:
* LAT=34.0224
* LON=-118.2851
* STEP=1
* START_depth=0
* END_depth=1000

The second plot is for point near Ridgecrest
* LAT=35.5
* LON=-117.5

## CVM-S5, GTL off
[[images/gtl_plots/cvms5_gtl_false_no_z.png]]
[[images/gtl_plots/cvms5_gtl_false_no_z(1).png]]

## CVM-S5 GTL on
[[images/gtl_plots/cvms5_gtl_true_no_z.png]]
[[images/gtl_plots/cvms5_gtl_true_no_z(1).png]]

## CVM-S5 GTL off elygtl:ely -z 0,350
[[images/gtl_plots/cvms5_gtl_false_elygtl_ely_z.png]]
[[images/gtl_plots/cvms5_gtl_false_elygtl_ely_z(1).png]]

## CVM-S5 GTL on elygtl:ely -z 0,350
[[images/gtl_plots/cvms5_gtl_true_elygtl_ely_z.png]]
[[images/gtl_plots/cvms5_gtl_true_elygtl_ely_z(1).png]]

## CVM-S5 GTL off elygtl:linear -z 0,350
[[images/gtl_plots/cvms5_gtl_false_elygtl_linear_z.png]]
[[images/gtl_plots/cvms5_gtl_false_elygtl_linear_z(1).png]]

## CVM-S5 GTL on elygtl:linear -z 0,350
[[images/gtl_plots/cvms5_gtl_true_elygtl_linear_z.png]]
[[images/gtl_plots/cvms5_gtl_true_elygtl_linear_z(1).png]]