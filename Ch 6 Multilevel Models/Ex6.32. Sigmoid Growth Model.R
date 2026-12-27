library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex6.32.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  clusterid = 'level2id',
  latent = 'level2id = alpha_j lambda_j',
  center = 'grandmean = time_i',
  model = '
    alpha_j ~ 1@a_prior d_j;
    lambda_j ~ 1@l_prior d_j;
    alpha_j ~~ lambda_j;
    nlfunc = (b1 - 1) * sigm(exp(alpha_j) * (time_i - lambda_j));
    y_i ~ 1@1 nlfunc@1 | 1@0;',
  parameters = '
    a_prior ~ normal(-0.5, 1) %-0.5;
    l_prior ~ normal(0, 5) %0;
    b1 ~ normal(3.5, 1) %3.5;',
  seed = 90291,
  chains = 4,
  burn = 20000,
  iter = 20000
)

output(mymodel)

ggplot2::ggplot(mymodel@average_imp, ggplot2::aes(time_i, y_i.predicted, group = level2id)) +
  ggplot2::geom_line(alpha = 0.3)
