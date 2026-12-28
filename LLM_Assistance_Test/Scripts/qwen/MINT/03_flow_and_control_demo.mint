DEVICE flow_and_control_demo
LAYER FLOW
PORT inlet1 ;
PORT inlet2 ;
PORT inlet3 ;
PORT outlet ;
MIXER mixer_1 ;
CHANNEL channel_1 from inlet1 1 to mixer_1 1 ;
CHANNEL channel_2 from inlet2 1 to mixer_1 1 ;
CHANNEL channel_mixer_out from mixer_1 2 to outlet 1 ;
CHANNEL channel_inlet3_out from inlet3 1 to outlet 1 ;
END LAYER
LAYER CONTROL
# ASSUMPTION: Single control port 'c' drives both valves via separate control channels, as only one control input was specified.
PORT c ;
VALVE3D valve_1 on channel_mixer_out ;
VALVE3D valve_2 on channel_inlet3_out ;
CHANNEL cchannel_1 from c 1 to valve_1 1 ;
CHANNEL cchannel_2 from c 1 to valve_2 1 ;
END LAYER
