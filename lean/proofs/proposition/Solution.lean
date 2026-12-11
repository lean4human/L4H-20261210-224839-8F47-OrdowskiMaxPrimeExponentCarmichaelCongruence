import Target

private theorem exponent_lt_prime_power (p k : ℕ) (hp : 3 ≤ p) :
    k + 2 < p ^ (k + 1) := by
  induction k with
  | zero => simpa using (show 2 < p by omega)
  | succ k ih =>
    rw [pow_succ]
    have hscale := Nat.mul_le_mul_left (p ^ (k + 1)) (show 2 ≤ p by omega)
    omega

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  rintro ⟨n, hodd, hmax, hmod⟩
  let a := n.primeFactors.sup n.factorization
  change 1 < a at hmax
  change n ≡ a [MOD Monoid.exponent (Units (ZMod n))] at hmod
  have hnonempty : n.primeFactors.Nonempty := by
    by_contra h
    rw [Finset.not_nonempty_iff_eq_empty] at h
    simp [a, h] at hmax
  obtain ⟨p, hp_mem, hp_max⟩ := Finset.exists_mem_eq_sup n.primeFactors hnonempty n.factorization
  obtain ⟨hp, hpn, hn0⟩ := Nat.mem_primeFactors.mp hp_mem
  have hpodd : Odd p := hodd.of_dvd_nat hpn
  have hp3 : 3 ≤ p := by
    have := hp.two_le
    obtain ⟨k, hk⟩ := hpodd
    omega
  have hpow : p ^ a ∣ n := by
    rw [show a = n.factorization p from hp_max]
    exact Nat.ordProj_dvd n p
  have hsmall : p ^ (a - 1) ∣ p ^ a := pow_dvd_pow p (Nat.sub_le a 1)
  have hcar : p ^ (a - 1) ∣ ArithmeticFunction.carmichael n := by
    apply dvd_trans _ (ArithmeticFunction.carmichael_dvd hpow)
    rw [ArithmeticFunction.carmichael_pow_of_prime_ne_two a hp (by omega),
      Nat.totient_prime_pow hp (by omega : 0 < a)]
    exact dvd_mul_right _ _
  rw [← ArithmeticFunction.carmichael_eq_exponent hn0] at hmod
  have ha_dvd : p ^ (a - 1) ∣ a :=
    Nat.modEq_zero_iff_dvd.mp ((hmod.of_dvd hcar).symm.trans
      (Nat.modEq_zero_iff_dvd.mpr (hsmall.trans hpow)))
  have hlt : a < p ^ (a - 1) := by
    simpa only [show a - 2 + 2 = a by omega, show a - 2 + 1 = a - 1 by omega]
      using exponent_lt_prime_power p (a - 2) hp3
  exact (not_lt_of_ge (Nat.le_of_dvd (by omega) ha_dvd)) hlt
