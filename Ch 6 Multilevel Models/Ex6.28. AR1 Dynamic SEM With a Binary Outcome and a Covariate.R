library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/MCNEISH_ETAL_2024_COVARIATE.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  ordinal = 'y_i',
  clusterid = 'level2id',
  timeid = 'time',
  latent = 'level2id = ymean_j xmean_j phi_j beta_j',
  model = '
    ylag_c = y_i.lag - ymean_j;
    x_c = x_i - xmean_j;
    level2.models:
    1 -> xmean_j phi_j beta_j;
    ymean_j ~ 1 xmean_j;
    ymean_j phi_j beta_j ~~ ymean_j phi_j beta_j;
    level1.models:
    x_i ~ 1@xmean_j;
    y_i ~ 1@ymean_j ylag_c@phi_j x_c@beta_j;',
  simple = 'ylag_c | phi_j@quantile; x_c | beta_j@quantile',
  seed = 90291,
  burn = 50000,
  iter = 50000
)

output(mymodel)
posterior_plot(mymodel)
simple_plot(y_i ~ ylag_c | phi_j, mymodel)
simple_plot(y_i ~ x_c | beta_j, mymodel)
