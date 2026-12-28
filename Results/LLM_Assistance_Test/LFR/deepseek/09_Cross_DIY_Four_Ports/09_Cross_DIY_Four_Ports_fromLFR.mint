DEVICE Cross_DIY_Four_Ports



LAYER FLOW 

CROSSARMSERPENTINE crossarmserpentine_1 width=31000.0 length=5000.0 componentSpacing=26700.0 blackBoxTerminal=port ;
CROSSJUNCTION crossjunction_1 width=4000.0 length=4000.0 componentSpacing=2000.0 blackBoxJunction=1.0 ;
CROSSARMCHAMBER crossarmchamber_1 width=7000.0 length=2000.0 componentSpacing=2700.0 blackBoxTerminal=port ;
CROSSARMCHAMBER crossarmchamber_2 width=7000.0 length=2000.0 componentSpacing=2700.0 blackBoxTerminal=port ;
CROSSARMFILTER crossarmfilter_1 width=15000.0 length=7000.0 componentSpacing=10700.0 blackBoxTerminal=port ;



CHANNEL channel_1 from crossarmserpentine_1 1 to crossjunction_1 4 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_2 from crossjunction_1 1 to crossarmchamber_1 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_3 from crossjunction_1 3 to crossarmchamber_2 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;
CHANNEL channel_4 from crossjunction_1 2 to crossarmfilter_1 1 RoundedChannel=1 length=1000.0 minChannelLength=1000.0 connectionSpacing=1000 channelWidth=600 width=600  ;

 

END LAYER

