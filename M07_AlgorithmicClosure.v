(* ================================================================== *)
(* MODULE 7: Algorithmic Closure (ICB IV §7)                           *)
(*                                                                     *)
(* Prolegomena to a Theory of Algorithmic Cognition I                             *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* Definitional sharpening of the scope of the impossibility argument: *)
(* rho_eps = 0 is constitutive of algorithmic systems. Any              *)
(* implementable halting system has rho_eps = 0, by the Church-Turing  *)
(* thesis. The class to which the framework's impossibility result     *)
(* applies is therefore precisely the class of systems with            *)
(* rho_eps = 0, which by Church-Turing coincides with the class of     *)
(* implementable halting systems.                                       *)
(*                                                                     *)
(* Composing with M05c_InferenceTrilemma's halting_implies_pays_param: any  *)
(* implementable halting system is at (delta = 1, rho_eps = 0) —       *)
(* PayAtInput. This is the formal statement that algorithmic systems   *)
(* lie on the algorithmic deformation H = 1/(alpha - 1).               *)
(*                                                                     *)
(* The §7.3 random-generator rebuttal is included as a corollary: a   *)
(* random number generator cannot realize rho_eps = 1, because         *)
(* randomness IS a transition type within the implementable class      *)
(* (probabilistic transitions of a Turing machine), not outside it.    *)
(* ================================================================== *)

Require Import M05c_InferenceTrilemma.
Require Import Coq.Reals.Reals.
Require Import Coq.micromega.Lra.
Open Scope R_scope.

(* ------------------------------------------------------------------ *)
(* Implementable systems at the parametric (delta, rho_eps) level     *)
(* ------------------------------------------------------------------ *)

(* PARAMETER CLASS: Opaque predicate — characterizes implementable     *)
(* (Turing-machine-realizable) systems by their (delta, rho_eps)       *)
(* signature. Parallel to M3 and M5 Implementable, but quantified over *)
(* the parametric space directly rather than over decider functions.   *)
Parameter ImplementableSystem : R -> R -> Prop.

(* ------------------------------------------------------------------ *)
(* Church-Turing identification + framework operationalisation         *)
(* (split into two axioms for audit-trail granularity)                  *)
(* ------------------------------------------------------------------ *)

(* The axiom that previously bundled both claims has been split into    *)
(* (a) the importable Church-Turing identification, and                  *)
(* (b) the framework-specific rho_eps-closure operationalisation.       *)
(* Each carries a different vocabulary: (a) speaks the computability    *)
(* language (Turing-realisable transition class), (b) speaks the        *)
(* information-accounting language (rho_eps as binary output-residue    *)
(* marker). Separating them makes the vocabulary switch visible in the  *)
(* audit-trail. Both are Level-2 claims in the Rosetta classification   *)
(* (ICB IV §7 Theorem 7.1); (b) is the V1-abbreviated form of a         *)
(* derivation that would require binary-entropy machinery not yet built *)
(* up in the V1 Coq apparatus.                                          *)

(* PARAMETER CLASS: Opaque predicate — the structural feature of having *)
(* only deterministic and probabilistic transition types, in the sense  *)
(* of Turing-machine semantics. Implementable systems satisfy this by   *)
(* the Church-Turing thesis (next axiom). The framework operation-      *)
(* alisation then says: this structural feature implies rho_eps = 0.   *)
Parameter StructurallyAlgorithmic : R -> R -> Prop.

(* AXIOM CLASS: Imported textbook (computability) — Church-Turing       *)
(* thesis. Reference: A. M. Turing (1936), On Computable Numbers, with *)
(* an Application to the Entscheidungsproblem, Proc. London Math. Soc. *)
(* 2(42), 230-265.                                                      *)
(*                                                                     *)
(* Reading: every implementable system is realisable by a Turing       *)
(* machine, and Turing machines admit only deterministic and           *)
(* probabilistic transitions. Identification with the framework's      *)
(* StructurallyAlgorithmic predicate.                                   *)
Axiom church_turing_identification :
  forall (delta rho_eps : R),
    ImplementableSystem delta rho_eps ->
    StructurallyAlgorithmic delta rho_eps.

(* AXIOM CLASS: Framework operationalisation — Level 2 (logical       *)
(* necessity given Church-Turing, ICB IV §7 Theorem 7.1). Any system   *)
(* whose transitions are exhausted by deterministic and probabilistic  *)
(* types (i.e. that is StructurallyAlgorithmic) and that halts must    *)
(* have rho_eps = 0 — no irreducible output residue beyond inference.  *)
(* Reasoning: deterministic transitions are fully specified;           *)
(* probabilistic transitions are sampled from a well-defined           *)
(* distribution; neither produces a residue distinct from inference    *)
(* itself.                                                             *)
(*                                                                     *)
(* In ICB IV §7 this is Theorem 7.1: epsilon = 0 is constitutive for   *)
(* algorithm. The V1 Coq carries this as an axiom because the formal   *)
(* binary-entropy / MaxEnt machinery needed for the full derivation    *)
(* (Rice question -> 1-bit Halting Bit -> conservation -> rho_eps = 0  *)
(* for algorithms) is not yet built up. A V2 / CSI-Architecture        *)
(* refactor would reduce this axiom to a theorem.                      *)
Axiom algorithmic_rho_eps_closure :
  forall (delta rho_eps : R),
    StructurallyAlgorithmic delta rho_eps ->
    delta + rho_eps <> 0 ->
    rho_eps = 0.

(* Composed THEOREM (previously an axiom). The full algorithmic        *)
(* closure: implementable + halting → rho_eps = 0. Now derived as the  *)
(* composition of CT identification and rho_eps closure. The audit     *)
(* trail shows both contributors separately.                            *)
Theorem algorithmic_closure_axiom :
  forall (delta rho_eps : R),
    ImplementableSystem delta rho_eps ->
    delta + rho_eps <> 0 ->
    rho_eps = 0.
Proof.
  intros d e Himp Hne.
  apply (algorithmic_rho_eps_closure d e).
  - apply church_turing_identification. exact Himp.
  - exact Hne.
Qed.

(* Backward-compatible alias retained for downstream theorems and       *)
(* commentary that still reference the Church-Turing label. *)
Definition church_turing := algorithmic_closure_axiom.

(* ------------------------------------------------------------------ *)
(* Algorithmic Closure (ICB IV §7.2 Theorem 7.1)                       *)
(* ------------------------------------------------------------------ *)

(* Algorithmic Closure: rho_eps = 0 is constitutive of algorithm. An   *)
(* algorithm that does not collapse entropy to zero, that retains a    *)
(* residuum, that deliberately decides rather than concludes, is by    *)
(* definition not an algorithm. This is the framework's definitional  *)
(* sharpening of the scope of the impossibility argument.              *)
Theorem algorithmic_closure :
  forall (delta rho_eps : R),
    ImplementableSystem delta rho_eps ->
    delta + rho_eps <> 0 ->
    rho_eps = 0.
Proof. exact church_turing. Qed.

(* ------------------------------------------------------------------ *)
(* Composition with the Trilemma: PayAtInput is the algorithmic regime *)
(* ------------------------------------------------------------------ *)

(* Combining algorithmic_closure with halting_implies_pays_param: any  *)
(* implementable halting system that satisfies the framework's         *)
(* structural premises (discreteness, conservation) is at exactly      *)
(* (delta = 1, rho_eps = 0) — the PayAtInput resolution. This is the  *)
(* formal statement that algorithmic systems are bound to the          *)
(* algorithmic deformation H = 1/(alpha - 1).                          *)
Theorem implementable_halting_is_pay_at_input :
  forall (delta rho_eps : R),
    discrete delta -> discrete rho_eps -> conserved delta rho_eps ->
    ImplementableSystem delta rho_eps ->
    delta + rho_eps <> 0 ->
    delta = 1 /\ rho_eps = 0.
Proof.
  intros d e Hd He Hc Himp Hne.
  pose proof (algorithmic_closure d e Himp Hne) as Heps.
  pose proof (halting_implies_pays_param d e Hd He Hc Hne) as Hsum.
  split.
  - rewrite Heps in Hsum. lra.
  - exact Heps.
Qed.

(* ------------------------------------------------------------------ *)
(* The Random Generator Rebuttal (ICB IV §7.3)                        *)
(* ------------------------------------------------------------------ *)

(* Common objection: use a random number generator for the final bit  *)
(* — that gives the system the missing rho_eps = 1 capacity.           *)
(*                                                                     *)
(* This theorem makes the framework's response explicit: random        *)
(* generators are themselves Turing-realisable (as probabilistic       *)
(* transitions), hence Implementable, hence subject to algorithmic    *)
(* closure. Adding a random source does not move the system out of    *)
(* the implementable class — it merely adds a probabilistic transition*)
(* type within it. The conclusion is direct: no implementable halting *)
(* system, with or without RNG, has rho_eps = 1.                        *)
(*                                                                     *)
(* The argument has substance precisely because algorithmic            *)
(* decidability is a strict subset of mathematical existence: an      *)
(* "RNG" that escaped the implementable class would have to be a      *)
(* physical-oracle source outside the algorithmic world entirely      *)
(* (e.g. a true non-algorithmic randomness source from physics). Such *)
(* a source is, by construction, a non-algorithmic component — which  *)
(* would put the system in CSI territory (Volume 2), not in           *)
(* autonomous algorithmic AGI.                                          *)
(*                                                                     *)
(* Formally: no implementable halting system has rho_eps = 1.           *)
Theorem random_generator_not_complementary :
  forall (delta rho_eps : R),
    ImplementableSystem delta rho_eps ->
    delta + rho_eps <> 0 ->
    rho_eps <> 1.
Proof.
  intros d e Himp Hne Heq.
  pose proof (algorithmic_closure d e Himp Hne) as H0.
  rewrite Heq in H0. lra.
Qed.

(* ------------------------------------------------------------------ *)
(* Reading                                                              *)
(* ------------------------------------------------------------------ *)

(* The contribution of this module to the impossibility argument:      *)
(*                                                                     *)
(*   (i)   it sharpens the scope of algorithmic to the precise         *)
(*         parametric class rho_eps = 0;                                *)
(*                                                                     *)
(*  (ii)   it identifies that class with the implementable halting     *)
(*         class via Church-Turing;                                     *)
(*                                                                     *)
(* (iii)   it forecloses the random-generator rebuttal: randomness is *)
(*         within the implementable class, not a way to step outside  *)
(*         it.                                                          *)
(*                                                                     *)
(* Combined with Modules 3 (frame_adequacy_undecidable), 4              *)
(* (every_model_has_failure_regime), 5 (chaitin_self_blindness), and  *)
(* the Trilemma + M03b_RiceQuestion, this module sets up the AGI corollary:*)
(* any autonomous algorithmic system is at PayAtInput, and the          *)
(* PayAtInput regime carries the boundary at alpha = 1 derived in      *)
(* Modules 4 and 6.                                                     *)
