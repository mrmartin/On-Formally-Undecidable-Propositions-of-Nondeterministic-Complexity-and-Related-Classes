import Foundation.FirstOrder.Incompleteness.Examples

/-!
# Regeneration: Iterated Incompleteness

Extending a theory T by its consistency statement Con(T) produces a strictly
stronger theory T' = T + Con(T). But T' is still incomplete: it has its own
independent sentence. The diagonal construction regenerates at every level.

This formalizes Section 4 ("upward propagation") of the paper.
-/

open LO LO.Entailment LO.FirstOrder LO.FirstOrder.Arithmetic

/-! ## Strict extension hierarchy -/

/-- PA is strictly weaker than PA + Con(PA). Adding the consistency statement
    genuinely extends the theory. -/
theorem pa_strictly_weaker_than_pa_con : 𝗣𝗔 ⪱ 𝗣𝗔 + 𝗣𝗔.Con := inferInstance

/-- PA + Con(PA) is itself strictly weaker than the theory obtained by adding
    its own inconsistency statement. The incompleteness regenerates. -/
theorem pa_con_strictly_extends : 𝗣𝗔 + 𝗣𝗔.Con ⪱ 𝗣𝗔 + 𝗣𝗔.Con + (𝗣𝗔 + 𝗣𝗔.Con).Incon :=
  inferInstance

/-! ## The consistency statement is independent -/

/-- The consistency statement Con(T) is independent from T, for any
    Σ₁-sound, Δ₁-definable T extending IΣ₁. This is Gödel's Second
    Incompleteness Theorem. -/
theorem consistency_independent
    (T : Theory ℒₒᵣ) [T.Δ₁] [𝗜𝚺₁ ⪯ T] [ArithmeticTheory.SoundOnHierarchy T 𝚺 1] :
    Independent T ↑T.consistent :=
  inconsistent_independent T

/-- The consistency statement is unprovable (one half of independence).
    This is the classical statement of Gödel's Second Incompleteness Theorem. -/
theorem consistency_unprovable
    (T : Theory ℒₒᵣ) [T.Δ₁] [𝗜𝚺₁ ⪯ T] [Consistent T] :
    T ⊬ ↑T.consistent :=
  consistent_unprovable T
