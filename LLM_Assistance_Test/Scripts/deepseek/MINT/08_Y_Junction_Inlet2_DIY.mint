DEVICE Y_Junction_Inlet2_DIY

LAYER FLOW
PORT port_c ;
YTREEINLET2 ytree_1 width=6600 length=10000 componentSpacing=2000 blackBoxTerminal=edge ;
DIYCOMPONENT box_1 length=8000 width=6000 depth=250 ;
CHANNEL channel_1 from ytree_1 1 to box_1 4 ;
CHANNEL channel_2 from box_1 2 to port_c 1 ;
END LAYER
