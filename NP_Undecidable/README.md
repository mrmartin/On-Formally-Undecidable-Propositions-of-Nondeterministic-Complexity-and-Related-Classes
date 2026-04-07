# Formal Verification: The Impossibility of a Complete Hilbert Triple for Arithmetic

This is a machine-checked Lean 4 proof accompanying the paper
*"On Formally Undecidable Propositions of Nondeterministic Complexity and Related Classes."*

## What is being proved

The paper identifies an abstract structure at the heart of the NP definition.
For each language L in NP, the definition requires a polynomial-time checking
relation R and a constant k such that:

    w in L  iff  there exists y with |y| <= |w|^k and R(w, y)

This biconditional simultaneously demands three properties of R with respect
to L: **soundness** (R accepts only genuine members), **completeness** (every
member has a bounded witness), and **decidability** (R is computable in
polynomial time). The paper calls this triple the same structure Hilbert
demanded for all of mathematics: a sound, complete, decidable proof system.

The paper then observes that Godel's proof-checking relation ProofOf_T is
polynomial-time, and therefore fits inside the NP definition as a valid
instantiation of R. When R = ProofOf_T, the biconditional asserts that
bounded provability captures truth. Godel's First Incompleteness Theorem
says it does not: for any consistent, recursively axiomatizable theory T
interpreting Robinson arithmetic, there exists a sentence G_T that is true
but has no T-proof at all -- not merely no short proof, but no proof of any
length. This sentence lies outside every L_k, for every k.

This formalization proves three things:

1. **Impossibility.** For any sufficiently strong theory T, there exist true
   arithmetic sentences that T cannot prove. No decidable checking relation
   R, paired with any bound, can make the biconditional hold over all
   arithmetic truths. (Theorems `true_but_unprovable`,
   `no_arithmetic_completeness_triple`, `provable_proper_subset_of_truth`)

2. **Incompleteness.** For any consistent theory T extending ISigma_1, there
   exists a sentence that is neither provable nor refutable in T. The theory
   is incomplete. (Theorem `arithmetic_incomplete`)

3. **Regeneration.** Extending T to T' = T + Con(T) produces a strictly
   stronger theory, but T' has its own independent sentence. No finite ascent
   through the hierarchy resolves the defect. (Theorems
   `pa_strictly_weaker_than_pa_con`, `pa_con_strictly_extends`,
   `consistency_independent`, `consistency_unprovable`)

## What it uses

