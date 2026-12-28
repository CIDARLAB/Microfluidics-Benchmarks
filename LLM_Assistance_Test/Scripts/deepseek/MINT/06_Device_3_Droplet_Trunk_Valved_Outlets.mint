DEVICE Device_3_Droplet_Trunk_Valved_Outlets

LAYER FLOW
PORT sample ;
PORT oil_l ;
PORT oil_r ;
PORT out_1 ;
PORT out_2 ;
PORT out_3 ;
PORT out_4 ;
PORT out_5 ;
PORT out_6 ;
PORT out_7 ;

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

CHANNEL channel_1 from sample 1 to mixer_1 1 ;
CHANNEL channel_2 from mixer_1 2 to mixer_2 1 ;
CHANNEL channel_3 from mixer_2 2 to drop_1 4 ;
CHANNEL channel_4 from oil_l 1 to drop_1 3 ;
CHANNEL channel_5 from oil_r 1 to drop_1 1 ;
CHANNEL channel_6 from drop_1 2 to mixer_3 1 ;

CHANNEL channel_trunk_1 from mixer_3 2 to node_1 1 ;
CHANNEL channel_trunk_2 from node_1 1 to node_2 1 ;
CHANNEL channel_trunk_3 from node_2 1 to node_3 1 ;
CHANNEL channel_trunk_4 from node_3 1 to node_4 1 ;
CHANNEL channel_trunk_5 from node_4 1 to node_5 1 ;
CHANNEL channel_trunk_6 from node_5 1 to node_6 1 ;
CHANNEL channel_trunk_7 from node_6 1 to out_7 1 ;

CHANNEL channel_out_1 from node_1 1 to out_1 1 ;
CHANNEL channel_out_2 from node_2 1 to out_2 1 ;
CHANNEL channel_out_3 from node_3 1 to out_3 1 ;
CHANNEL channel_out_4 from node_4 1 to out_4 1 ;
CHANNEL channel_out_5 from node_5 1 to out_5 1 ;
CHANNEL channel_out_6 from node_6 1 to out_6 1 ;
END LAYER

LAYER CONTROL
PORT c1 ;
PORT c2 ;
PORT c3 ;
PORT c4 ;
PORT c5 ;
PORT c6 ;
PORT c7 ;

VALVE3D valve_1 on channel_out_1 ;
VALVE3D valve_2 on channel_out_2 ;
VALVE3D valve_3 on channel_out_3 ;
VALVE3D valve_4 on channel_out_4 ;
VALVE3D valve_5 on channel_out_5 ;
VALVE3D valve_6 on channel_out_6 ;
VALVE3D valve_7 on channel_trunk_7 ;

CHANNEL cchannel_1 from c1 1 to valve_1 1 ;
CHANNEL cchannel_2 from c2 1 to valve_2 1 ;
CHANNEL cchannel_3 from c3 1 to valve_3 1 ;
CHANNEL cchannel_4 from c4 1 to valve_4 1 ;
CHANNEL cchannel_5 from c5 1 to valve_5 1 ;
CHANNEL cchannel_6 from c6 1 to valve_6 1 ;
CHANNEL cchannel_7 from c7 1 to valve_7 1 ;
END LAYER
