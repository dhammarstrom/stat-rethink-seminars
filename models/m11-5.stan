/* 

Model 11.5

*/

data {
  // Number of observations/actors/treat
  int<lower=0> N;
  int<lower=0> N_actor;
  int<lower=0> N_cond;
  int<lower=0> N_side;
  
  // Index variables
  array[N] int<lower=1, upper=N_actor> actor;
  array[N] int<lower=1, upper=N_cond> cond;
  array[N] int<lower=1, upper=N_side> side;
  
  // Outcome 
  array[N] int<lower=0, upper=1> pulled_left;
  // Prior only flag
  int<lower=0, upper=1> prior_only;
  
}
parameters {
  vector[N_actor] a;
  vector[N_side] b;
  vector[N_cond] g;
}

model {
  
  vector[N] p;
  a ~ normal(0, 1.5);
  b ~ normal(0, 0.5);
  g ~ normal(0, 0.5);
  
  for(n in 1:N) {
    p[n] = a[actor[n]] + b[side[n]] + g[cond[n]];
  }
  
  if (prior_only == 0) {
    pulled_left ~ bernoulli_logit(p);
  }
  
}

generated quantities {
  
  vector[N] log_lik;
  vector[N] p;
  
  for(n in 1:N) {
    p[n] = a[actor[n]] + b[side[n]] + g[cond[n]];
    // Log lik
    log_lik[n] = bernoulli_logit_lpmf(pulled_left[n] | p[n]);
    
  }
  
  
  
}
