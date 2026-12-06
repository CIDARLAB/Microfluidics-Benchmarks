DEVICE test_device_v3_2MUX_fork

LAYER FLOW 

PORT port_1 ;
MUX mux_1 in=4.0 out=1.0 leafs=4.0 flowChannelWidth=600.0 controlChannelWidth=600.0 leafSpace=4000.0 width=1800.0 valveWidthY=1000.0 length=1000.0 stageSpace=6000.0 depth=250.0 componentSpacing=1000.0 ;
PORT port_2 ;
PORT port_3 ;
PORT port_4 ;
MUX mux_2 in=1.0 out=4.0 leafs=4.0 flowChannelWidth=600.0 controlChannelWidth=600.0 leafSpace=4000.0 width=1800.0 valveWidthY=1000.0 length=1000.0 stageSpace=6000.0 depth=250.0 componentSpacing=1000.0 rotation=180.0 ;
PORT port_5 ;
PORT port_6 ;
PORT port_7 ;
PORT port_8 ;
PORT port_9 ;
PORT port_10 ;
NODE node_1 componentSpacing=0.0 radius=0.0 ;

CHANNEL channel_1 from port_1 1 to mux_1 2 RoundedChannel=1 length=1000.0 minChannelLength=1000.0  ;
CHANNEL channel_2 from port_2 1 to mux_1 3 RoundedChannel=1 length=1000.0 minChannelLength=1000.0  ;
CHANNEL channel_3 from port_3 1 to mux_1 4 RoundedChannel=1 length=1000.0 minChannelLength=1000.0  ;
CHANNEL channel_4 from port_4 1 to mux_1 5 RoundedChannel=1 length=1000.0 minChannelLength=1000.0  ;
CHANNEL channel_5 from mux_1 1 to mux_2 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0  ;
CHANNEL channel_6 from mux_2 2 to port_5 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0  ;
CHANNEL channel_7 from mux_2 3 to port_6 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0  ;
CHANNEL channel_8 from mux_2 4 to port_7 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0  ;
CHANNEL channel_9 from mux_2 5 to port_8 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0  ;
CHANNEL channel_10 from mux_2 1 to node_1 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0  ;
CHANNEL channel_11 from node_1 1 to port_9 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0  ;
CHANNEL channel_12 from node_1 1 to port_10 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0  ;

 

END LAYER

LAYER CONTROL 

PORT mux_1_cp1 portRadius=1000 componentSpacing=2000.0 ;
PORT mux_1_cp2 portRadius=1000 componentSpacing=2000.0 ;
PORT mux_1_cp3 portRadius=1000 componentSpacing=2000.0 ;
PORT mux_1_cp4 portRadius=1000 componentSpacing=2000.0 ;
PORT mux_2_cp1 portRadius=1000 componentSpacing=2000.0 ;
PORT mux_2_cp2 portRadius=1000 componentSpacing=2000.0 ;
PORT mux_2_cp3 portRadius=1000 componentSpacing=2000.0 ;
PORT mux_2_cp4 portRadius=1000 componentSpacing=2000.0 ;

CHANNEL mux_1_cc1 from mux_1_cp1 4 to mux_1 6 channelWidth=600.0  ;
CHANNEL mux_1_cc2 from mux_1_cp2 2 to mux_1 7 channelWidth=600.0  ;
CHANNEL mux_1_cc3 from mux_1_cp3 4 to mux_1 8 channelWidth=600.0  ;
CHANNEL mux_1_cc4 from mux_1_cp4 2 to mux_1 9 channelWidth=600.0  ;
CHANNEL mux_2_cc1 from mux_2_cp1 4 to mux_2 6 channelWidth=600.0  ;
CHANNEL mux_2_cc2 from mux_2_cp2 2 to mux_2 7 channelWidth=600.0  ;
CHANNEL mux_2_cc3 from mux_2_cp3 4 to mux_2 8 channelWidth=600.0  ;
CHANNEL mux_2_cc4 from mux_2_cp4 2 to mux_2 9 channelWidth=600.0  ;

 

END LAYER

