DEVICE Y_Junction_Inlet2_DIY



LAYER FLOW 

PORT port_1 componentSpacing=2000.0 portRadius=1000.0 depth=1100.0 ;
YTREEINLET2 ytreeinlet2_1 width=6600.0 length=10000.0 componentSpacing=2000.0 blackBoxTerminal=edge ;
DIYCOMPONENT diycomponent_1 componentSpacing=2000.0 length=8000.0 width=6000.0 depth=250.0 cornerRadius=200.0 mirrorByX=0.0 mirrorByY=0.0 ;



CHANNEL channel_1 from diycomponent_1 2 to port_1 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_2 from ytreeinlet2_1 1 to diycomponent_1 4 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;

 

END LAYER

