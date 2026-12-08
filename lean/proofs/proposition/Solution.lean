-- trureturing-ref: e06a13acafb2078b0f9de23b9d7aeb845b287ea0
import Target
import D5.S0.CayleyGrowth.ConsecutiveFourCycleDiameterRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop :=
  CayleyGrowth.ConsecutiveFourCycleDiameterRefutation.result
