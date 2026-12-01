DEVICE Device_14_mRNA_Isolation

# mRNA purification chip of the nanoliter-scale nucleic acid processor.
# Hong J.W., Studer V., Hang G., Anderson W.F., Quake S.R. A nanoliter-scale nucleic
# acid processor with parallel architecture. Nat. Biotechnol. 22:435-439 (2004),
# doi 10.1038/nbt951, Fig. 1a.
# A horizontal channel Output - J1 - J2 - J3 - Lysing buffer in is crossed by three
# vertical channels: beads in/out at J1, cells in/out at J2, and air in / lysing
# buffer out at J3. Cells and beads are routed through the crossings, the lysate
# passes the trapped oligo-dT beads, and mRNA leaves through the output.
# Valves: the figure has 11 control lines. One valve sits on each of the 10 channel
# segments (v_trap is the bead-trapping sieve valve between J1 and J2), and an 11th
# valve v_outlet sits on channel_10 between v_output and port_output (next to the
# output port; it is declared before v_output, which TREE-PLACE uses to put it on the
# port side). The valve-to-line numbering of the figure is not reproduced. One
# control port per valve.

LAYER FLOW

PORT port_output componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT port_lysis_in componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT port_beads_in componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT port_beads_out componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT port_cells_in componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT port_cells_out componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT port_air_in componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT port_lysis_out componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
NODE node_j1 componentSpacing=0.0 height=100.0 radius=0.0 ;
NODE node_j2 componentSpacing=0.0 height=100.0 radius=0.0 ;
NODE node_j3 componentSpacing=0.0 height=100.0 radius=0.0 ;

CHANNEL channel_1 from port_lysis_in 1 to node_j3 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_2 from port_air_in 1 to node_j3 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_3 from node_j3 1 to port_lysis_out 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_4 from node_j3 1 to node_j2 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_5 from port_cells_in 1 to node_j2 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_6 from node_j2 1 to port_cells_out 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_7 from node_j2 1 to node_j1 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_8 from port_beads_in 1 to node_j1 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_9 from node_j1 1 to port_beads_out 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_10 from node_j1 1 to port_output 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;

END LAYER

LAYER CONTROL

PORT Cport_0 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT Cport_1 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT Cport_2 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT Cport_3 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT Cport_4 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT Cport_5 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT Cport_6 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT Cport_7 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT Cport_8 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT Cport_9 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT Cport_10 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;

VALVE3D v_lysis_in on channel_1 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;
VALVE3D v_air_in on channel_2 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;
VALVE3D v_lysis_out on channel_3 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;
VALVE3D v_j3_j2 on channel_4 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;
VALVE3D v_cells_in on channel_5 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;
VALVE3D v_cells_out on channel_6 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;
VALVE3D v_trap on channel_7 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;
VALVE3D v_beads_in on channel_8 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;
VALVE3D v_beads_out on channel_9 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;
VALVE3D v_outlet on channel_10 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;
VALVE3D v_output on channel_10 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;

CHANNEL Ctrlchannel_0 from Cport_0 1 to v_lysis_in 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;
CHANNEL Ctrlchannel_1 from Cport_1 1 to v_air_in 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;
CHANNEL Ctrlchannel_2 from Cport_2 1 to v_lysis_out 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;
CHANNEL Ctrlchannel_3 from Cport_3 1 to v_j3_j2 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;
CHANNEL Ctrlchannel_4 from Cport_4 1 to v_cells_in 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;
CHANNEL Ctrlchannel_5 from Cport_5 1 to v_cells_out 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;
CHANNEL Ctrlchannel_6 from Cport_6 1 to v_trap 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;
CHANNEL Ctrlchannel_7 from Cport_7 1 to v_beads_in 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;
CHANNEL Ctrlchannel_8 from Cport_8 1 to v_beads_out 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;
CHANNEL Ctrlchannel_9 from Cport_9 1 to v_output 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;
CHANNEL Ctrlchannel_10 from Cport_10 1 to v_outlet 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;

END LAYER
