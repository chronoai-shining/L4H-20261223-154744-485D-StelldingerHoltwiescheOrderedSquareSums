import Target
import Mathlib.Tactic

private theorem sixOrdered.rank_map (S T : ℕ → Prop) (f : ℕ → ℕ)
    (hmono : StrictMono f) (hmem : ∀ x, S x ↔ T (f x))
    (honto : ∀ y, T y → ∃ x, S x ∧ f x = y) (n : ℕ) :
    sixRank S n = sixRank T (f n) := by
  classical
  unfold sixRank
  apply Finset.card_bij (fun x _ => f x)
  · intro x hx
    obtain ⟨hxlt, hxS⟩ := Finset.mem_filter.mp hx
    have hxle : x ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hxlt)
    exact Finset.mem_filter.mpr
      ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le (hmono.monotone hxle)), (hmem x).mp hxS⟩
  · intro x _ y _ h
    exact hmono.injective h
  · intro y hy
    obtain ⟨hylt, hyT⟩ := Finset.mem_filter.mp hy
    obtain ⟨x, hx, rfl⟩ := honto y hyT
    have hxle : x ≤ n := hmono.le_iff_le.mp (Nat.lt_succ_iff.mp (Finset.mem_range.mp hylt))
    exact ⟨x, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le hxle), hx⟩, rfl⟩

private theorem sixOrdered.root_square (k : ℕ) : sixRoot k ↔ sixSquare (k^2) := by
  constructor
  · rintro ⟨p, hp, hq, he⟩
    exact ⟨⟨k, rfl⟩, ⟨p, hp, hq, he⟩⟩
  · rintro ⟨_, p, hp, hq, he⟩
    exact ⟨p, hp, hq, he⟩

private theorem sixOrdered.lower_square (p : ℕ) : sixLower p ↔ sixSquare (2*p+6) := by
  constructor
  · rintro ⟨hp,hq,k,hk⟩
    exact ⟨⟨k, by omega⟩, ⟨p,hp,hq,by omega⟩⟩
  · rintro ⟨⟨k,hk⟩,q,hq,hr,he⟩
    have hqp : q=p := by omega
    subst q
    exact ⟨hq,hr,k,by omega⟩

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨?_, sixOrdered.root_square, ?_, sixOrdered.lower_square, ?_⟩
  · intro k p _ _ he
    have hd : 2 ∣ k := by
      apply Nat.dvd_of_mod_eq_zero
      have hh : k^2 % 2 = 0 := by rw [he]; omega
      rw [Nat.pow_mod] at hh
      have hh' : k%2 < 2 := Nat.mod_lt _ (by decide)
      interval_cases hk : k%2 <;> norm_num at *
    obtain ⟨m, rfl⟩ := hd
    exact ⟨m,rfl,by nlinarith⟩
  · intro k _
    apply sixOrdered.rank_map sixRoot sixSquare (fun x => x^2)
      (fun _ _ h => Nat.pow_lt_pow_left h (by decide)) sixOrdered.root_square _ k
    rintro y ⟨⟨x,rfl⟩, p, hp, hq, he⟩
    exact ⟨x, ⟨p,hp,hq,he⟩, rfl⟩
  · intro p _
    apply sixOrdered.rank_map sixLower sixSquare (fun x => 2*x+6)
      (fun x y h => by change 2*x+6 < 2*y+6; omega) sixOrdered.lower_square _ p
    rintro y ⟨⟨k,hk⟩,q,hq,hr,he⟩
    exact ⟨q,⟨hq,hr,k,by omega⟩,by omega⟩
