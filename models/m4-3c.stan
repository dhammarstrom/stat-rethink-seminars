/* Model 4.3 c 
This model add a generated quantities block that generate new observations
across the range of the data.


*/
data {
  int<lower=0> N;  // Number of observations
  vector[N] h;     // height data 
  vector[N] w;     // weight data
  real xbar;       // average height
  
  int<lower=0> N_new; // New N for predictions
  vector[N_new] w_new;// New weights
  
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
  
  h ~ normal(mu, sigma);

}

generated quantities {
 vector[N_new] y_pred;
 for (n in 1:N_new) {
    y_pred[n] = normal_rng(a + b * (w_new[n] - xbar), sigma); 
 }
  
  
}
