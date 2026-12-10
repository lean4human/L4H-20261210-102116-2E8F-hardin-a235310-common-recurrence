import Mathlib

abbrev HardinA235310Grid (M n k : ℕ) := Fin (n + 1) × Fin (k + 1) → Fin (M + 1)

def hardinA235310Legal {M n k : ℕ} (S : ℕ) (a : HardinA235310Grid M n k) : Prop :=
  ∀ (r : Fin n) (c : Fin k),
    Int.natAbs (((a (r.castSucc, c.castSucc)).val : ℤ) + ((a (r.succ, c.succ)).val : ℤ) -
      (((a (r.castSucc, c.succ)).val : ℤ) + ((a (r.succ, c.castSucc)).val : ℤ))) = S

noncomputable def hardinA235310Count (M S n k : ℕ) : ℕ :=
  Nat.card {a : HardinA235310Grid M n k // hardinA235310Legal S a}

def wishpool_target_prop : Prop :=
  let T (n k : ℕ) : ℤ := (hardinA235310Count 5 6 n k : ℤ)
  ∀ n k : ℕ, 0 < n → 0 < k →
    (T (n + 14) k =
      4 * T (n + 13) k + 25 * T (n + 12) k - 112 * T (n + 11) k
       - 231 * T (n + 10) k + 1260 * T (n + 9) k + 875 * T (n + 8) k
       - 7280 * T (n + 7) k - 224 * T (n + 6) k + 22736 * T (n + 5) k
       - 7980 * T (n + 4) k - 36288 * T (n + 3) k + 21456 * T (n + 2) k
       + 23040 * T (n + 1) k - 17280 * T n k) ∧
    (T n (k + 14) =
      4 * T n (k + 13) + 25 * T n (k + 12) - 112 * T n (k + 11)
       - 231 * T n (k + 10) + 1260 * T n (k + 9) + 875 * T n (k + 8)
       - 7280 * T n (k + 7) - 224 * T n (k + 6) + 22736 * T n (k + 5)
       - 7980 * T n (k + 4) - 36288 * T n (k + 3) + 21456 * T n (k + 2)
       + 23040 * T n (k + 1) - 17280 * T n k)
