/* Model 4.7 
A spline model of cherry blossoms including a penalized spline 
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
  real<lower=0> tau;    // hyperparameter for smoothness
  real<lower=0> sigma;  // sigma with lower bound
}

transformed parameters {
  
  vector[N] mu;
  vector[K] wp;
  
  wp[1] = w[1];
  
  for (i in 2:K) {
    wp[i] = wp[i-1] + w[i] * tau; 
  }
  
  
  mu = a + B * wp;
  
  
}


model {
  a ~ normal(100, 10);
  w ~ normal(0, 1);
  tau ~ exponential(0.2);
  sigma ~ exponential(1);
  
  // Likelihood
  D ~ normal(mu, sigma);
  
} 
generated quantities {
  
  vector[N] y_pred = mu;
  array[N] real y_rep = normal_rng(mu, sigma);
  
}
