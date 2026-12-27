library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex8.13.2.RDS', 'rb')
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
    { k in 1:6 } : y[k]@rv[k];
    { k in 1:6, j in 1:14 } : a[k]i[j] = w[k]i[j]*c[j];
    { k in 1:6, j in 1:14 } : a[k]l[j] = w[k]l[j]*c[j];
    { k in 1:6, j in 1:14 } : y[k] ~ a[k]i[j]@d[k]i[j] a[k]l[j]*latenty@d[k]l[j]',
  parameters = '
    load_prior ~ truncate(0, Inf);
    { k in 1:6, j in 1:14 } : w[k]i[j] ~ beta(1, 1);
    { k in 1:6, j in 1:14 } : e[k]i[j] ~ gamma(1, 2);
    { k in 1:6, j in 1:14 } : p[k]i[j] ~ gamma(9, 0.25);
    { k in 1:6, j in 1:14 } : d[k]i[j] ~ normal(0, rv[k] * e[k]i[j] / p[k]i[j]);
    { k in 1:6, j in 1:14 } : s[k]i[j] = w[k]i[j]*d[k]i[j];
    { k in 1:6, j in 1:14 } : w[k]l[j] ~ beta(1, 1);
    { k in 1:6, j in 1:14 } : e[k]l[j] ~ gamma(1, 2);
    { k in 1:6, j in 1:14 } : p[k]l[j] ~ gamma(9, 0.25);
    { k in 1:6, j in 1:14 } : d[k]l[j] ~ normal(0, rv[k] * e[k]l[j] / p[k]l[j]);
    { k in 1:6, j in 1:14 } : s[k]l[j] = w[k]l[j]*d[k]l[j]',
  seed = 90291,
  burn = 10000,
  iter = 10000
)

output(mymodel)
posterior_plot(mymodel)
