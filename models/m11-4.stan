/* Model 11.4 */
data {
  // Priors to be included as data
  real a_sd;
  real b_sd;
  // Number of observations/actors/treat
  int<lower=0> N;
  int<lower=0> N_actor;
  int<lower=0> N_treat;
  // Index variables
  array[N] int<lower=1, upper=N_actor> actor;
  array[N] int<lower=1, upper=N_treat> treatment;
  // Outcome 
  array[N] int<lower=0, upper=1> pulled_left;
  // Prior only flag
  int<lower=0, upper=1> prior_only;
  
}
parameters {
  vector[N_actor] a;
  vector[N_treat] b;
}

model {
  
  vector[N] p;
  a ~ normal(0, a_sd);
  b ~ normal(0, b_sd);
  
  for(n in 1:N) {
    p[n] = a[actor[n]] + b[treatment[n]];
  }
  
  if (prior_only == 0) {
    pulled_left ~ bernoulli_logit(p);
  }
  
}

generated quantities {
  
  vector[N] log_lik;
  vector[N] p;
  
  for(n in 1:N) {
    p[n] = a[actor[n]] + b[treatment[n]];
    // Log lik
    log_lik[n] = bernoulli_logit_lpmf(pulled_left[n] | p[n]);
    
  }
  
  
  
}




