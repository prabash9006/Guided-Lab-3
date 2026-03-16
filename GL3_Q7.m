% Question 7
%for Questions 7 and 8 that uses cubic_spline.m function and the seasonal 
% leaf data idea from the Feeny (1970) study about oak leaves and caterpillar feeding.

% Example seasonal data (day vs protein content trend idea)

x = [1 15 30 45 60 75 90];     % days in the season
y = [30 28 25 22 20 18 17];    % example protein content values

% generate many points for smooth spline
xfine = linspace(min(x),max(x),200);
yfine = zeros(size(xfine));

for i = 1:length(xfine)
    yfine(i) = cubic_spline(x,y,xfine(i));
end

figure
plot(xfine,yfine,'b','LineWidth',1.5)
hold on
plot(x,y,'ro','MarkerSize',8,'LineWidth',1.5)
xlabel('Day of Season')
ylabel('Leaf Protein Content')
title('Question 7: Cubic Spline Interpolation')
legend('Spline Curve','Original Data')
grid on