DEVICE Device_3_Droplet_Trunk_Valved_Outlets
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
MIXER mixer_3 numberOfBends=4 ;
NOZZLE DROPLET GENERATOR drop_1 rotation=90 ;
CHANNEL channel_1 from port_1 1 to mixer_1 1 ;
CHANNEL channel_2 from mixer_1 2 to mixer_2 1 ;
CHANNEL channel_3 from mixer_2 2 to drop_1 4 ;
CHANNEL channel_4 from port_2 1 to drop_1 3 ;
CHANNEL channel_5 from port_3 1 to drop_1 1 ;
CHANNEL channel_6 from drop_1 2 to mixer_3 1 ;
CHANNEL channel_7 from mixer_3 2 to port_4 1 ;
CHANNEL channel_8 from mixer_3 2 to port_5 1 ;
CHANNEL channel_9 from mixer_3 2 to port_6 1 ;
CHANNEL channel_10 from mixer_3 2 to port_7 1 ;
CHANNEL channel_11 from mixer_3 2 to port_8 1 ;
CHANNEL channel_12 from mixer_3 2 to port_9 1 ;
CHANNEL channel_13 from mixer_3 2 to port_10 1 ;
END LAYER
LAYER CONTROL
PORT cport_1 ;
PORT cport_2 ;
PORT cport_3 ;
PORT cport_4 ;
PORT cport_5 ;
PORT cport_6 ;
PORT cport_7 ;
VALVE3D valve_1 on channel_7 ;
VALVE3D valve_2 on channel_8 ;
VALVE3D valve_3 on channel_9 ;
VALVE3D valve_4 on channel_10 ;
VALVE3D valve_5 on channel_11 ;
VALVE3D valve_6 on channel_12 ;
VALVE3D valve_7 on channel_13 ;
CHANNEL cchannel_1 from cport_1 1 to valve_1 1 ;
CHANNEL cchannel_2 from cport_2 1 to valve_2 1 ;
CHANNEL cchannel_3 from cport_3 1 to valve_3 1 ;
CHANNEL cchannel_4 from cport_4 1 to valve_4 1 ;
CHANNEL cchannel_5 from cport_5 1 to valve_5 1 ;
CHANNEL cchannel_6 from cport_6 1 to valve_6 1 ;
CHANNEL cchannel_7 from cport_7 1 to valve_7 1 ;
END LAYER
