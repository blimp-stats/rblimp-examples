library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex5.3.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  center = 'x w',
  model = '
    m ~ x@alpha w x*w@alphamod;
    y ~ m@beta x',
  simple = '
    x | w;
    (alpha + alphamod*w)*beta | w',
  parameters = 'index = alphamod * beta',
  seed = 90291,
  burn = 10000,
  iter = 10000)

output(mymodel)
simple_plot(m ~ x | w, mymodel)
jn_plot((alpha + alphamod*w)*beta ~ w, mymodel)
