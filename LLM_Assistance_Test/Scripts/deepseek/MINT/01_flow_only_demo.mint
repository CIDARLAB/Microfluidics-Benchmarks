DEVICE flow_only_demo

LAYER FLOW
PORT inlet_1 ;
PORT inlet_2 ;
PORT outlet_1 ;
MIXER mixer_1 ;
CHANNEL channel_1 from inlet_1 1 to mixer_1 1 ;
CHANNEL channel_2 from inlet_2 1 to mixer_1 1 ;
CHANNEL channel_3 from mixer_1 2 to outlet_1 1 ;
END LAYER
