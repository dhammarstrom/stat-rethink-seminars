/* Model 4.5 pp. 111
A cubic model
*/
data {
  int<lower=0> N;
  vector[N] h;
  vector[N] x;
  vector[N] x2;
  vector[N] x3;
} 
parameters {
  real a;
  real<lower=0> b1;
  real b2;
  real b3;
  real<lower=0, upper=50> sigma;
}
transformed parameters {
  vector[N] mu;
  // Vectorized transformed parameter
  mu = a + b1 * x + b2 * x2 + b3 * x3;

}
model {
  // Priors
  a ~ normal(178, 20);
  b1 ~ lognormal(0,1);
  b2 ~ normal(0,10);
  b3 ~ normal(0,10);
  sigma ~ uniform(0,50);
  // Likelihood
  h ~ normal(mu, sigma);
}
