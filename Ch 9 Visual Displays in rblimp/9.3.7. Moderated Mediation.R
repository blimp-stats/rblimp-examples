library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex5.3.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  center = 'x w',
  model = '
    m ~ x@alpha w x*w@alphamod;
    y ~ m@beta x',
  simple = '(alpha + alphamod*w)*beta | w',
  seed = 90291,
  burn = 10000,
  iter = 10000
)

output(mymodel)
jn_plot((alpha + alphamod*w)*beta ~ w, mymodel) + theme_blimp()
