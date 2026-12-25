library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex5.21.RDS', 'rb')
data <- readRDS(connect); close(connect)

# correlated residual specification
mymodel1 <- rblimp(
  data = data,
  model = '
    x ~ z;
    y ~ x.predicted;
    x ~~ y;',
  seed = 90291,
  burn = 10000,
  iter = 10000
)

output(mymodel1)
posterior_plot(mymodel1)

# control function specification
mymodel2 <- rblimp(
  data = data,
  model = '
    x ~ z;
    y ~ x x.residual;',
  seed = 90291,
  burn = 10000,
  iter = 10000
)

output(mymodel2)
posterior_plot(mymodel2)