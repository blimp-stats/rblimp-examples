library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex8.8.RDS', 'rb')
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
    { g in A B C D } : t[g] ~ gamma(3, 2/lam);
    { i in 1:5 } : b[i] ~ normal(0, s2 * tA);
    { i in 6:10 } : b[i] ~ normal(0, s2 * tB);
    { i in 11:15 } : b[i] ~ normal(0, s2 * tC);
    { i in 16:20 } : b[i] ~ normal(0, s2 * tD);
    { g in A B C D } : kap[g] = 1 / (1 + 300 * t[g]);
    meff = 20 - 5 * (kapA + kapB + kapC + kapD)',
  seed = 90291,
  burn = 10000,
  iter = 10000
)

output(mymodel)
posterior_plot(mymodel)
