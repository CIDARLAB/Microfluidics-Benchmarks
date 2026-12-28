DEVICE Device_1_Mixer_Ytree8

LAYER FLOW
PORT port_1 ;
PORT port_2 ;
PORT port_3 ;
PORT port_4 ;
PORT port_5 ;
PORT port_6 ;
PORT port_7 ;
PORT port_8 ;
PORT port_9 ;
PORT port_10 ;
MIXER mixer_1 ;
YTREE ytree_1 in=1 out=8 ;
CHANNEL channel_1 from port_1 1 to mixer_1 1 ;
CHANNEL channel_2 from port_2 1 to mixer_1 1 ;
CHANNEL channel_3 from mixer_1 2 to ytree_1 1 ;
CHANNEL channel_4 from ytree_1 2 to port_3 1 ;
CHANNEL channel_5 from ytree_1 3 to port_4 1 ;
CHANNEL channel_6 from ytree_1 4 to port_5 1 ;
CHANNEL channel_7 from ytree_1 5 to port_6 1 ;
CHANNEL channel_8 from ytree_1 6 to port_7 1 ;
CHANNEL channel_9 from ytree_1 7 to port_8 1 ;
CHANNEL channel_10 from ytree_1 8 to port_9 1 ;
CHANNEL channel_11 from ytree_1 9 to port_10 1 ;
END LAYER
