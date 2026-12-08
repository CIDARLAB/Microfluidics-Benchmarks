DEVICE Cross_DIY_Four_Ports

LAYER FLOW

DIYCOMPONENT diycomponent_1 length=8000.0 width=8000.0 height=250.0 depth=250.0 componentSpacing=2000.0 ;
PORT port_1 componentSpacing=17900.0 portRadius=1000.0 height=1100.0 ;
PORT port_2 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT port_3 componentSpacing=7300.0 portRadius=1000.0 height=1100.0 ;
PORT port_4 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;

CHANNEL channel_1 from port_1 1 to diycomponent_1 4 RoundedChannel=1 length=21200.0 minChannelLength=21200.0 ;
CHANNEL channel_2 from diycomponent_1 1 to port_2 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 ;
CHANNEL channel_3 from diycomponent_1 2 to port_3 1 RoundedChannel=1 length=10600.0 minChannelLength=10600.0 ;
CHANNEL channel_4 from diycomponent_1 3 to port_4 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 ;

END LAYER
