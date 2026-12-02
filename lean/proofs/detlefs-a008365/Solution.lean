import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro characterization
  have prime17 : Nat.Prime 17 := by decide
  have rough17 : isRough13 17 := by
    intro p primeP divides17
    rcases prime17.eq_one_or_self_of_dvd p divides17 with one | seventeen
    · exact (primeP.ne_one one).elim
    · subst p
      decide
  have remainder17 : (17 : ℕ) ^ 24 % 2310 = 1681 := by decide
  have outsideFour : ¬ inResidueSet 17 := by
    unfold inResidueSet
    rw [remainder17]
    decide
  exact outsideFour ((characterization 17 (by decide)).mp rough17)
