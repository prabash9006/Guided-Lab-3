% Question 8

x = [1 15 30 45 60 75 90];
y = [30 28 25 22 20 18 17];

% use every other point
x2 = x(1:2:end);
y2 = y(1:2:end);

xfine = linspace(min(x2),max(x2),200);
yfine = zeros(size(xfine));

for i = 1:length(xfine)
    yfine(i) = cubic_spline(x2,y2,xfine(i));
end

figure
plot(xfine,yfine,'b','LineWidth',1.5)
hold on
plot(x,y,'ro','MarkerSize',8)
plot(x2,y2,'ks','MarkerSize',8,'LineWidth',1.5)

xlabel('Day of Season')
ylabel('Leaf Protein Content')
title('Question 8: Using Fewer Data Points')
legend('Spline (reduced data)','Original data','Points used')
grid on