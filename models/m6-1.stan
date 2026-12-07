/* */
data {
  int<lower=0> N;
  vector[N] H;
  vector[N] ll;
  vector[N] rl;
}
parameters {
  real a;
  real bl;
  real br;
  real<lower=0> sigma;
}
transformed parameters {
  array[N] real mu;
  for (i in 1:N) {
    mu[i] = a + bl * ll[i] + br * rl[i];
  }
}
model {
  a ~ normal(10, 100);
  bl ~ normal(2, 10);
  br ~ normal(2, 10);
  sigma ~ exponential(1);
  H ~ normal(mu, sigma);
}
