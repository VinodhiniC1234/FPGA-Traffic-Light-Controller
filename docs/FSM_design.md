# Traffic Light Controller FSM


## States

S0:
North South Green
East West Red


S1:
North South Yellow
East West Red


S2:
North South Red
East West Green


S3:
North South Red
East West Yellow



## State Transition


S0 → S1 → S2 → S3 → S0



## Output Table


|State|NS|EW|
|-|-|-|
|S0|GREEN|RED|
|S1|YELLOW|RED|
|S2|RED|GREEN|
|S3|RED|YELLOW|