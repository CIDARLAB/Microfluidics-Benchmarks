DEVICE Cross_DIY_Four_Ports

LAYER FLOW
CROSSJUNCTION junction_1 width=4000 length=4000 componentSpacing=2000 ;
CROSSARMSERPENTINE arm_left width=31000 length=5000 componentSpacing=26700 ;
CROSSARMCHAMBER arm_top width=7000 length=2000 componentSpacing=2700 ;
CROSSARMFILTER arm_right width=15000 length=7000 componentSpacing=10700 ;
CROSSARMCHAMBER arm_bottom width=7000 length=2000 componentSpacing=2700 ;

# ASSUMPTION: flow enters from the left arm and leaves through the top, right and bottom arms
CHANNEL arm_a from arm_left 1 to junction_1 4 ;
CHANNEL arm_b from junction_1 1 to arm_top 1 ;
CHANNEL arm_c from junction_1 2 to arm_right 1 ;
CHANNEL arm_d from junction_1 3 to arm_bottom 1 ;
END LAYER
