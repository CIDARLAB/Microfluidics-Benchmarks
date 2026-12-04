DEVICE Device_1_Bacteria_Diagnostics

# Bacteria diagnostics chip.
# Reference: Xiong et al., Nat. Commun. 9:1743 (2018), doi 10.1038/s41467-018-04172-1,
# Fig. 1a/1b. Topology follows the project description (it takes precedence over the
# figure where they differ):
#   - port_1 and port_2 (left) both feed the left terminal of the functional unit
#     chamber_A, each through its own valve.
#   - chamber_A right terminal -> valve -> port_3.
#   - chamber_A bottom terminal -> valve -> node_split (point-node placeholder for the
#     branch) -> port_4 and port_5.
# REACTION CHAMBER terminals: 1 top, 2 right, 3 bottom, 4 left. chamber_A is fixed at
# rotation=0 so the inlets enter on the left, port_3 leaves on the right and the split
# is below, as described.
# Five FLOW ports, four valves, one control port per valve.

LAYER FLOW

PORT port_1 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT port_2 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT port_3 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT port_4 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT port_5 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
REACTION CHAMBER chamber_A componentSpacing=1000.0 width=5000.0 length=10000.0 height=250.0 cornerRadius=200.0 rotation=0.0 mirrorByX=0.0 mirrorByY=0.0 ;
NODE node_split componentSpacing=0.0 height=100.0 radius=0.0 ;

CHANNEL channel_1 from port_1 1 to chamber_A 4 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_2 from port_2 1 to chamber_A 4 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_3 from chamber_A 2 to port_3 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_4 from chamber_A 3 to node_split 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_5 from node_split 1 to port_4 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_6 from node_split 1 to port_5 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;

END LAYER

LAYER CONTROL

PORT Cport_1 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT Cport_2 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT Cport_3 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;
PORT Cport_4 componentSpacing=2000.0 portRadius=1000.0 height=1100.0 ;

VALVE3D valve_1 on channel_1 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;
VALVE3D valve_2 on channel_2 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;
VALVE3D valve_3 on channel_3 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;
VALVE3D valve_4 on channel_4 componentSpacing=1000.0 valveRadius=1200 gap=600 width=2400 length=2400 height=250 ;

CHANNEL Ctrlchannel_1 from Cport_1 1 to valve_1 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;
CHANNEL Ctrlchannel_2 from Cport_2 1 to valve_2 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;
CHANNEL Ctrlchannel_3 from Cport_3 1 to valve_3 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;
CHANNEL Ctrlchannel_4 from Cport_4 1 to valve_4 1 RoundedChannel=1 channelWidth=600 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 width=600  ;

END LAYER
