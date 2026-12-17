import Mathlib

def GodsilMcKay.LatinRectangle (k n : ℕ) :=
  { R : Fin k → Fin n → Fin n //
    (∀ i, Function.Injective (R i)) ∧ (∀ j, Function.Injective (fun i => R i j)) }

noncomputable def GodsilMcKay.extensionCount {k n : ℕ}
    (R : GodsilMcKay.LatinRectangle k n) : ℕ :=
  Nat.card { row : Fin n → Fin n //
    Function.Injective row ∧ ∀ (i : Fin k) (c : Fin n), row c ≠ R.val i c }

def GodsilMcKay.hasBlockGraph {k n : ℕ}
    (R : GodsilMcKay.LatinRectangle k n) : Prop :=
  ∃ (columns symbols : Fin n ≃ (Fin (n / k) × Fin k)),
    ∀ (c s : Fin n),
      (∃ i : Fin k, R.val i c = s) ↔ (columns c).1 = (symbols s).1

noncomputable def GodsilMcKay.blockExtensionExponent (k n : ℕ) : ℝ :=
  let x : ℝ := (k : ℝ)
  let y : ℝ := (n : ℝ)
  x / (2 * y) +
    x * (3 * x - 1) / (6 * y ^ 2) +
    x ^ 2 * (3 * x - 2) / (4 * y ^ 3) +
    x * (75 * x ^ 3 - 80 * x ^ 2 + 15 * x + 2) / (60 * y ^ 4) +
    x ^ 2 * (26 * x ^ 3 - 40 * x ^ 2 + 11 * x + 5) / (12 * y ^ 5) +
    x * (161 * x ^ 5 - 336 * x ^ 4 + 105 * x ^ 3 + 98 * x ^ 2 - 21 * x - 1) /
      (42 * y ^ 6)

/-- Godsil and McKay (1990), Conjecture A, Theorem 7.1 clause. -/
def wishpool_target_prop : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∃ N : ℕ,
    ∀ n k : ℕ, 0 < n → 0 < k → N ≤ n → k ∣ n → 5 * k ≤ n →
      ∀ R : GodsilMcKay.LatinRectangle k n,
        GodsilMcKay.hasBlockGraph R →
        ∃ e : ℝ, |e| ≤ C * ((k : ℝ) / (n : ℝ)) ^ 7 ∧
          (GodsilMcKay.extensionCount R : ℝ) =
            (n.factorial : ℝ) * (1 - (k : ℝ) / (n : ℝ)) ^ n *
              Real.exp (GodsilMcKay.blockExtensionExponent k n + e)
