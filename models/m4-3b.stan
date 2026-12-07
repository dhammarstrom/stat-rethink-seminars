/* Model 4.3 b 
This model attempt to incorporate prior predictive checks for model parameters
alpha and beta. We can do this by making the likelihood conditional on a flag.
When the flag is 1 we will 


*/
data {
  int<lower=0> N;  // Number of observations
  vector[N] h; // height data 
  vector[N] w; // weight data
  real xbar;       // average height
  real prior_only; // Prior flag
}
parameters {
  real a;
  real<lower=0> b;
  real<lower=0, upper=50> sigma;
}
transformed parameters {
    array[N] real mu;
  for (i in 1:N) {
    mu[i] = a + b * (w[i] - xbar);
  }
}

model {
  a ~ normal(178, 20);
  b ~ lognormal(0,1);
  sigma ~ normal(0,10);
  
  if(prior_only == 0) h ~ normal(mu, sigma);

}
