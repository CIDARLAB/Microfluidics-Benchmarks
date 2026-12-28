DEVICE flow_only_demo

LAYER FLOW
PORT port_1 ;
PORT port_2 ;
PORT port_3 ;
MIXER mixer_1 ;
CHANNEL channel_1 from port_1 1 to mixer_1 1 ;
CHANNEL channel_2 from port_2 1 to mixer_1 1 ;
CHANNEL channel_3 from mixer_1 2 to port_3 1 ;
END LAYER
