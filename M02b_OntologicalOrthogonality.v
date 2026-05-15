(* ================================================================== *)
(* MODULE: Ontological Orthogonality                                   *)
(*                                                                     *)
(* Prolegomena to a Theory of Algorithmic Cognition I                             *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* Formalizes the structural core of                                   *)
(*   - ICB III, Theorem 5 (Ontological Orthogonality), and             *)
(*   - ICB II, Proposition 7.2 (Scaling Irrelevance at the Boundary). *)
(*                                                                     *)
(* Both results live in the same place: the system's representational *)
(* closure, viewed as an aspect-set of the modeled, is strictly       *)
(* smaller than the modeled itself by foundational_asymmetry.         *)
(* Therefore any subset S of that closure misses an aspect of the     *)
(* modeled. This is true regardless of how S is generated: by search, *)
(* by training, by Bayesian updates, by scale.                         *)
(*                                                                     *)
(* On framing: ICB II §7.1.4 phrases this probabilistically as        *)
(* P(frame transcendence | B) = 0 for every finite budget B. ICB III *)
(* §5 sharpens the framing: it is not that frame-transcendent events *)
(* are unlikely under the system's distribution; they lie outside the *)
(* support of the distribution entirely. The system does not assign  *)
(* low probability to such events — it has no probability to assign. *)
(* The σ-algebra over which the system's distribution is defined     *)
(* does not contain them.                                              *)
(*                                                                     *)
(* This module formalizes the structural fact that the probabilistic *)
(* statement supervenes on. We do not introduce a measure structure  *)
(* on aspect space; we prove the underlying set-theoretic            *)
(* impossibility, which is what makes the probabilistic reading      *)
(* unavoidable under any reasonable measure-theoretic instantiation. *)
(* ================================================================== *)

Require Import M01_FoundationalAsymmetry.
Require Import M02_AlgorithmicSpecialization.
Require Import Coq.Reals.Reals.
Open Scope R_scope.

(* ------------------------------------------------------------------ *)
(* The main theorem                                                    *)
(* ------------------------------------------------------------------ *)

(* Read S as the set of aspects the system can address: its support *)
(* in the probabilistic sense, or its explored hypothesis set in    *)
(* the search-procedure sense. The premise says S stays              *)
(* within the system's representational closure: every aspect S can  *)
(* address is one the frame approximates within tolerance eps. The   *)
(* conclusion says S is missing at least one aspect of the modeled. *)
(*                                                                     *)
(* Mapping to ICB III §5:                                            *)
(*   S                            ↔  D_sys (support of the           *)
(*                                          system's distribution)   *)
(*   contains_aspect omega D a eps  ↔  a ∈ Closure(Σ)               *)
(*   the missing aspect a          ↔  the witness in E_new \ D_sys   *)
(*   ~ S a                          ↔  a ∉ D_sys                     *)
(*                                                                     *)
(* The ICB III conclusion D_sys ∩ E_new = ∅ is recovered by reading *)
(* ¬S a as "a is not in the system's support" while aspect_of a      *)
(* (alg_modeled D) certifies a as a real aspect of the modeled       *)
(* domain (a member of E_new in ICB III's notation). *)
Theorem ontological_orthogonality :
  forall (omega : Frame) (D : AlgDomain) (eps : R)
         (S : Aspect -> Prop),
    (forall a, S a -> contains_aspect omega D a eps) ->
    exists a, aspect_of a (alg_modeled D) /\ ~ S a.
Proof.
  intros omega D eps S Hclosed.
  destruct (frame_asymmetry omega D eps) as [a [Hin Hnot]].
  exists a. split.
  - exact Hin.
  - intros HSa. apply Hnot.
    unfold contains_aspect.
    intros d Hman.
    pose proof (Hclosed a HSa) as Hcontain.
    unfold contains_aspect in Hcontain.
    apply Hcontain. exact Hman.
Qed.

(* ------------------------------------------------------------------ *)
(* Corollary: Scaling Irrelevance at the Boundary (ICB II §7.1.4)     *)
(* ------------------------------------------------------------------ *)

(* Now read S as a budget-parametrized search: S B is the aspect set *)
(* the system addresses under computational budget B. The premise   *)
(* says every budget keeps the search within the closure — which is *)
(* the standing fact about algorithmic systems: search refines the  *)
(* policy over (Σ, R), it does not add primitives to Σ.              *)
(*                                                                     *)
(* The conclusion: there exists a single aspect of the modeled that *)
(* is missed by every budget. Increasing B to B' to B'' enlarges    *)
(* the explored set within the closure, but the missing aspect lies *)
(* outside the closure and is therefore missing at every budget.     *)
(*                                                                     *)
(* This is ICB II's Corollary 7.3 in structural form: the boundary  *)
(* is fixed under scaling. The aspect that is missing is the same   *)
(* aspect at every budget; it is not the case that something is     *)
(* missing at B while something else is missing at B-prime. A single*)
(* concrete witness of frame inadequacy persists across all finite  *)
(* budgets. *)
Corollary scaling_does_not_help :
  forall (omega : Frame) (D : AlgDomain) (eps : R)
         (S : nat -> Aspect -> Prop),
    (forall B a, S B a -> contains_aspect omega D a eps) ->
    exists a, aspect_of a (alg_modeled D) /\ forall B, ~ S B a.
Proof.
  intros omega D eps S Hclosed.
  pose (U := fun a => exists B, S B a).
  assert (HU_closed : forall a, U a -> contains_aspect omega D a eps).
  { intros a [B HB]. apply (Hclosed B). exact HB. }
  destruct (ontological_orthogonality omega D eps U HU_closed)
    as [a [Hin HnotU]].
  exists a. split.
  - exact Hin.
  - intros B HSB. apply HnotU. exists B. exact HSB.
Qed.

(* ------------------------------------------------------------------ *)
(* Reading: why this kills the scaling rebuttal                        *)
(* ------------------------------------------------------------------ *)

(* The most common rebuttal to the ICB impossibility argument is    *)
(* the claim that current systems cannot do frame transcendence but *)
(* with enough compute, data, or parameters they will. Proposition  *)
(* 7.2 of ICB II refutes this in probabilistic language; Theorem 5  *)
(* of ICB III refutes it in set-theoretic language. The two are the *)
(* same claim at different levels of precision.                     *)
(*                                                                     *)
(* The structural content, made formal here:                         *)
(*   foundational_asymmetry → some aspect of the modeled is outside *)
(*     the frame's representational closure                          *)
(*   any finite-budget search stays within the closure (premise)    *)
(*   → the missing aspect is missed at every budget                  *)
(*                                                                     *)
(* Plain language: scaling moves the system's probability mass      *)
(* around within its support; it cannot enlarge the support past    *)
(* the closure. Therefore the shorthand reading P = 0 is misleading.*)
(* The precise statement is that frame-transcendent aspects are not *)
(* in the sigma-algebra over which the system's probability measure *)
(* is defined. They are not unlikely under the distribution; they   *)
(* are unaddressable by it.                                          *)
(*                                                                     *)
(* This is what ICB III calls Ontological Orthogonality: the        *)
(* system and the frame-transcendent event do not share a space    *)
(* in which probability can be computed at all. Scaling within     *)
(* that space is irrelevant to whether the event lies inside it.   *)
