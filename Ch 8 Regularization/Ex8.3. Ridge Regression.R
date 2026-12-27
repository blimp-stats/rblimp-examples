library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex8.3.RDS', 'rb')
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
    { i in 1:20 } : b[i] ~ normal(0, s2 / lam);
    kap = 1 / (1 + 300 / lam);
    meff = 20 * (1 - kap)',
  seed = 90291,
  burn = 10000,
  iter = 10000
)

output(mymodel)
posterior_plot(mymodel)
