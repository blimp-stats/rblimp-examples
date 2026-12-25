library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex4.9.RDS', 'rb')
data <- readRDS(connect); close(connect)

# three-way interaction with simple slopes
mymodel1 <- rblimp(
  data = data,
  center = 'x m z',
  model = 'y ~ x m z x*m x*z m*z x*m*z',
  simple = 'x | m and z',
  seed = 90291,
  burn = 10000,
  iter = 10000
)

output(mymodel1)
posterior_plot(mymodel1)
simple_plot(y ~ x | m + z, mymodel1)
jn_plot(y ~ x | m + z, mymodel1)

# simple slopes and simple two-way interactions
mymodel2 <- rblimp(
  data = data,
  center = 'x m z',
  model = 'y ~ x m z x*m@b4 x*z m*z x*m*z@b7',
  simple = '
    x | m and z;
    (b4 + b7*z) | z',
  seed = 90291,
  burn = 10000,
  iter = 10000
)

output(mymodel2)
posterior_plot(mymodel2)
