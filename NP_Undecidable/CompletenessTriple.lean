import Foundation.FirstOrder.Incompleteness.First

/-!
# The Completeness Triple (Hilbert Triple)

The abstract structure that the NP biconditional demands for each member language:
a decidable checking relation R, a bounding function, and the biconditional
asserting that membership ↔ existence of a bounded witness passing R.

This is the same structure Hilbert demanded for all of mathematics.
-/

open LO LO.Entailment LO.FirstOrder LO.FirstOrder.Arithmetic

/-- A "Completeness Triple" over a type α consists of:
    - A set S of "true" elements
    - A decidable binary checking relation R(witness, candidate)
    - A bounding function and a size function on witnesses
    - Soundness: R(w, x) → x ∈ S
    - Completeness: x ∈ S → ∃ w, size(w) ≤ bound(x) ∧ R(w, x)

    This is the abstract structure that the NP definition requires for each
    member language. It is also exactly the structure of Hilbert's Program:
    a sound, complete, decidable proof system. -/
structure CompletenessTriple (α : Type*) where
  S : Set α
  R : α → α → Prop
  R_dec : DecidableRel R
  bound : α → ℕ
  size : α → ℕ
  sound : ∀ (w x : α), R w x → x ∈ S
  complete : ∀ (x : α), x ∈ S → ∃ w, size w ≤ bound x ∧ R w x

/-- A Completeness Triple over sentences of arithmetic, where S is the set of
    all arithmetic truths (sentences true in the standard model ℕ). -/
structure ArithmeticCompletenessTriple where
  R : Sentence ℒₒᵣ → Sentence ℒₒᵣ → Prop
  R_dec : DecidableRel R
  bound : Sentence ℒₒᵣ → ℕ
  size : Sentence ℒₒᵣ → ℕ
  sound : ∀ (w x : Sentence ℒₒᵣ), R w x → ℕ ⊧ₘ x
  complete : ∀ (x : Sentence ℒₒᵣ), ℕ ⊧ₘ x → ∃ w, size w ≤ bound x ∧ R w x
