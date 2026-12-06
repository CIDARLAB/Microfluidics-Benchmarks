DEVICE Y_Junction_Node_DIY



LAYER FLOW 

PORT port_1 ;
PORT port_2 ;
PORT port_3 ;
NODE node_1 componentSpacing=0.0 radius=0.0 ;
DIYCOMPONENT diycomponent_1 height=250.0 componentSpacing=2000.0 length=8000.0 width=6000.0 depth=250.0 ;



CHANNEL channel_1 from port_1 1 to node_1 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0  ;
CHANNEL channel_2 from port_2 1 to node_1 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0  ;
CHANNEL channel_3 from diycomponent_1 2 to port_3 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0  ;
CHANNEL channel_4 from node_1 1 to diycomponent_1 4 RoundedChannel=1 length=1000.0 minChannelLength=1000.0  ;

 

END LAYER

