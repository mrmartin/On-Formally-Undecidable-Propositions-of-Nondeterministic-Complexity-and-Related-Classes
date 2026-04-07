import NP_Undecidable.CompletenessTriple
import Foundation.FirstOrder.Incompleteness.GödelRosser

/-!
# The Impossibility Theorem

Core result: no Completeness Triple captures all arithmetic truths.

For any Σ₁-sound theory T extending R₀, Gödel's First Incompleteness Theorem
produces a sentence that is true in ℕ but unprovable in T. This sentence lies
outside any set S ⊆ Thm(T), and a fortiori outside any set defined by bounded
proof search.

The NP biconditional, instantiated with proof-checking for T, asserts that
bounded provability captures truth. Gödel's theorem says it does not.
-/

open LO LO.Entailment LO.FirstOrder LO.FirstOrder.Arithmetic

/-! ## The true-but-unprovable sentence -/

/-- For any Σ₁-sound, Δ₁-definable theory T extending R₀, there exists a sentence
    that is true in ℕ but not provable in T. This is Gödel's First Incompleteness
    Theorem as stated in the Foundation library. -/
theorem true_but_unprovable
    (T : ArithmeticTheory) [T.Δ₁] [𝗥₀ ⪯ T] [T.SoundOnHierarchy 𝚺 1] :
    ∃ σ : Sentence ℒₒᵣ, ℕ ⊧ₘ σ ∧ T ⊬ σ :=
  exists_true_but_unprovable_sentence T

/-! ## Incompleteness of all sufficiently strong theories -/

/-- For any consistent, Δ₁-definable theory T extending IΣ₁, T is incomplete:
    there exists a sentence that is neither provable nor refutable in T.
    This is the Gödel-Rosser incompleteness theorem. -/
theorem arithmetic_incomplete
    (T : Theory ℒₒᵣ) [T.Δ₁] [𝗜𝚺₁ ⪯ T] [Consistent T] :
    Incomplete T :=
  incomplete' T

/-! ## Impossibility of a Completeness Triple for arithmetic truth -/

/-- No ArithmeticCompletenessTriple can be instantiated with a theory's provability
    relation while capturing all arithmetic truths. Any such triple must include
    in its domain all true sentences; but Gödel's theorem produces a true sentence
    with no proof in any fixed theory, hence with no witness under any R that only
    accepts valid proofs.

    Concretely: given any Σ₁-sound T ⊇ R₀ and any ArithmeticCompletenessTriple,
    the triple's completeness claim (every truth has a bounded witness) is false,
    because the Gödel sentence is true but has no T-proof at all. -/
theorem no_arithmetic_completeness_triple
    (T : ArithmeticTheory) [T.Δ₁] [𝗥₀ ⪯ T] [T.SoundOnHierarchy 𝚺 1]
    (H : ArithmeticCompletenessTriple)
    (H_provable : ∀ (w x : Sentence ℒₒᵣ), H.R w x → T ⊢ x) :
    False := by
  obtain ⟨σ, σ_true, σ_unprov⟩ := exists_true_but_unprovable_sentence T
  obtain ⟨w, _, hw⟩ := H.complete σ σ_true
  exact σ_unprov (H_provable w σ hw)

/-- Simplified core impossibility: for any Σ₁-sound T ⊇ R₀, the set of T-provable
    sentences is a proper subset of arithmetic truth. No "bounded proof search"
    can bridge the gap. -/
theorem provable_proper_subset_of_truth
    (T : ArithmeticTheory) [T.Δ₁] [𝗥₀ ⪯ T] [T.SoundOnHierarchy 𝚺 1] :
    ∃ σ : Sentence ℒₒᵣ, ℕ ⊧ₘ σ ∧ T ⊬ σ :=
  exists_true_but_unprovable_sentence T
