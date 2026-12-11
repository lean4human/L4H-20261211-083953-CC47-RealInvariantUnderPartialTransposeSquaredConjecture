import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 0 < n →
    let M := Matrix (Fin n) (Fin n) ℝ
    let choi : (M →ₗ[ℝ] M) → Matrix (Fin n × Fin n) (Fin n × Fin n) ℝ :=
      fun map a b => map (Matrix.single a.1 b.1 (1 : ℝ)) a.2 b.2
    ∀ (Φ : M →ₗ[ℝ] M),
      (choi Φ).PosSemidef →
      (∀ a b : Fin n × Fin n,
        choi Φ (b.1, a.2) (a.1, b.2) = choi Φ a b) →
      ∀ (r : ℕ), 0 < r →
        ∀ (P : Matrix (Fin n × Fin r) (Fin n × Fin r) ℝ), P.PosSemidef →
          let image : Matrix (Fin n × Fin r) (Fin n × Fin r) ℝ :=
            fun a b => Φ (Φ (fun i j => P (i, a.2) (j, b.2))) a.1 b.1
          ∃ (k : ℕ) (A : Fin k → M) (B : Fin k → Matrix (Fin r) (Fin r) ℝ),
            (∀ t : Fin k, (A t).PosSemidef ∧ (B t).PosSemidef) ∧
            image = Finset.univ.sum (fun t : Fin k =>
              Matrix.kroneckerMap (fun x y : ℝ => x * y) (A t) (B t))
