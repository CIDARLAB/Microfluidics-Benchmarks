DEVICE multi_mixer

LAYER FLOW
# ASSUMPTION: port_1 is in_a, port_2 is in_b, and port_3 is out_1.
PORT port_1 ;
PORT port_2 ;
PORT port_3 ;
MIXER mixer_1 numberOfBends=1 ;
MIXER mixer_2 numberOfBends=1 ;
MIXER mixer_3 numberOfBends=1 ;
CHANNEL channel_1 from port_1 1 to mixer_1 1 ;
CHANNEL channel_2 from port_2 1 to mixer_1 1 ;
CHANNEL channel_3 from mixer_1 2 to mixer_2 1 ;
CHANNEL channel_4 from mixer_2 2 to mixer_3 1 ;
CHANNEL channel_5 from mixer_3 2 to port_3 1 ;
END LAYER
