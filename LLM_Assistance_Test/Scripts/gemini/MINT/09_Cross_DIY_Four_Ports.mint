DEVICE Cross_DIY_Four_Ports

LAYER FLOW
CROSSJUNCTION junction_1 width=4000 length=4000 componentSpacing=2000 ;
CROSSARMSERPENTINE arm_a width=31000 length=5000 componentSpacing=26700 ;
CROSSARMCHAMBER arm_b width=7000 length=2000 componentSpacing=2700 ;
CROSSARMFILTER arm_c width=15000 length=7000 componentSpacing=10700 ;
CROSSARMCHAMBER arm_d width=7000 length=2000 componentSpacing=2700 ;
CHANNEL channel_1 from arm_a 1 to junction_1 4 ;
CHANNEL channel_2 from junction_1 1 to arm_b 1 ;
CHANNEL channel_3 from junction_1 2 to arm_c 1 ;
CHANNEL channel_4 from junction_1 3 to arm_d 1 ;
END LAYER
