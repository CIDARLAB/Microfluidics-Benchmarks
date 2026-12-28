DEVICE Device_3_Droplet_Trunk_Valved_Outlets

# ASSUMPTION: port_1=sample, port_2=oil_l, port_3=oil_r, port_4..port_10=out_1..out_7, cport_1..cport_7=c1..c7
# ASSUMPTION: ck=1 is the actuation state that opens valve_k (the drive hardware sets the pressure or vacuum polarity)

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
MIXER mixer_1 numberOfBends=4 ;
MIXER mixer_2 numberOfBends=4 ;
NOZZLE DROPLET GENERATOR drop_1 rotation=90 ;
MIXER mixer_3 numberOfBends=4 ;
NODE node_1 componentSpacing=0 radius=0 ;
NODE node_2 componentSpacing=0 radius=0 ;
NODE node_3 componentSpacing=0 radius=0 ;
NODE node_4 componentSpacing=0 radius=0 ;
NODE node_5 componentSpacing=0 radius=0 ;
NODE node_6 componentSpacing=0 radius=0 ;

CHANNEL channel_1 from port_1 1 to mixer_1 1 ;
CHANNEL channel_2 from mixer_1 2 to mixer_2 1 ;
CHANNEL channel_3 from mixer_2 2 to drop_1 4 ;
CHANNEL channel_4 from port_2 1 to drop_1 3 ;
CHANNEL channel_5 from port_3 1 to drop_1 1 ;
CHANNEL channel_6 from drop_1 2 to mixer_3 1 ;

CHANNEL channel_7 from mixer_3 2 to node_1 1 ;
CHANNEL channel_8 from node_1 1 to node_2 1 ;
CHANNEL channel_9 from node_2 1 to node_3 1 ;
CHANNEL channel_10 from node_3 1 to node_4 1 ;
CHANNEL channel_11 from node_4 1 to node_5 1 ;
CHANNEL channel_12 from node_5 1 to node_6 1 ;

CHANNEL channel_13 from node_1 1 to port_4 1 ;
CHANNEL channel_14 from node_2 1 to port_5 1 ;
CHANNEL channel_15 from node_3 1 to port_6 1 ;
CHANNEL channel_16 from node_4 1 to port_7 1 ;
CHANNEL channel_17 from node_5 1 to port_8 1 ;
CHANNEL channel_18 from node_6 1 to port_9 1 ;
CHANNEL channel_19 from node_6 1 to port_10 1 ;
END LAYER

LAYER CONTROL
PORT cport_1 ;
PORT cport_2 ;
PORT cport_3 ;
PORT cport_4 ;
PORT cport_5 ;
PORT cport_6 ;
PORT cport_7 ;
VALVE3D valve_1 on channel_13 ;
VALVE3D valve_2 on channel_14 ;
VALVE3D valve_3 on channel_15 ;
VALVE3D valve_4 on channel_16 ;
VALVE3D valve_5 on channel_17 ;
VALVE3D valve_6 on channel_18 ;
VALVE3D valve_7 on channel_19 ;
CHANNEL cchannel_1 from cport_1 1 to valve_1 1 ;
CHANNEL cchannel_2 from cport_2 1 to valve_2 1 ;
CHANNEL cchannel_3 from cport_3 1 to valve_3 1 ;
CHANNEL cchannel_4 from cport_4 1 to valve_4 1 ;
CHANNEL cchannel_5 from cport_5 1 to valve_5 1 ;
CHANNEL cchannel_6 from cport_6 1 to valve_6 1 ;
CHANNEL cchannel_7 from cport_7 1 to valve_7 1 ;
END LAYER
