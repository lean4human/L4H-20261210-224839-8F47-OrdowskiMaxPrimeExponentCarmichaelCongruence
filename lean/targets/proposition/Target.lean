import Mathlib

def wishpool_target_prop : Prop :=
  let a (n : ℕ) : ℕ := n.primeFactors.sup n.factorization
  let carmichael (n : ℕ) : ℕ := Monoid.exponent (Units (ZMod n))
  ¬ (∃ n : ℕ, Odd n ∧ 1 < a n ∧ Nat.ModEq (carmichael n) n (a n))
