library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/data30.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  ordinal = 'd',
  center = 'x m d',
  model = 'y ~ x m x*m d',
  simple = 'x | m',
  seed = 90291,
  burn = 10000,
  iter = 10000
)

output(mymodel)
simple_plot(y ~ x | m, mymodel) + theme_blimp()
jn_plot(y ~ x | m, mymodel) + theme_blimp()

p <- jn_plot(y ~ x | m, mymodel)
attr(p, 'bounds')
