library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex8.6.1.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  transform = '{ i in 1:20 } : zx[i] = stand(x[i])',
  fixed = 'zx1:zx20',
  model = '
    { i in 1:20 } : y ~ zx[i]@b[i];
    y@s2',
  parameters = '
    q ~ beta(1, 1);
    { i in 1:20 } : d[i] ~ bernoulli(q);
    { i in 1:20 } : b[i] ~ normal(0, s2 * (d[i]*1 + (1-d[i])*0.001));
    nincl = d1:+:d20',
  seed = 90291,
  burn = 10000,
  iter = 10000,
  output = 'mean median stddev quant95 wald pvalue n_eff',
  options = 'pinfo'
)

output(mymodel)
posterior_plot(mymodel)
