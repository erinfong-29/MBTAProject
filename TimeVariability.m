%{
TimeVariability.m
Author: Erin Fong
Date: 2/5/2026
Decription: Simulates the time variability when taking the bus, car, or
train and calculates the average trip time for each.
%}

bus_wait = randi(5,[1000,1]); %wait up to 5 minutes
bus96 = 13 + randi(10,[1000,1]); %bus ride takes 14-23 minutes
bus_transfer = 6 + randi(6,[1000,1]); %transfer takes 7-12 minutes
bus1 = 6 + randi(10,[1000,1]); %bus ride takes 7-16 minutes
bus_trip = bus_wait + bus96 + bus_transfer + bus1;

Davis_walk = 18 + randn([1000,1]); %walk 13-23 minutes
train_wait = 4 + randi(10,[1000,1]); %wait 5-14 minutes
redline = 6 + randi(14,[1000,1]); %ride train 7-20 minutes
train_walk = 14 + randn([1000,1]); %walk 9-19 minutes
train_trip = Davis_walk + train_wait + redline + train_walk;

car_walk = 4 + randi(5,[1000,1]); %walk 5-9 minutes
drive = 14 + randi(11,[1000,1]); %drive 15-25 minutes
park_walk = 5 + randi(5,[1000,1]); %park and walk 6-10 minutes
car_trip = car_walk + drive + park_walk;

bus = figure(Name="Bus Trip Time");
histogram(bus_trip)
title("Bus Trip Time")
xlabel("Time (min)")
ylabel("# Trips")
AVGbus = mean(bus_trip)

train = figure(Name="Train Trip Time");
histogram(train_trip)
title("Train Trip Time")
xlabel("Time (min)")
ylabel("# Trips")
AVGtrain = mean(train_trip)

car = figure(Name="Car Trip Time");
histogram(car_trip)
title("Car Trip Time")
xlabel("Time (min)")
ylabel("# Trips")
AVGcar = mean(car_trip)
