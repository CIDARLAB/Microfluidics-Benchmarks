DEVICE Y_Junction_Ytree_DIY



LAYER FLOW 

PORT port_1 componentSpacing=2000.0 portRadius=1000.0 depth=1100.0 ;
YTREE ytree_1 in=2.0 out=1.0 flowChannelWidth=600.0 leafSpace=4000.0 stageSpace=4000.0 depth=250.0 componentSpacing=1000.0 mirrorByX=0.0 mirrorByY=0.0 ;
PORT port_2 componentSpacing=2000.0 portRadius=1000.0 depth=1100.0 ;
PORT port_3 componentSpacing=2000.0 portRadius=1000.0 depth=1100.0 ;
DIYCOMPONENT diycomponent_1 componentSpacing=2000.0 length=8000.0 width=6000.0 depth=250.0 cornerRadius=200.0 mirrorByX=0.0 mirrorByY=0.0 ;



CHANNEL channel_1 from port_1 1 to ytree_1 2 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_2 from port_2 1 to ytree_1 3 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_3 from ytree_1 1 to diycomponent_1 4 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_4 from diycomponent_1 2 to port_3 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;

 

END LAYER

