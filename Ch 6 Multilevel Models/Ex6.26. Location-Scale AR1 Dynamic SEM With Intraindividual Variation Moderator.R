library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex6.26.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  clusterid = 'level2id',
  timeid = 'time',
  latent = 'level2id = ymean_j xmean_j phi_j beta_j logvar_yj logvar_xj',
  model = '
    ylag_c = y_i.lag - ymean_j;
    x_c = x_i - xmean_j;
    logvar_xc = logvar_xj - logvar_xmean;
    level2.models:
    logvar_xj ~ 1@logvar_xmean;
    1 -> ymean_j xmean_j phi_j logvar_yj;
    ymean_j xmean_j phi_j logvar_yj logvar_xj ~~ ymean_j xmean_j phi_j logvar_yj logvar_xj;
    beta_j ~ 1 logvar_xc;
    beta_j ~~ ymean_j xmean_j phi_j logvar_yj;
    level1.models:
    x_i ~ 1@xmean_j;
    y_i ~ 1@ymean_j ylag_c@phi_j x_c@beta_j;
    variance.models:
    var(y_i) ~ 1@logvar_yj;
    var(x_i) ~ 1@logvar_xj;',
  simple = 'x_c | logvar_xc',
  seed = 90291,
  burn = 40000,
  iter = 40000
)

output(mymodel)
simple_plot(y_i ~ x_c | logvar_xc, mymodel)
jn_plot(y_i ~ x_c | logvar_xc, mymodel)
