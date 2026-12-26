library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex5.1.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  model = '
    m ~ x@alpha;
    y ~ m@beta x;',
  parameters = 'indirect = alpha * beta',
  seed = 90291,
  burn = 10000,
  iter = 10000
)

output(mymodel)
posterior_plot(mymodel) + theme_blimp()

posterior_plot(mymodel, 'y') + theme_blimp()

rownames(mymodel@estimates)

posterior_plot(mymodel, 'indirect') + theme_blimp()
posterior_plot(mymodel, 17) + theme_blimp()

posterior_plot(mymodel, c('m ~ x', 'y ~ m', 'indirect'), ncol = 3) + theme_blimp()
