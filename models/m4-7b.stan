/* Model 4.7 
A spline model of cherry blossoms including a hyperprior on the 
weights parameters.
*/
data {
  int<lower=0> N; // N observations
  vector[N] D;    // outcome, day of blossom
  
  int<lower=0> K; // number of knots
  matrix[N,K] B;  // synthetic predictors
}
parameters {
  
  real a;               // intercept
  vector[K] w;          // weight parameters
  real<lower=0> wsigma; // hyperparameter on w
  real<lower=0> sigma;  // sigma with lower bound
}
model {
  a ~ normal(100, 10);
  w ~ normal(0, wsigma);
  wsigma ~ exponential(1);
  sigma ~ exponential(1);
  
  // Likelihood
  D ~ normal(a + B * w, sigma);
  
} 
generated quantities {
  
  vector[N] y_pred = a + B * w;
  array[N] real y_rep = normal_rng(a + B * w, sigma);
  
}
