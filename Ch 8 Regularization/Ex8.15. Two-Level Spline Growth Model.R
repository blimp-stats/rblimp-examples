library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex8.15.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  clusterid = 'level2id',
  spline = 'bend = tprs(time_i, 8)',
  fixed = 'time_i',
  model = 'y_i ~ time_i bend1@g1 bend2@g2 bend3@g3 bend4@g4 bend5@g5 bend6@g6 bend7@g7 bend8@g8 | time_i',
  parameters = '
    bendvar ~ invgamma(1, 0.05);
    { j in 1:8 } : g[j] ~ normal(0, bendvar);',
  seed = 90291,
  burn = 10000,
  iter = 10000
)

output(mymodel)
posterior_plot(mymodel,'y_i')

ggplot2::ggplot(mymodel@average_imp, ggplot2::aes(time_i, y_i.predicted, group = level2id)) +
  ggplot2::geom_line(alpha = 0.3)
