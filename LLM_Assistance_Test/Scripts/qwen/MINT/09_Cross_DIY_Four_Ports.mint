DEVICE Cross_DIY_Four_Ports
LAYER FLOW
CROSSJUNCTION junction_1 width=4000 length=4000 componentSpacing=2000 ;
CROSSARMSERPENTINE cross_arm_serpentine_1 width=31000 length=5000 componentSpacing=26700 ;
CROSSARMCHAMBER cross_arm_chamber_top_1 width=7000 length=2000 componentSpacing=2700 ;
CROSSARMCHAMBER cross_arm_chamber_bottom_1 width=7000 length=2000 componentSpacing=2700 ;
CROSSARMFILTER cross_arm_filter_1 width=15000 length=7000 componentSpacing=10700 ;
CHANNEL arm_a from cross_arm_serpentine_1 1 to junction_1 4 ;
CHANNEL arm_b from cross_arm_chamber_top_1 1 to junction_1 1 ;
CHANNEL arm_c from cross_arm_filter_1 1 to junction_1 2 ;
CHANNEL arm_d from cross_arm_chamber_bottom_1 1 to junction_1 3 ;
END LAYER
