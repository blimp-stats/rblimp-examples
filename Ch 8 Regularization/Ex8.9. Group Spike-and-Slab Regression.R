library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex8.9.RDS', 'rb')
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
    lam ~ gamma(1, 1);
    { g in A B C D } : d[g] ~ bernoulli(q);
    { g in A B C D } : t[g] ~ gamma(3, 2/lam);
    { i in 1:5 } : b[i] ~ normal(0, s2 * (dA*tA + (1-dA)*0.001));
    { i in 6:10 } : b[i] ~ normal(0, s2 * (dB*tB + (1-dB)*0.001));
    { i in 11:15 } : b[i] ~ normal(0, s2 * (dC*tC + (1-dC)*0.001));
    { i in 16:20 } : b[i] ~ normal(0, s2 * (dD*tD + (1-dD)*0.001));
    ngroup = dA + dB + dC + dD',
  seed = 90291,
  burn = 10000,
  iter = 10000,
  output = 'mean median stddev quant95 wald pvalue n_eff',
  options = 'pinfo'
)

output(mymodel)
posterior_plot(mymodel)