The proofs build on the
[FormalizedFormalLogic/Foundation](https://github.com/FormalizedFormalLogic/Foundation)
library (pinned to commit `956c5a2`), which contains sorry-free, machine-checked
proofs of Godel's First and Second Incompleteness Theorems for arithmetic.

The key results from Foundation that this project invokes:

| Foundation theorem                    | What it says                                                                                     |
| ------------------------------------- | ------------------------------------------------------------------------------------------------ |
| `exists_true_but_unprovable_sentence` | For any Sigma_1-sound T extending R_0, there exists sigma true in N with T not proving sigma     |
| `incomplete'`                         | For any consistent T extending ISigma_1, T is incomplete (Godel-Rosser)                          |
| `inconsistent_independent`            | Con(T) is independent from T (Godel's Second Incompleteness Theorem)                             |
| `consistent_unprovable`               | T does not prove Con(T)                                                                          |
| PA extension instances                | PA is strictly weaker than PA + Con(PA), and the hierarchy regenerates                           |

No part of the formalization uses `sorry`. The axiom status of each theorem:

- `true_but_unprovable`, `arithmetic_incomplete`, `no_arithmetic_completeness_triple`,
  `consistency_independent`, `consistency_unprovable`: depend only on the three
  standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). **Fully proved.**

- `pa_strictly_weaker_than_pa_con`, `pa_con_strictly_extends`: additionally
  depend on `PA_delta1Definable`, an axiom in Foundation asserting that PA is
  Delta_1-definable. This is mathematically uncontroversial but not yet proved
  in the library.

## How the proof is structured

```
CompletenessTriple.lean          Impossibility.lean              Regeneration.lean
─────────────────────           ─────────────────────           ─────────────────────
Defines the abstract            Proves the impossibility:       Proves the defect
"Completeness Triple"           no such triple captures         regenerates under
structure:                      arithmetic truth.               theory extension.
                                                                 
  S   : a set of sentences        true_but_unprovable            pa_strictly_weaker_than_pa_con
  R   : a checking relation        (Godel sentence exists)        (PA < PA + Con(PA))
  dec : R is decidable                                            
  bnd : a bound on witness size   no_arithmetic_completeness     pa_con_strictly_extends
  snd : R(w,x) -> x in S           _triple                       (PA+Con(PA) < ...)
  cmp : x in S -> exists w...      (the triple is impossible)    
                                                                 consistency_independent
Also defines the arithmetic     arithmetic_incomplete             (Con(T) independent from T)
specialization where S is         (T is incomplete)
the set of true sentences                                        consistency_unprovable
in the standard model N.        provable_proper_subset            (T does not prove Con(T))
                                  _of_truth
                                  (Thm(T) < Truth)
```

### CompletenessTriple.lean

Defines two structures. `CompletenessTriple` is the abstract version,
parameterized over an arbitrary type: a set S, a decidable relation R, a
bound, and the soundness/completeness conditions. `ArithmeticCompletenessTriple`
is the specialization where the type is `Sentence L_OR` (sentences of
first-order arithmetic) and S is the set of sentences true in the standard
model N.

These definitions correspond to the structure identified in Section 2 of the
paper ("What the Biconditional Demands") and the table in Section 4
("The Structural Identification with Hilbert's Program").

### Impossibility.lean

The central file. The key theorem is `no_arithmetic_completeness_triple`:

> Given any Sigma_1-sound theory T extending R_0, and any
> `ArithmeticCompletenessTriple` whose checking relation R only accepts
> valid T-proofs (i.e., R(w, x) implies T proves x), derive `False`.

The proof is three lines:
1. Godel's theorem (`exists_true_but_unprovable_sentence`) produces a sentence
   sigma that is true in N but not provable in T.
2. The triple's completeness says sigma (being true) has a bounded witness w
   with R(w, sigma).
3. The hypothesis that R only accepts valid proofs gives T proves sigma --
   contradicting unprovability.

This corresponds to Section 4 of the paper. The Godel sentence has no T-proof
at all, so it lies outside every L_k = { phi : exists pi, |pi| <= |phi|^k
and ProofOf_T(pi, phi) }, regardless of the bound k. The biconditional
"phi in L_k iff exists pi ..." is satisfied only because L_k is defined
to exclude the problematic sentences. But arithmetic truth is not so carved:
the Godel sentence is true, and no bounded proof search finds it.

### Regeneration.lean

Formalizes the "upward propagation" argument from Section 4 of the paper.
The consistency statement Con(PA) is independent from PA (neither provable
nor refutable). Adding it to PA produces a strictly stronger theory PA + Con(PA).
But this new theory has its own consistency statement, which is again
independent. The diagonal construction regenerates at every level of the
hierarchy.

## Correspondence to the paper

| Paper section                                    | Lean file / theorem                         |
| ------------------------------------------------ | ------------------------------------------- |
| Section 2: "What the Biconditional Demands"      | `CompletenessTriple.lean` (structure defs)  |
| Section 3: ProofOf is polynomial-time            | (not formalized; complexity is out of scope)|
| Section 4: Instantiation with ProofOf            | `Impossibility.lean` (H_provable premise)   |
| Section 4: "The Defect at the Class Level"       | `no_arithmetic_completeness_triple`         |
| Section 4: Thm(T) < Truth                        | `provable_proper_subset_of_truth`           |
| Section 4: "Upward propagation"                  | `Regeneration.lean`                         |
| Section 4: "Structural Identification"           | `CompletenessTriple` = Hilbert's triple     |
| Section 5: Cook-Reckhow connection               | (not formalized; requires propositional proof systems) |

## What is not formalized

- **That ProofOf_T is polynomial-time** (Section 3). This would require a
  formal model of computation with polynomial-time bounds, which does not
  exist in any Lean library. The paper's argument at this step is standard
  and uncontroversial.

- **The Cook-Reckhow connection** (Section 5). This would require propositional
  proof system formalization, which does not exist in Lean.

- **The philosophical claim** that NP's definition is "defective." This is an
  interpretive claim about the meaning of a mathematical definition, not a
  theorem. The formalization demonstrates the mathematical core: the structure
  the paper identifies as isomorphic to NP's biconditional is subject to
  Godel's impossibility.

## Building

Requires [elan](https://github.com/leanprover/elan) (the Lean version manager).

```bash
# From this directory:
lake update          # fetch dependencies (~2 min)
                     # also downloads mathlib cache automatically (~10 min)
lake build           # compile Foundation + project (~15-60 min first time)
```

The first build compiles the Foundation library from source. Subsequent builds
are incremental and take only seconds.

## Axiom audit

To verify the axioms used by each theorem:

```bash
cat > /tmp/audit.lean << 'EOF'
import NP_Undecidable
#print axioms true_but_unprovable
#print axioms arithmetic_incomplete
#print axioms no_arithmetic_completeness_triple
#print axioms pa_strictly_weaker_than_pa_con
#print axioms consistency_independent
#print axioms consistency_unprovable
EOF
lake env lean /tmp/audit.lean
```

Expected output: all theorems depend only on `propext`, `Classical.choice`,
and `Quot.sound`, except the PA-specific regeneration theorems which additionally
use Foundation's `PA_delta1Definable` axiom.
