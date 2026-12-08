%{
impact_factor.m
Input: the fare increase, annual trips, annual income, amd number of riders
Decription: Calculates the impact factor of a single fare increase.
Output: the impact factor of a single fare increase
%}

function impact_single = impact_factor(fare_increase,annual_trips,annual_income,riders)

additional_income = (fare_increase .* annual_trips)./annual_income; %additional income needed (%) for fare increase

impact_single = additional_income.*riders;

end
