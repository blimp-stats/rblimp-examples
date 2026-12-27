library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex4.16.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  ordinal = 'd1 d2',
  count = 'y',
  fixed = 'd1 x1',
  center = 'x1 x2',
  model = 'y ~ d1 d2 x1 x2',
  seed = 90291,
  burn = 10000,
  iter = 10000,
  nimps = 20
)

output(mymodel)
diagnostic_plots(mymodel) + theme_blimp()
