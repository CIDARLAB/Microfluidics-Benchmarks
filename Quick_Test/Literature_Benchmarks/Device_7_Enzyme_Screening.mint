DEVICE Device_7_Enzyme_Screening

# Droplet-based enzyme screening chip (simplified).
# Reference: Zhang et al., Transducers 2017 (papers/device7_Zhang_Transducers2017.pdf).
# Topology follows the project description (it takes precedence over the paper):
#   - One nozzle droplet generator. Its two side (oil) terminals each go to their own
#     oil port; its top (aqueous) terminal is fed from port_in through two mixers in
#     series; its bottom (droplet) terminal goes to one mixer, mixer_out.
#   - A main trunk runs from mixer_out to the farthest outlet port_out_7:
#     mixer_out -> node_1 -> node_2 -> ... -> node_6 -> port_out_7. The last trunk
#     segment (node_6 -> port_out_7) carries valve_trunk_end next to port_out_7.
#   - The six trunk nodes are point-node placeholders; node_k branches off to its own
#     outlet port_out_k (k = 1..6) through valve_k. Outlet ports are independent: each
#     connects only to its own branch (7 valves, one control port each).
# NOZZLE DROPLET GENERATOR terminals: 4 aqueous, 2 droplets, 1 and 3 oil.
# droplet_gen is fixed at rotation=90 (3DuF, clockwise): aqueous 4 on top, droplets 2 at
# the bottom, oil 3 on the left and oil 1 on the right.

LAYER FLOW

PORT port_in componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT port_oil_1 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT port_oil_2 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT port_out_1 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT port_out_2 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT port_out_3 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT port_out_4 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT port_out_5 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT port_out_6 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT port_out_7 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
MIXER mixer_in_1 componentSpacing=1000.0 channelWidth=600.0 bendSpacing=1400.0 numberOfBends=4.0 bendLength=2000.0 height=250.0 mirrorByX=0.0 mirrorByY=0.0 edgeBend1=300.0 edgeBend2=300.0 ;
MIXER mixer_in_2 componentSpacing=1000.0 channelWidth=600.0 bendSpacing=1400.0 numberOfBends=4.0 bendLength=2000.0 height=250.0 mirrorByX=0.0 mirrorByY=0.0 edgeBend1=300.0 edgeBend2=300.0 ;
NOZZLE DROPLET GENERATOR droplet_gen componentSpacing=1000.0 orificeSize=200.0 orificeLength=400.0 oilInputWidth=800.0 waterInputWidth=600.0 outputWidth=600.0 outputLength=600.0 height=250.0 rotation=90.0 mirrorByX=0.0 mirrorByY=0.0 ;
MIXER mixer_out componentSpacing=1000.0 channelWidth=600.0 bendSpacing=1400.0 numberOfBends=4.0 bendLength=2000.0 height=250.0 mirrorByX=0.0 mirrorByY=0.0 edgeBend1=300.0 edgeBend2=300.0 ;
NODE node_1 componentSpacing=0.0 height=100.0 radius=0.0 ;
NODE node_2 componentSpacing=0.0 height=100.0 radius=0.0 ;
NODE node_3 componentSpacing=0.0 height=100.0 radius=0.0 ;
NODE node_4 componentSpacing=0.0 height=100.0 radius=0.0 ;
NODE node_5 componentSpacing=0.0 height=100.0 radius=0.0 ;
NODE node_6 componentSpacing=0.0 height=100.0 radius=0.0 ;

CHANNEL channel_in_1 from port_in 1 to mixer_in_1 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_in_2 from mixer_in_1 2 to mixer_in_2 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_in_3 from mixer_in_2 2 to droplet_gen 4 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_oil_1 from port_oil_1 1 to droplet_gen 3 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_oil_2 from port_oil_2 1 to droplet_gen 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_drop from droplet_gen 2 to mixer_out 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_trunk_0 from mixer_out 2 to node_1 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_trunk_1 from node_1 1 to node_2 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_trunk_2 from node_2 1 to node_3 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_trunk_3 from node_3 1 to node_4 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_trunk_4 from node_4 1 to node_5 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_trunk_5 from node_5 1 to node_6 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_trunk_6 from node_6 1 to port_out_7 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_out_1 from node_1 1 to port_out_1 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_out_2 from node_2 1 to port_out_2 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_out_3 from node_3 1 to port_out_3 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_out_4 from node_4 1 to port_out_4 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_out_5 from node_5 1 to port_out_5 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_out_6 from node_6 1 to port_out_6 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;

END LAYER

LAYER CONTROL

PORT Cport_1 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT Cport_2 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT Cport_3 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT Cport_4 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT Cport_5 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT Cport_6 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT Cport_7 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;

VALVE3D valve_1 on channel_out_1 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;
VALVE3D valve_2 on channel_out_2 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;
VALVE3D valve_3 on channel_out_3 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;
VALVE3D valve_4 on channel_out_4 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;
VALVE3D valve_5 on channel_out_5 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;
VALVE3D valve_6 on channel_out_6 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;
VALVE3D valve_trunk_end on channel_trunk_6 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;

CHANNEL Ctrlchannel_1 from Cport_1 1 to valve_1 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;
CHANNEL Ctrlchannel_2 from Cport_2 1 to valve_2 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;
CHANNEL Ctrlchannel_3 from Cport_3 1 to valve_3 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;
CHANNEL Ctrlchannel_4 from Cport_4 1 to valve_4 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;
CHANNEL Ctrlchannel_5 from Cport_5 1 to valve_5 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;
CHANNEL Ctrlchannel_6 from Cport_6 1 to valve_6 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;
CHANNEL Ctrlchannel_7 from Cport_7 1 to valve_trunk_end 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;

END LAYER
