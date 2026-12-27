library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex6.6.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  clusterid = 'level2id',
  center = 'groupmean = x1_i; grandmean = x2_i',
  model = 'y_i ~ x1_i x2_i | x1_i',
  seed = 90291,
  burn = 10000,
  iter = 10000,
  nimps = 20
)

output(mymodel)
distribution_plots(mymodel) + theme_blimp()

names(distribution_plots(mymodel))

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex6.11.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  clusterid = 'level2id',
  latent = 'level2id = beta0_j beta1_j',
  center = '
    groupmean = x_i;
    grandmean = m_j',
  model = '
    level2.model:
    beta0_j ~ 1 m_j;
    beta1_j ~ 1 m_j;
    beta0_j ~~ beta1_j;
    level1.model:
    y_i ~ 1@beta0_j x_i@beta1_j',
  seed = 90291,
  burn = 10000,
  iter = 10000,
  nimps = 20
)

output(mymodel)
distribution_plots(mymodel) + theme_blimp()

names(distribution_plots(mymodel))
