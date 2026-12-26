library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex7.13.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  clusterid = 'level2id',
  timeid = 'time_i',
  dropout = 'm_i = y_i (monotone)',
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
    switch_i = ifelse(time_i < 7, 0, 1);
    m_i ~ 1@-3 beta0_j*switch_i logvar_j*switch_i | 1@0;
    { t in 1:19 } : m_i ~ (time_i == [t])*switch_i (time_i == [t])*d_j*switch_i;',
  seed = 90291,
  burn = 100000,
  iter = 100000,
  nimps = 20
)

output(mymodel)
probability_plot(m_i ~ time_i | d_j, mymodel, observed = TRUE)
