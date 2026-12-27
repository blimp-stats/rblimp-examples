library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex6.25.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  clusterid = 'level2id',
  timeid = 'time',
  latent = 'level2id = ymean_j xmean_j phi_j beta_j',
  model = '
    ylag_c = y_i.lag - ymean_j;
    x_c = x_i - xmean_j;
    level2.models:
    1 -> ymean_j xmean_j beta_j;
    phi_j ~ 1@phi_mean;
    ymean_j xmean_j phi_j beta_j ~~ ymean_j xmean_j phi_j beta_j;
    level1.models:
    x_i ~ 1@xmean_j;
    y_i ~ 1@ymean_j ylag_c@phi_j x_c@beta_j ylag_c*x_c;',
  simple = 'ylag_c | x_c and phi_j @ phi_mean',
  seed = 90291,
  burn = 20000,
  iter = 20000
)

output(mymodel)
simple_plot(y_i ~ ylag_c | x_c, mymodel)
jn_plot(y_i ~ ylag_c | x_c, mymodel)
