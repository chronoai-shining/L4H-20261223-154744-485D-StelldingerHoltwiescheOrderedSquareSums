import Mathlib.Data.Finset.Card
import Mathlib.Data.Nat.Prime.Basic

def sixRoot (k : ℕ) : Prop :=
  ∃ p : ℕ, p.Prime ∧ (p + 6).Prime ∧ k ^ 2 = p + (p + 6)

def sixLower (p : ℕ) : Prop :=
  p.Prime ∧ (p + 6).Prime ∧ ∃ k : ℕ, k ^ 2 = p + (p + 6)

def sixSquare (n : ℕ) : Prop :=
  (∃ k : ℕ, n = k ^ 2) ∧ ∃ p : ℕ, p.Prime ∧ (p + 6).Prime ∧ n = p + (p + 6)

noncomputable def sixRank (S : ℕ → Prop) (n : ℕ) : ℕ := by
  classical
  exact ((Finset.range (n + 1)).filter S).card

def wishpool_target_prop : Prop :=
  (∀ k p : ℕ, p.Prime → (p + 6).Prime → k ^ 2 = p + (p + 6) →
    ∃ m : ℕ, k = 2 * m ∧ p + 3 = 2 * m ^ 2) ∧
  (∀ k : ℕ, sixRoot k ↔ sixSquare (k ^ 2)) ∧
  (∀ k : ℕ, sixRoot k → sixRank sixRoot k = sixRank sixSquare (k ^ 2)) ∧
  (∀ p : ℕ, sixLower p ↔ sixSquare (2 * p + 6)) ∧
  (∀ p : ℕ, sixLower p → sixRank sixLower p = sixRank sixSquare (2 * p + 6))
