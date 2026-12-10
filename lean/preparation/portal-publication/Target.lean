import Mathlib

/-- Vertices are the nonzero zero divisors of the ring of residues modulo N. -/
abbrev ChandranSahooCubicity.Vertex (N : ℕ) :=
  {x : ZMod N // x ≠ 0 ∧ ∃ y : ZMod N, y ≠ 0 ∧ x * y = 0}

def ChandranSahooCubicity.zeroDivisorGraph (N : ℕ) :
    SimpleGraph (ChandranSahooCubicity.Vertex N) where
  Adj u v := u ≠ v ∧ u.val * v.val = 0
  symm := ⟨fun _ _ h => ⟨h.1.symm, by rw [mul_comm]; exact h.2⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

/-- Closed unit cubes intersect exactly when their lower corners differ by at most one in each coordinate. -/
def ChandranSahooCubicity.UnitCubeRepresentation {V : Type} (G : SimpleGraph V) {d : ℕ}
    (f : V → Fin d → ℝ) : Prop :=
  ∀ u v, u ≠ v → (G.Adj u v ↔ ∀ k, |f u k - f v k| ≤ 1)

/-- The proposed uniform eventual upper bound from Chandran and Sahoo's Question 3.1. -/
def wishpool_target_prop : Prop :=
  ∃ C N₀ : ℕ, ∀ (N : ℕ), 2 ≤ N → N₀ ≤ N →
    ∃ (d : ℕ) (f : ChandranSahooCubicity.Vertex N → Fin d → ℝ),
      ChandranSahooCubicity.UnitCubeRepresentation
        (ChandranSahooCubicity.zeroDivisorGraph N) f ∧
      d ≤ C * (N.primeFactors.card + Nat.clog 2 N)
