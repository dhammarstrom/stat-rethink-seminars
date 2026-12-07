data {
  int<lower=0> N;
  vector[N] h;
}
parameters {
  real mu;
  real<lower=0, upper=50> sigma;
}
model {
  mu ~ normal(178, 0.1);  // Prior for mu
  sigma ~ uniform(0,50); // Prior for sigma
  h ~ normal(mu, sigma); // likelihood
}

