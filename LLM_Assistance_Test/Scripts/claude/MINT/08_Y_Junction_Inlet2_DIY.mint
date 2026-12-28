DEVICE Y_Junction_Inlet2_DIY

LAYER FLOW
PORT port_1 ;
YTREEINLET2 ytreeinlet2_1 width=6600 length=10000 componentSpacing=2000 blackBoxTerminal=edge ;
DIYCOMPONENT diy_1 length=8000 width=6000 depth=250 ;
CHANNEL junction from ytreeinlet2_1 1 to diy_1 4 ;
CHANNEL channel_1 from diy_1 2 to port_1 1 ;
END LAYER
