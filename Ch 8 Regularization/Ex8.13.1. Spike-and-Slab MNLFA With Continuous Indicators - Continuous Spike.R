library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex8.13.1.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  transform = '
    c1 = x1;
    { j in 2:6 } : c[j] = stand(x[j]);
    { j in 7:14 } : c[j] = x[j]',
  center = 'c1 c7:c14',
  fixed = 'c1:c14',
  latent = 'latenty',
  model = '
    latenty ~ 1@0 c1:c14;
    var(latenty) ~ 1@0 c1:c14;
    y1 ~ latenty@load_prior;
    { k in 2:6 } : y[k] ~ latenty;
    { k in 1:6, j in 1:14 } : y[k] ~ c[j]@d[k]i[j] c[j]*latenty@d[k]l[j]',
  parameters = '
    load_prior ~ truncate(0, Inf);
    { k in 1:6, j in 1:14 } : w[k]i[j] ~ beta(1, 1);
    { k in 1:6, j in 1:14 } : v[k]i[j] ~ invgamma(9, 4);
    { k in 1:6, j in 1:14 } : d[k]i[j] ~ normal(0, ((1-w[k]i[j])*0.005 + w[k]i[j]) * v[k]i[j]);
    { k in 1:6, j in 1:14 } : w[k]l[j] ~ beta(1, 1);
    { k in 1:6, j in 1:14 } : v[k]l[j] ~ invgamma(9, 4);
    { k in 1:6, j in 1:14 } : d[k]l[j] ~ normal(0, ((1-w[k]l[j])*0.005 + w[k]l[j]) * v[k]l[j])',
  seed = 90291,
  burn = 20000,
  iter = 20000
)

output(mymodel)
posterior_plot(mymodel)
