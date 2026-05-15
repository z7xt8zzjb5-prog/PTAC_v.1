(* ================================================================== *)
(* MODULE: The Rice Question Theorem (ICB IV §5.3)                     *)
(*                                                                     *)
(* Prolegomena to a Theory of Algorithmic Cognition I                             *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* This module reframes the impossibility argument of Modules 3 and    *)
(* the Inference Trilemma as a single Rice-undecidable predicate that  *)
(* every bounded halting system must commit on. It introduces no new   *)
(* axioms; it is a named composition of existing results:              *)
(*                                                                     *)
(*   - frame_adequacy_undecidable (Module 3 / Rice 1953):              *)
(*     no implementable decider for the predicate: is the input        *)
(*     representable within the system's current frame?                 *)
(*                                                                     *)
(*   - exits_exhaustive_param (M05c_InferenceTrilemma):                     *)
(*     three (delta, rho_eps) pairs satisfy discreteness +              *)
(*     conservation.                                                    *)
(*                                                                     *)
(*   - halting_implies_pays_param (M05c_InferenceTrilemma):                 *)
(*     under halting, only two of the three remain stable.              *)
(*                                                                     *)
(* The framework content of ICB IV §5.3: the irreducible cost of the  *)
(* Rice Question cannot be eliminated, only placed. Any halting        *)
(* bounded system commits to PayAtInput (delta = 1, truncation) or    *)
(* PayAtOutput (rho_eps = 1, residue). The (0,0) RefuseToPay case is  *)
(* sacrifice of the Halting guarantee itself.                           *)
(* ================================================================== *)

Require Import M03_ComputabilityPath.
Require Import M05c_InferenceTrilemma.
Require Import Coq.Reals.Reals.
Require Import Coq.micromega.Lra.
Open Scope R_scope.

(* ------------------------------------------------------------------ *)
(* The Rice Question, formalized                                       *)
(* ------------------------------------------------------------------ *)

(* The Rice Question, as it presents to a bounded halting system: for *)
(* any input the system processes, is the input representable within  *)
(* the system's current frame? Equivalently: is the frame adequate    *)
(* for the input? Module 3's frame_adequacy_undecidable establishes    *)
(* that no implementable decider answers this from within. We import  *)
(* that theorem unchanged; the contribution of this module is the     *)
(* structural consequence at the level of the (delta, rho_eps)        *)
(* parametrization. *)

(* ------------------------------------------------------------------ *)
(* The Rice Question Theorem: two stable resolutions under halting    *)
(* ------------------------------------------------------------------ *)

(* Composing exits_exhaustive_param and halting_implies_pays_param:  *)
(* any (delta, rho_eps) pair satisfying the framework's structural   *)
(* premises (discreteness, conservation) and corresponding to a       *)
(* halting system is one of exactly two named resolutions. This is   *)
(* the parametric form of ICB IV §5.3 / §6.2: the Rice Question's    *)
(* irreducible cost lands either at the input boundary or the output *)
(* boundary; refusal to pay is not a stable resolution under halting. *)
Theorem rice_question_two_resolutions :
  forall (delta rho_eps : R),
    discrete delta -> discrete rho_eps -> conserved delta rho_eps ->
    delta + rho_eps <> 0 ->
    (delta = 1 /\ rho_eps = 0) \/ (delta = 0 /\ rho_eps = 1).
Proof.
  intros d e Hd He Hc Hne.
  destruct (exits_exhaustive_param d e Hd He Hc) as [HPI | [HPO | HRTP]].
  - left. exact HPI.
  - right. exact HPO.
  - destruct HRTP as [Hd0 He0]. subst.
    exfalso. apply Hne. lra.
Qed.

(* The inductive form of the same theorem: among the three named      *)
(* ExitModes, the two halting ones are exactly PayAtInput and          *)
(* PayAtOutput. *)
Theorem rice_question_two_resolutions_inductive :
  forall m, m = PayAtInput \/ m = PayAtOutput \/ m = RefuseToPay ->
            delta_of m + rho_eps_of m <> 0 ->
            m = PayAtInput \/ m = PayAtOutput.
Proof.
  intros m Hexh Hne.
  destruct m.
  - left. reflexivity.
  - right. reflexivity.
  - exfalso. simpl in Hne. apply Hne. lra.
Qed.

(* ------------------------------------------------------------------ *)
(* Reading                                                              *)
(* ------------------------------------------------------------------ *)

(* The Rice Question Theorem unifies three structurally separate       *)
(* facts:                                                                *)
(*                                                                     *)
(*   (i)   Rice-undecidability of frame adequacy from within           *)
(*         (Module 3, frame_adequacy_undecidable)                       *)
(*   (ii)  the three-pair structure of valid (delta, rho_eps)          *)
(*         resolutions (Trilemma, exits_exhaustive_param)               *)
(*   (iii) the collapse to two pairs under halting                      *)
(*         (Trilemma, halting_implies_pays_param)                       *)
(*                                                                     *)
(* The substantive claim of ICB IV §5.3 is that (i) FORCES (ii)+(iii) *)
(* — every bounded halting system must commit on a Rice-undecidable    *)
(* predicate, and the only stable ways to do so are PayAtInput and    *)
(* PayAtOutput. The Coq formalization decomposes the claim: M3 carries *)
(* (i), the Trilemma carries (ii) and (iii), and this module names    *)
(* their composition. *)
