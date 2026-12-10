import Mathlib

/-- The gcd of a natural number and its Euler totient. -/
def A129598Position.g (m : ℕ) : ℕ :=
  Nat.gcd m (Nat.totient m)

/-- The greatest prime factor, with fallback zero for an empty factor list. -/
def A129598Position.greatestPrimeFactor (n : ℕ) : ℕ :=
  n.primeFactorsList.getLastD 0

/-- OEIS A129598, with initial value two. -/
def A129598Position.a (n : ℕ) : ℕ :=
  if n = 1 then 2 else n * A129598Position.greatestPrimeFactor n

/-- OEIS A050399 as a least positive preimage, with fallback zero. -/
noncomputable def A129598Position.b (n : ℕ) : ℕ := by
  classical
  exact if h : ∃ m : ℕ, 0 < m ∧ A129598Position.g m = n then Nat.find h else 0

/-- Membership in OEIS A089966. -/
def A129598Position.inA089966 (n : ℕ) : Prop :=
  n = 1 ∨
    (0 < n ∧ n.primeFactors.card = A129598Position.greatestPrimeFactor n % n.minFac)

/-- Karttunen's conjecture on the positions at which A129598 and A050399 differ. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 < n → ((A129598Position.a n ≠ A129598Position.b n) ↔ A129598Position.inA089966 n)
