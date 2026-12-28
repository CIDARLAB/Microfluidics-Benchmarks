DEVICE Device_2_Mixer_Junction_Two_Chambers

LAYER FLOW
PORT port_1 ;
PORT port_2 ;
PORT port_3 ;
PORT port_4 ;
PORT port_5 ;
MIXER mixer_1 ;
NODE node_1 componentSpacing=0 radius=0 ;
DIYCOMPONENT chamber_1 length=8000 width=6000 depth=250 ;
DIYCOMPONENT chamber_2 length=8000 width=6000 depth=250 ;
CHANNEL channel_1 from port_1 1 to mixer_1 1 ;
CHANNEL channel_2 from mixer_1 2 to node_1 1 ;
CHANNEL channel_3 from port_2 1 to node_1 1 ;
CHANNEL channel_4 from node_1 1 to chamber_1 3 ;
CHANNEL channel_5 from node_1 1 to chamber_2 3 ;
CHANNEL channel_6 from chamber_1 1 to port_3 1 ;
CHANNEL channel_7 from chamber_1 1 to port_4 1 ;
CHANNEL channel_8 from chamber_2 1 to port_5 1 ;
END LAYER
