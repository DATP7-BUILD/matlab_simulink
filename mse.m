e= (b-a).^2;
MSE = mean(e);
RMSE = sqrt(MSE);
disp(['MSE: ', num2str(MSE)]);
disp(['RMSE: ', num2str(RMSE)]);

% b1 = data.Room_temp(1:10080);