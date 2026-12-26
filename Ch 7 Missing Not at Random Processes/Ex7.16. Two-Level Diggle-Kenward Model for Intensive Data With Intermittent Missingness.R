library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex7.16.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  clusterid = 'level2id',
  timeid = 'time_i',
  dropout = 'm_i = y_i (missing)',
  latent = 'level2id = beta0_j beta1_j logvar_j',
  fixed = 'time_i d_j',
  center = 'groupmean = x_i',
  model = '
    latent.variables:
    beta0_j ~ 1 d_j;
    beta1_j ~ 1 d_j;
    logvar_j ~ 1;
    beta0_j beta1_j logvar_j ~~ beta0_j beta1_j logvar_j;
    location.scale.model:
    y_i ~ 1@beta0_j x_i@beta1_j;
    var(y_i) ~ 1@logvar_j;
    missingness.model:
    m_i ~ 1 d_j y_i y_i.lag | 1;
    { t in 1:19 } : m_i ~ (time_i == [t]) (time_i == [t])*d_j;',
  seed = 90291,
  burn = 75000,
  iter = 75000,
  nimps = 20
)

output(mymodel)
probability_plot(m_i ~ time_i | d_j, mymodel, observed = TRUE)
