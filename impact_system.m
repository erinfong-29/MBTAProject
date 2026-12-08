%{
impact_system.m
Author: Erin Fong
Date: 2/3/2026
Decription: Calculates the system-wide impact factor
%}

notLI = [99573.97,113039.05,137413.89]; %income of not low income riders
LI = [22572.20,24385.86,27413.56]; %income of low income riders

notLIriders = [84680,242720,54870]; % # not low income riders
LIriders = [61320,85280,4130]; % # low income riders

fare_increaseLI = [2.2,2.9,8.5];
fare_increasenotLI = [2.2,2.9,8.5];

annual_trips = 260*2*1.5; %week days * trips per day * # working adults

impact_LI = sum(impact_factor(fare_increaseLI,annual_trips,LI,LIriders)); %sum of impact factors for low income riders
impact_notLI = sum(impact_factor(fare_increasenotLI,annual_trips,notLI,notLIriders)); %sum of impact factors for not low income riders

impact_overall = impact_LI/impact_notLI; %impact factor for the system

disp("The overall impact is " + impact_overall)
