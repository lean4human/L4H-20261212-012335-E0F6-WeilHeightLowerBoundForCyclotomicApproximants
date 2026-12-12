import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n →
    ∃ C : ℝ, 0 ≤ C ∧
      ∀ p : ℕ, Nat.Prime p → Odd p →
        let normalized : ℝ :=
          (tsum fun j : {j : ℕ // Odd j} =>
            Real.sign (Real.sin (Real.pi * (j.val : ℝ) / (4 * (p : ℝ)))) /
              (j.val : ℝ) ^ (2 * n + 1)) / Real.pi ^ (2 * n + 1)
        letI : DecidableEq ℂ := Classical.decEq ℂ
        ∃ f : Polynomial ℤ,
          f.IsPrimitive ∧
          0 < f.leadingCoeff ∧
          0 < f.natDegree ∧
          Irreducible (f.map (Int.castRingHom ℚ)) ∧
          f.eval₂ (Int.castRingHom ℂ) (normalized : ℂ) = 0 ∧
          (let roots := (f.map (Int.castRingHom ℂ)).roots
           let rootLogSum := (roots.map fun z : ℂ => Real.log (max 1 ‖z‖)).sum
           (2 * (n : ℝ) + 1) * Real.log (p : ℝ) - C * Real.log (Real.log (p : ℝ)) ≤
             (Real.log (f.leadingCoeff : ℝ) + rootLogSum) / (f.natDegree : ℝ))
