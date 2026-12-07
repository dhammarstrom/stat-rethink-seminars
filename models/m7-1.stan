/* */
data {
  int<lower=0> N; // Number of obs
  vector[N] mass_std;    // Body Mass 
  vector[N] brain_std;    // Brain size
  int<lower=0, upper=1> prior_only;
}
parameters {
  real a;               // Intercept
  real b;               // Slope for A
  real<lower=0> log_sigma;  // Sigma with lwr bound
}
transformed parameters {
  array[N] real mu;
  for (i in 1:N) {
    mu[i] = a + b * mass_std[i];
  }
}
model {
  a ~ normal(0.5, 1);
  b ~ normal(0, 10);
  log_sigma ~ normal(0,1);
  if (prior_only == 0) {
    brain_std ~ normal(mu, log_sigma);
  }
} 
