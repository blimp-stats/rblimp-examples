library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex4.8.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  ordinal = 'd',
  nominal = 'm',
  fixed = 'm',
  center = 'x',
  model = 'y ~ x m x*m d',
  simple = 'm | x',
  seed = 90291,
  burn = 10000,
  iter = 10000
)

output(mymodel)
simple_plot(y ~ m | x, mymodel) + theme_blimp()
jn_plot(y ~ m.1 | x, mymodel) + theme_blimp()

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/data30.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  ordinal = 'd',
  nominal = 'g',
  center = 'x d',
  model = 'y ~ x g x*g d',
  simple = 'g | x',
  seed = 90291,
  burn = 10000,
  iter = 10000
)

output(mymodel)
simple_plot(y ~ g | x, mymodel) + theme_blimp()
jn_plot(y ~ g.2 | x, mymodel) + theme_blimp()

simple_plot(y ~ g.2 | x, mymodel) + theme_blimp()

jn_plot(y ~ g.3 | x, mymodel) + theme_blimp()
