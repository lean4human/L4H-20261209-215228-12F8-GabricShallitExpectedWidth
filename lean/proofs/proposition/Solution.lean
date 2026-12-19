-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S1.Words.BlockPalindromes.LargestFactorizationExpectedWidth

/-- The frozen triangle and the TrureTuring triangle satisfy the same recursion. -/
private theorem a274190_bridge : ∀ n m : ℕ,
    GabricShallitExpectedWidth.a274190 n m =
      D5.S1.Words.BlockPalindromes.CompositionInversion.a274190 n m
  | _, 0 => by
    rw [GabricShallitExpectedWidth.a274190, D5.S1.Words.BlockPalindromes.CompositionInversion.a274190]
  | 0, _ + 1 => by
    rw [GabricShallitExpectedWidth.a274190, D5.S1.Words.BlockPalindromes.CompositionInversion.a274190]
  | n + 1, m + 1 => by
    rw [GabricShallitExpectedWidth.a274190, D5.S1.Words.BlockPalindromes.CompositionInversion.a274190,
      a274190_bridge n m, a274190_bridge n (2 * (m + 1))]

theorem wishpool_solution : wishpool_target_prop := by
  intro k hk
  obtain ⟨a, ha, hs, hw⟩ :=
    D5.S1.Words.BlockPalindromes.LargestFactorizationExpectedWidth.result k hk
  refine ⟨a, ?_, hs, hw⟩
  intro d
  simpa only [a274190_bridge] using ha d
