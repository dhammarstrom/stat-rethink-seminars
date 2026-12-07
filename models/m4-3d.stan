/* Model 4.3 */
data {
  int<lower=0> N;  // Number of observations
  vector[N] h; // height data 
  vector[N] x; // weight data
}
parameters {
  real a;
  real<lower=0> b;
  real<lower=0, upper=50> sigma;
}
transformed parameters {
  vector[N] mu;
  mu = a + b * x;
}
model {
  a ~ normal(178, 20);
  b ~ lognormal(0,1);
  sigma ~ uniform(0,50);
  h ~ normal(mu, sigma);
}
