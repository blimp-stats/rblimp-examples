library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex8.4.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  transform = '{ i in 1:20 } : zx[i] = stand(x[i])',
  fixed = 'zx1:zx20',
  model = '
    { i in 1:20 } : y ~ zx[i]@b[i];
    y@s2',
  parameters = '
    lam ~ gamma(1, 1);
    { i in 1:20 } : t[i] ~ gamma(1, 2/lam);
    { i in 1:20 } : b[i] ~ normal(0, s2 * t[i]);
    { i in 1:20 } : kap[i] = 1 / (1 + 300 * t[i]);
    meff = 20 - (kap1:+:kap20)',
  seed = 90291,
  burn = 10000,
  iter = 10000
)

output(mymodel)
posterior_plot(mymodel)
