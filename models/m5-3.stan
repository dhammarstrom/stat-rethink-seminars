/* Model 5.3 
This model keeps the flag for prior sampling
It extends model 5.1 by including an additional
predictor variable, M for marriage rate. 
*/
data {
  int<lower=0> N; // Number of obs
  vector[N] D;    // Divorce rate
  vector[N] A;    // Age at marriage
  vector[N] M;    // Marriage rate
  /* Prior only flag
  will be used to enable prior 
  simulations from the model. Set to 1 if 
  sampling from prior only. */
  int<lower=0, upper=1> prior_only;
}
parameters {
  real a;               // Intercept
  real ba;              // Slope for A
  real bm;              // Slope for M
  real<lower=0> sigma;  // Sigma with lwr bound
}
transformed parameters {
  array[N] real mu;
  for (i in 1:N) {
    mu[i] = a + ba * A[i] + bm * M[i];
  }
}
model {
  a ~ normal(0, 0.2);
  ba ~ normal(0, 0.5);
  bm ~ normal(0, 0.5);
  sigma ~ exponential(1);
  if (prior_only == 0) {
    D ~ normal(mu, sigma);
  }
} 
generated quantities {
  array[N] real y_rep;
  y_rep = normal_rng(mu, sigma);
}
