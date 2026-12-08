%{
Elasticity.m
Author: Erin Fong
Date: 2/6/2026
Decription: Graphs revenue increase, ridership change, and additional
income of public transportation given elasticity and new fares.
%}

bus_I = [];
bus_fare = [];
bus_change = [];
sub_I = [];
sub_fare = [];
sub_change = [];
sub_addLI = [];
sub_addnotLI = [];
sub_fchange = [];
com_I = [];
com_fare = [];
com_change = [];

%New fares and increase in revenue for buses
for F_new = 1.7:0.1:2.7 %Bus
    E = -0.25;
    F_old = 1.7;
    R_old = 100; %in $1 millions
    R_new = R_old * (F_old*(E-1) - F_new*(E+1)) / (F_new*(E-1) - F_old*(E+1)); %New ridership
    Rev = R_new*F_new; %New revenue
    I = Rev - (R_old*F_old); %Increase in revenue
    R_change = R_new - R_old; %Ridership change
    bus_change = [bus_change,R_change];
    bus_I = [bus_I,I];
    bus_fare = [bus_fare,F_new];
end

%New fares and increase in revenue for subway
for F_new = 2.4:0.1:3.4 %Subway
    LI = 24000;
    notLI = 113000;
    E = -0.3;
    F_old = 2.4;
    R_old = 200; %in $ millions
    R_new = R_old * (F_old*(E-1) - F_new*(E+1)) / (F_new*(E-1) - F_old*(E+1)); %New ridership
    Rev = R_new*F_new; %New revenue
    I = Rev - (R_old*F_old); %Increase in revenue
    R_change = R_new - R_old; %Ridership change
    LI_add = F_new * 780 / LI; %additional income (%) low income
    notLI_add = F_new * 780 / notLI; %additional income (%) not low income
    F_change = F_new - F_old;
    sub_fchange = [sub_fchange,F_change];
    sub_addLI = [sub_addLI, LI_add];
    sub_addnotLI = [sub_addnotLI,notLI_add];
    sub_change = [sub_change,R_change];
    sub_I = [sub_I,I];
    sub_fare = [sub_fare,F_new];
end

%New fares and increase in revenue for commuter rail
for F_new = 8:0.1:9 %Commuter Rail
    E = -0.2;
    F_old = 8;
    R_old = 30; %in $ millions
    R_new = R_old * (F_old*(E-1) - F_new*(E+1)) / (F_new*(E-1) - F_old*(E+1)); %New ridership
    Rev = R_new*F_new; %New revenue
    I = Rev - (R_old*F_old); %Increase in revenue
    R_change = R_new - R_old; %Ridership change
    com_change = [com_change,R_change];
    com_I = [com_I,I];
    com_fare = [com_fare,F_new];
end

Rev_Increase = figure(Name="Revenue Increase");
plot(bus_fare,bus_I,"b","LineWidth",2)
hold on
plot(sub_fare,sub_I,"g","LineWidth",2)
hold on
plot(com_fare,com_I,"r","LineWidth",2)
hold off

legend("Bus", "Subway", "Commuter Rail")
ylabel("Increase in Revenue ($ million)")
xlabel("Fare ($)")

Ridership_Change = figure(Name="Ridership Change");
plot(bus_fare,bus_change,"b","LineWidth",2)
hold on
plot(sub_fare,sub_change,"g","LineWidth",2)
hold on
plot(com_fare,com_change,"r","LineWidth",2)
hold off

legend("Bus", "Subway", "Commuter Rail")
ylabel("Ridership Change")
xlabel("Fare ($)")

Additional_Income = figure(Name="Additional Income");
plot(sub_fchange,sub_addLI,"b","LineWidth",2);
hold on
plot(sub_fchange,sub_addnotLI,"g","LineWidth",2);
hold off

legend("low income", "not low income")
ylabel("Additional Income (%)")
xlabel("Fare change ($)")
