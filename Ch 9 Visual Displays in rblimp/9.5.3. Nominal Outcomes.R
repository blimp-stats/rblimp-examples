library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex4.15.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  nominal = 'y',
  fixed = 'x2 x3',
  center = 'x1 x2 x3',
  model = 'y ~ x1 x2 x3',
  seed = 90291,
  burn = 10000,
  iter = 10000,
  nimps = 20
)

output(mymodel)
diagnostic_plots(mymodel) + theme_blimp()
