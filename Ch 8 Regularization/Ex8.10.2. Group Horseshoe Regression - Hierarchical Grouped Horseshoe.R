library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex8.10.2.RDS', 'rb')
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
    { g in A B C D } : l[g] ~ half_cauchy(1);
    { i in 1:20 } : d[i] ~ half_cauchy(1);
    { i in 1:5 } : b[i] ~ normal(0, s2 * tg^2 * lA^2 * d[i]^2);
    { i in 6:10 } : b[i] ~ normal(0, s2 * tg^2 * lB^2 * d[i]^2);
    { i in 11:15 } : b[i] ~ normal(0, s2 * tg^2 * lC^2 * d[i]^2);
    { i in 16:20 } : b[i] ~ normal(0, s2 * tg^2 * lD^2 * d[i]^2);
    { i in 1:5 } : kap[i] = 1 / (1 + 300 * tg^2 * lA^2 * d[i]^2);
    { i in 6:10 } : kap[i] = 1 / (1 + 300 * tg^2 * lB^2 * d[i]^2);
    { i in 11:15 } : kap[i] = 1 / (1 + 300 * tg^2 * lC^2 * d[i]^2);
    { i in 16:20 } : kap[i] = 1 / (1 + 300 * tg^2 * lD^2 * d[i]^2);
    meff = 20 - (kap1:+:kap20)',
  seed = 90291,
  burn = 10000,
  iter = 10000
)

output(mymodel)
posterior_plot(mymodel)
