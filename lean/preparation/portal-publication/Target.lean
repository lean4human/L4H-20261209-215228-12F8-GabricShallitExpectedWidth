import Mathlib

/-!
Definitions adapted from TrureTuring (Apache-2.0), revision
0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5, in GreedyRenewal.lean,
CompositionInversion.lean and LargestFactorizationExpectedWidth.lean.
-/

open scoped BigOperators
open Filter Topology

/-- The paired blocks are listed from the centre outwards. -/
def GabricShallitExpectedWidth.IsBPFactorization {α : Type} (w : List α)
    (bs : List (List α)) (c : List α) : Prop :=
  (∀ b ∈ bs, b ≠ []) ∧ w = bs.reverse.flatten ++ c ++ bs.flatten

/-- Count both copies of each paired block and the centre when it is nonempty. -/
def GabricShallitExpectedWidth.bpWidth {α : Type} (bs : List (List α)) (c : List α) : ℕ :=
  2 * bs.length + if c = [] then 0 else 1

/-- The maximum width of a block palindrome factorization of the given word. -/
noncomputable def GabricShallitExpectedWidth.largestBPWidth {α : Type} (w : List α) : ℕ :=
  sSup {t : ℕ | ∃ bs c,
    GabricShallitExpectedWidth.IsBPFactorization w bs c ∧
    GabricShallitExpectedWidth.bpWidth bs c = t}

/-- The uniform mean over the words of length n on an alphabet of k letters. -/
noncomputable def GabricShallitExpectedWidth.expectedWidth (k n : ℕ) : ℝ :=
  (∑ w : Fin n → Fin k, (GabricShallitExpectedWidth.largestBPWidth (List.ofFn w) : ℝ)) /
    (k : ℝ) ^ n

/-- The entries of the OEIS A274190 triangle, padded with zeros past each row. -/
def GabricShallitExpectedWidth.a274190 : ℕ → ℕ → ℕ
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, m + 1 =>
      if m + 1 ≤ n + 1 then
        GabricShallitExpectedWidth.a274190 n m +
          GabricShallitExpectedWidth.a274190 n (2 * (m + 1))
      else 0

/-- Gabric–Shallit Conjecture 5 with the coefficients given by the reverse-row limits. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 2 ≤ k → ∃ a : ℕ → ℝ,
    (∀ d, Tendsto
      (fun N : ℕ => (GabricShallitExpectedWidth.a274190 N (N - d) : ℝ)) atTop (𝓝 (a d))) ∧
    Summable (fun i : ℕ => 2 * a (i + 1) / (k : ℝ) ^ (i + 1)) ∧
    Tendsto (fun n => GabricShallitExpectedWidth.expectedWidth k n) atTop
      (𝓝 (1 + ∑' i : ℕ, 2 * a (i + 1) / (k : ℝ) ^ (i + 1)))
