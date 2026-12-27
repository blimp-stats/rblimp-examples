library(rblimp)

connect <- url('https://raw.githubusercontent.com/blimp-stats/rblimp-examples/main/Data/Ex8.14.1.RDS', 'rb')
data <- readRDS(connect); close(connect)

mymodel <- rblimp(
  data = data,
  ordinal = 'item1:item12',
  transform = 'zage = agecentold / 1.43',
  fixed = 'zage geneff studyeff',
  latent = 'latenty',
  model = '
    latenty ~ 1@0 zage geneff studyeff zage*studyeff;
    var(latenty) ~ 1@0 zage geneff studyeff;
    { k in 1:12 } : wa[k] = r[k]*zage;
    { k in 1:12 } : wg[k] = r[k]*geneff;
    { k in 1:12 } : ws[k] = r[k]*studyeff;
    item1 ~ latenty@load_prior;
    { k in 2:12 } : item[k] ~ latenty;
    { k in 1:12 } : item[k] ~ wa[k]@ia[k] wg[k]@ig[k] ws[k]@is[k] wa[k]*latenty@la[k] wg[k]*latenty@lg[k] ws[k]*latenty@ls[k]',
  parameters = '
    load_prior ~ truncate(0, Inf);
    { k in 1:12 } : r[k] ~ beta(0.7, 0.7);
    { k in 1:12 } : lam[k] ~ gamma(300, 1);
    { k in 1:12 } : tia[k] ~ gamma(1, 2/lam[k]);
    { k in 1:12 } : ia[k] ~ normal(0, tia[k]);
    { k in 1:12 } : sia[k] = r[k]*ia[k];
    { k in 1:12 } : tla[k] ~ gamma(1, 2/lam[k]);
    { k in 1:12 } : la[k] ~ normal(0, tla[k]);
    { k in 1:12 } : sla[k] = r[k]*la[k];
    { k in 1:12 } : tig[k] ~ gamma(1, 2/lam[k]);
    { k in 1:12 } : ig[k] ~ normal(0, tig[k]);
    { k in 1:12 } : sig[k] = r[k]*ig[k];
    { k in 1:12 } : tlg[k] ~ gamma(1, 2/lam[k]);
    { k in 1:12 } : lg[k] ~ normal(0, tlg[k]);
    { k in 1:12 } : slg[k] = r[k]*lg[k];
    { k in 1:12 } : tis[k] ~ gamma(1, 2/lam[k]);
    { k in 1:12 } : is[k] ~ normal(0, tis[k]);
    { k in 1:12 } : sis[k] = r[k]*is[k];
    { k in 1:12 } : tls[k] ~ gamma(1, 2/lam[k]);
    { k in 1:12 } : ls[k] ~ normal(0, tls[k]);
    { k in 1:12 } : sls[k] = r[k]*ls[k]',
  seed = 90291,
  burn = 20000,
  iter = 20000,
  output = 'mean median stddev quant95 wald pvalue n_eff'
)

output(mymodel)
posterior_plot(mymodel)
