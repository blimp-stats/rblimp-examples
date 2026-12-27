library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/MCNEISH_ETAL_2024_BINARY.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  ordinal = 'y_i',
  clusterid = 'level2id',
  timeid = 'time',
  latent = 'level2id = ymean_j phi_j',
  model = '
    ylag_c = y_i.lag - ymean_j;
    level2.models:
    1 -> ymean_j phi_j;
    ymean_j ~~ phi_j;
    level1.models:
    y_i ~ 1@ymean_j ylag_c@phi_j;',
  simple = 'ylag_c | phi_j@quantile',
  seed = 90291,
  burn = 100000,
  iter = 100000
)

output(mymodel)
simple_plot(y_i ~ ylag_c | phi_j, mymodel)
