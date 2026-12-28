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
NODE trunk_node componentSpacing=0 radius=0 ;
CHANNEL channel_1 from sample 1 to mixer_1 1 ;
CHANNEL channel_2 from mixer_1 2 to mixer_2 1 ;
CHANNEL channel_3 from mixer_2 2 to drop_1 4 ;
CHANNEL channel_4 from oil_l 1 to drop_1 3 ;
CHANNEL channel_5 from oil_r 1 to drop_1 1 ;
CHANNEL channel_6 from drop_1 2 to mixer_3 1 ;
CHANNEL channel_7 from mixer_3 2 to trunk_node 1 ;
CHANNEL out_ch_1 from trunk_node 1 to out_1 1 ;
CHANNEL out_ch_2 from trunk_node 1 to out_2 1 ;
CHANNEL out_ch_3 from trunk_node 1 to out_3 1 ;
CHANNEL out_ch_4 from trunk_node 1 to out_4 1 ;
CHANNEL out_ch_5 from trunk_node 1 to out_5 1 ;
CHANNEL out_ch_6 from trunk_node 1 to out_6 1 ;
CHANNEL out_ch_7 from trunk_node 1 to out_7 1 ;
END LAYER

LAYER CONTROL
PORT c1 ;
PORT c2 ;
PORT c3 ;
PORT c4 ;
PORT c5 ;
PORT c6 ;
PORT c7 ;
VALVE3D valve_1 on out_ch_1 ;
VALVE3D valve_2 on out_ch_2 ;
VALVE3D valve_3 on out_ch_3 ;
VALVE3D valve_4 on out_ch_4 ;
VALVE3D valve_5 on out_ch_5 ;
VALVE3D valve_6 on out_ch_6 ;
VALVE3D valve_7 on out_ch_7 ;
CHANNEL cchannel_1 from c1 1 to valve_1 1 ;
CHANNEL cchannel_2 from c2 1 to valve_2 1 ;
CHANNEL cchannel_3 from c3 1 to valve_3 1 ;
CHANNEL cchannel_4 from c4 1 to valve_4 1 ;
CHANNEL cchannel_5 from c5 1 to valve_5 1 ;
CHANNEL cchannel_6 from c6 1 to valve_6 1 ;
CHANNEL cchannel_7 from c7 1 to valve_7 1 ;
END LAYER
