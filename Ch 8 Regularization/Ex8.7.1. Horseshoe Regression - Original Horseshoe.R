library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex8.7.1.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  transform = '{ i in 1:20 } : zx[i] = stand(x[i])',
  fixed = 'zx1:zx20',
  model = '
    { i in 1:20 } : y ~ zx[i]@b[i];
    y@s2',
  parameters = '
    tg ~ half_cauchy(1);
    { i in 1:20 } : l[i] ~ half_cauchy(1);
    { i in 1:20 } : b[i] ~ normal(0, s2 * tg^2 * l[i]^2);
    { i in 1:20 } : kap[i] = 1 / (1 + 300 * tg^2 * l[i]^2);
    meff = 20 - (kap1:+:kap20)',
  seed = 90291,
  burn = 10000,
  iter = 10000
)

output(mymodel)
posterior_plot(mymodel)
