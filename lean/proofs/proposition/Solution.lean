-- trureturing-ref: 2c59c13aa5f9f7bccf16b802de9a1d3fc22cc71f
import Target
import D5.S1.Dynamics.Symbolic.PermutativeLifts.UniversalRefutation
import D5.S1.Dynamics.Symbolic.PermutativeLifts.BalancedRegularRefutation

open SymbolicDynamics.FullShift
open D5.S1.Dynamics.Symbolic.PermutativeLifts

private theorem kang_jager_lift_bridge {A : Type} [TopologicalSpace A]
    {Y : Subshift A ℤ} (hY : KangJager.HasMinimalLift Y) :
    ∃ (k : ℕ) (h : (Fin (k + 2) → A) → A),
      BipermutativeLift.Bipermutative h ∧
        ∀ x : BipermutativeLift.LiftPoint h Y,
          DenseRange (fun g : ℤ => UniversalRefutation.translateLift Y g x) := by
  obtain ⟨k, h, ⟨hright, hleft⟩, _, horbit⟩ := hY
  exact ⟨k, h, ⟨hright, hleft⟩, horbit⟩

private theorem kang_jager_minimal_of_strict_lift {A : Type} [TopologicalSpace A]
    {Y : Subshift A ℤ} (hY : KangJager.HasStrictlyErgodicLift Y) :
    KangJager.HasMinimalLift Y := by
  obtain ⟨k, h, hperm, hstrict⟩ := hY
  exact ⟨k, h, hperm, hstrict.1⟩

theorem kang_jager_minimal_branch_disproof : ¬ KangJager.MinimalBranch := by
  intro h
  apply UniversalRefutation.result
  intro A _ _ _ _ Y hnonempty horbit
  exact kang_jager_lift_bridge (h A Y ⟨hnonempty, horbit⟩)

private theorem kang_jager_balanced_obstruction :
    ¬ (∀ Y : Subshift Bool ℤ, KangJager.Toeplitz Y →
      KangJager.StrictlyErgodic Y.mapsTo → KangJager.HasMinimalLift Y) := by
  intro h
  apply BalancedRegularRefutation.result
  intro Y hnonempty horbit hunique hregular
  obtain ⟨y, hmem, hcoordinates, haperiodic, hclosure, _⟩ := hregular
  exact kang_jager_lift_bridge (h Y ⟨y, hmem, hcoordinates, haperiodic, hclosure⟩
    ⟨⟨hnonempty, horbit⟩, hunique⟩)

theorem kang_jager_strictly_ergodic_branch_disproof : ¬ KangJager.StrictlyErgodicBranch := by
  intro h
  apply kang_jager_balanced_obstruction
  intro Y _ hstrict
  exact kang_jager_minimal_of_strict_lift (h Bool Y hstrict)

theorem kang_jager_minimal_toeplitz_branch_disproof : ¬ KangJager.MinimalToeplitzBranch := by
  intro h
  apply kang_jager_balanced_obstruction
  intro Y htoeplitz hstrict
  exact h Bool Y htoeplitz hstrict.1

theorem kang_jager_strictly_ergodic_toeplitz_branch_disproof :
    ¬ KangJager.StrictlyErgodicToeplitzBranch := by
  intro h
  apply kang_jager_balanced_obstruction
  intro Y htoeplitz hstrict
  exact kang_jager_minimal_of_strict_lift (h Bool Y htoeplitz hstrict)

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  exact kang_jager_strictly_ergodic_toeplitz_branch_disproof h.2.2.2
