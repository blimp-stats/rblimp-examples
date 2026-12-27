library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/MCNEISH_ETAL_2024_COVARIATE.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  ordinal = 'y_i',
  clusterid = 'level2id',
  timeid = 'time',
  latent = 'level2id = ymean_j phi_j',
  model = '
    day = time - 1;
    lag_yhat = ymean_j + (time - 2)*b_day;
    lag_yres = ifelse(time <= 1, 0, y_i.lag - lag_yhat);
    level2.models:
    1 -> ymean_j phi_j;
    ymean_j ~~ phi_j;
    level1.models:
    y_i ~ 1@ymean_j lag_yres@phi_j day@b_day;',
  simple = 'lag_yres | phi_j@quantile',
  seed = 90291,
  burn = 75000,
  iter = 75000
)

output(mymodel)
posterior_plot(mymodel)
simple_plot(y_i ~ lag_yres | phi_j, mymodel)
