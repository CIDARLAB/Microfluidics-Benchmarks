DEVICE Device_12_AST_Droplet_Library

# Droplet library generator for antibiotic susceptibility testing.
# Postek W., Garstecki P. Droplet Microfluidics for High-Throughput Analysis of
# Antibiotic Susceptibility in Bacterial Cells and Populations.
# Acc. Chem. Res. 55(5):605-615 (2022), doi 10.1021/acs.accounts.1c00729, Scheme 1
# (reproduced there from Churski et al., Lab Chip 2012). Transcribed from the
# 3DuF redraw image.png: large dots are PORTs, the small in-line dots are VIAs.
# Four identical sample units. In each unit, a sample is loaded through the small
# in-line hole via_i ("deposit samples" in Scheme 1) and stored in the channel
# downstream of it; oil from port_push_i then drives it to node_unit_i, where oil
# from port_oil_i joins. The four units converge at node_center, the droplets
# pass a short serpentine (mixer_1) and leave through port_out for off-chip
# incubation and detection.
# Flow layer only: the paper switches the oil lines with off-chip valves.

LAYER FLOW

PORT port_push_1 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
VIA via_1 componentSpacing=2000.0 radius=400.0 mirrorByX=0.0 mirrorByY=0.0 portRadius=400.0 depth=1100.0 ;
PORT port_oil_1 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
NODE node_unit_1 componentSpacing=0.0 height=100.0 radius=0.0 ;
PORT port_push_2 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
VIA via_2 componentSpacing=2000.0 radius=400.0 mirrorByX=0.0 mirrorByY=0.0 portRadius=400.0 depth=1100.0 ;
PORT port_oil_2 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
NODE node_unit_2 componentSpacing=0.0 height=100.0 radius=0.0 ;
PORT port_push_3 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
VIA via_3 componentSpacing=2000.0 radius=400.0 mirrorByX=0.0 mirrorByY=0.0 portRadius=400.0 depth=1100.0 ;
PORT port_oil_3 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
NODE node_unit_3 componentSpacing=0.0 height=100.0 radius=0.0 ;
PORT port_push_4 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
VIA via_4 componentSpacing=2000.0 radius=400.0 mirrorByX=0.0 mirrorByY=0.0 portRadius=400.0 depth=1100.0 ;
PORT port_oil_4 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
NODE node_unit_4 componentSpacing=0.0 height=100.0 radius=0.0 ;
NODE node_center componentSpacing=0.0 height=100.0 radius=0.0 ;
MIXER mixer_1 componentSpacing=1000.0 channelWidth=600.0 bendSpacing=1400.0 numberOfBends=4.0 bendLength=2000.0 height=250.0 mirrorByX=0.0 mirrorByY=0.0 edgeBend1=300.0 edgeBend2=300.0 ;
PORT port_out componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;

CHANNEL channel_1 from port_push_1 1 to via_1 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_2 from via_1 1 to node_unit_1 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_3 from port_oil_1 1 to node_unit_1 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_4 from node_unit_1 1 to node_center 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_5 from port_push_2 1 to via_2 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_6 from via_2 1 to node_unit_2 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_7 from port_oil_2 1 to node_unit_2 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_8 from node_unit_2 1 to node_center 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_9 from port_push_3 1 to via_3 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_10 from via_3 1 to node_unit_3 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_11 from port_oil_3 1 to node_unit_3 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_12 from node_unit_3 1 to node_center 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_13 from port_push_4 1 to via_4 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_14 from via_4 1 to node_unit_4 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_15 from port_oil_4 1 to node_unit_4 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_16 from node_unit_4 1 to node_center 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_17 from node_center 1 to mixer_1 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_18 from mixer_1 2 to port_out 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;

END LAYER
