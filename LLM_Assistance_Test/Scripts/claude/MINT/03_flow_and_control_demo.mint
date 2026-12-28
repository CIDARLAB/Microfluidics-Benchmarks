DEVICE flow_and_control_demo

LAYER FLOW
# port_1 = inlet1, port_2 = inlet2, port_3 = inlet3, port_4 = outlet
PORT port_1 ;
PORT port_2 ;
PORT port_3 ;
PORT port_4 ;
MIXER mixer_1 ;
NODE node_1 componentSpacing=0 radius=0 ;
CHANNEL channel_1 from port_1 1 to mixer_1 1 ;
CHANNEL channel_2 from port_2 1 to mixer_1 1 ;
CHANNEL channel_3 from mixer_1 2 to node_1 1 ;
CHANNEL channel_4 from port_3 1 to node_1 1 ;
CHANNEL channel_5 from node_1 1 to port_4 1 ;
END LAYER

LAYER CONTROL
# ASSUMPTION: the single logical input c needs two control ports (one per valve), driven in complement off-chip.
# ASSUMPTION: valves are normally open and close when pressurized.
# ASSUMPTION: c=1 -> cport_1 vented, cport_2 pressurized (outlet receives mixer output).
# ASSUMPTION: c=0 -> cport_1 pressurized, cport_2 vented (outlet receives inlet3).
PORT cport_1 ;
PORT cport_2 ;
VALVE3D valve_1 on channel_3 ;
VALVE3D valve_2 on channel_4 ;
CHANNEL cchannel_1 from cport_1 1 to valve_1 1 ;
CHANNEL cchannel_2 from cport_2 1 to valve_2 1 ;
END LAYER
