x = [0 6 10 13 17 20 28];

y_young  = [7 18 45 40 32 30.5 30];
y_mature = [7 16 19 15 12 10.5 10];

xstar = 3;

% Part (a): estimate at 3 days using your natural spline
young_nat  = cubic_spline(x,y_young,xstar)
mature_nat = cubic_spline(x,y_mature,xstar)

%What do you notice?
%The estimates are noticeably different, especially for the young leaves data.
%Near the left endpoint, spline estimates can change a lot depending on the boundary condition.

% Compare with MATLAB's built-in spline() (not-a-knot)
young_builtin  = spline(x,y_young,xstar)
mature_builtin = spline(x,y_mature,xstar)

%b)Using the natural cubic spline interpolation, the estimated maximum mean
% larval weight for larvae fed on young leaves is approximately 45.72 mg, 
% which occurs at about 10.62 days after birth. Therefore, the largest mean weight
% for larvae fed on young leaves occurs after 10 days.

%For larvae fed on mature leaves, the estimated maximum mean larval weight is
% approximately 19.18 mg, occurring at about 9.36 days after birth. Thus,
%the largest mean weight for larvae fed on mature leaves occurs before 10 days.