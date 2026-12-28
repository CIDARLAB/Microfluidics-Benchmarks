DEVICE flow_and_control_demo

# ASSUMPTION: Two independent control ports drive the two valves to implement the conditional selection from control input c.
LAYER FLOW
PORT port_1 ;
PORT port_2 ;
PORT port_3 ;
PORT port_4 ;
MIXER mixer_1 ;
CHANNEL channel_1 from port_1 1 to mixer_1 1 ;
CHANNEL channel_2 from port_2 1 to mixer_1 1 ;
CHANNEL channel_3 from mixer_1 2 to port_4 1 ;
CHANNEL channel_4 from port_3 1 to port_4 1 ;
END LAYER

LAYER CONTROL
PORT cport_1 ;
PORT cport_2 ;
VALVE3D valve_1 on channel_3 ;
VALVE3D valve_2 on channel_4 ;
CHANNEL cchannel_1 from cport_1 1 to valve_1 1 ;
CHANNEL cchannel_2 from cport_2 1 to valve_2 1 ;
END LAYER
