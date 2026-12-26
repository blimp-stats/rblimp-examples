library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/data31.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  center = 'x m z',
  model = 'y ~ x m z x*m x*z m*z x*m*z',
  simple = 'x | m and z',
  seed = 90291,
  burn = 10000,
  iter = 10000
)

output(mymodel)
simple_plot(y ~ x | m + z, mymodel) + theme_blimp()
jn_plot(y ~ x | m + z, mymodel) + theme_blimp()

simple_plot(y ~ x | m + at(z = '0'), mymodel) + theme_blimp()

simple_plot(y ~ x | m + at(z = c('-1 SD', '+1 SD')), mymodel) + theme_blimp()

simple_plot(y ~ x | join(m, z), mymodel) + theme_blimp() +
  ggplot2::theme(legend.position = 'right')

jn_plot(y ~ x | m + at(z = '0'), mymodel) + theme_blimp()
