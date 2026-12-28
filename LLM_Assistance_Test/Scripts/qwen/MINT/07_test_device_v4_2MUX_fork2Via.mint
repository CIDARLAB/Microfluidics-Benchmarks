DEVICE test_device_v4_2MUX_fork2Via
LAYER FLOW
PORT port_1 ;
PORT port_2 ;
PORT port_3 ;
PORT port_4 ;
PORT port_5 ;
PORT port_6 ;
PORT port_7 ;
PORT port_8 ;
MUX mux_1 in=4 out=1 leafs=4 ;
MUX mux_2 in=1 out=4 leafs=4 rotation=180 ;
TAPFORK tapfork_1 width=9100 length=16800 componentSpacing=1000 ;
NODE node_1 componentSpacing=0 radius=0 ;
CHANNEL channel_1 from port_1 1 to mux_1 2 ;
CHANNEL channel_2 from port_2 1 to mux_1 3 ;
CHANNEL channel_3 from port_3 1 to mux_1 4 ;
CHANNEL channel_4 from port_4 1 to mux_1 5 ;
CHANNEL channel_mid_a from mux_1 1 to node_1 1 ;
CHANNEL channel_mid_b from node_1 1 to tapfork_1 1 ;
CHANNEL channel_mid_c from node_1 1 to mux_2 1 ;
CHANNEL channel_5 from mux_2 2 to port_5 1 ;
CHANNEL channel_6 from mux_2 3 to port_6 1 ;
CHANNEL channel_7 from mux_2 4 to port_7 1 ;
CHANNEL channel_8 from mux_2 5 to port_8 1 ;
END LAYER
LAYER CONTROL
PORT mux_1_cp1 ;
PORT mux_1_cp2 ;
PORT mux_1_cp3 ;
PORT mux_1_cp4 ;
PORT mux_2_cp1 ;
PORT mux_2_cp2 ;
PORT mux_2_cp3 ;
PORT mux_2_cp4 ;
CHANNEL mux_1_cc1 from mux_1_cp1 1 to mux_1 6 ;
CHANNEL mux_1_cc2 from mux_1_cp2 1 to mux_1 7 ;
CHANNEL mux_1_cc3 from mux_1_cp3 1 to mux_1 8 ;
CHANNEL mux_1_cc4 from mux_1_cp4 1 to mux_1 9 ;
CHANNEL mux_2_cc1 from mux_2_cp1 1 to mux_2 6 ;
CHANNEL mux_2_cc2 from mux_2_cp2 1 to mux_2 7 ;
CHANNEL mux_2_cc3 from mux_2_cp3 1 to mux_2 8 ;
CHANNEL mux_2_cc4 from mux_2_cp4 1 to mux_2 9 ;
END LAYER
