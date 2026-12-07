/* Model 13.1 */
data {
  int<lower=0> N;
  int<lower=0> N_tanks;
  
  array[N] int<lower=1, upper=N_tanks> tank;
  array[N] int<lower=0> S;
  array[N] int<lower=0> n;
}

parameters {
  
  vector[N_tanks] a;
    
}

model {
  
  a ~ normal(0, 1.5);
  for(i in 1:N) {
    S[i] ~ binomial_logit(n[tank[i]], a[tank[i]]);
  }
  
} 
generated quantities {
  
  vector[N] log_lik;
  
  for(i in 1:N) {
    log_lik[i] = binomial_logit_lpmf(S[i]|n[tank[i]], a[tank[i]]);
  }
  
  
}