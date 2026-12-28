DEVICE flow_and_control_demo

LAYER FLOW
PORT inlet1 ;
PORT inlet2 ;
PORT inlet3 ;
PORT outlet ;
MIXER mixer_1 ;
NODE node_1 componentSpacing=0 radius=0 ;
CHANNEL channel_1 from inlet1 1 to mixer_1 1 ;
CHANNEL channel_2 from inlet2 1 to mixer_1 1 ;
CHANNEL channel_3 from mixer_1 2 to node_1 1 ;
CHANNEL channel_4 from inlet3 1 to node_1 1 ;
CHANNEL channel_5 from node_1 1 to outlet 1 ;
END LAYER

LAYER CONTROL
PORT cport_1 ;
PORT cport_2 ;
VALVE3D valve_1 on channel_3 ;
VALVE3D valve_2 on channel_4 ;
CHANNEL cchannel_1 from cport_1 1 to valve_1 1 ;
CHANNEL cchannel_2 from cport_2 1 to valve_2 1 ;
END LAYER
