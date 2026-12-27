library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex8.6.2.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  transform = '{ i in 1:20 } : zx[i] = stand(x[i])',
  fixed = 'zx1:zx20',
  model = '
    { i in 1:20 } : xin[i] = incl[i]*zx[i];
    { i in 1:20 } : y ~ xin[i]@slab[i];
    y@s2',
  parameters = '
    q ~ beta(1, 1);
    { i in 1:20 } : incl[i] ~ bernoulli(q);
    { i in 1:20 } : slab[i] ~ normal(0, s2);
    { i in 1:20 } : slope[i] = incl[i]*slab[i];
    nincl = incl1:+:incl20',
  seed = 90291,
  burn = 10000,
  iter = 10000,
  output = 'mean median stddev quant95 wald pvalue n_eff',
  options = 'pinfo'
)

output(mymodel)
posterior_plot(mymodel)
