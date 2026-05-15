(* ================================================================== *)
(* MODULE 6: M06_Convergence — the Algorithmic Deformation                *)
(*                                                                     *)
(* Prolegomena to a Theory of Algorithmic Cognition I                             *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* The minimal normal-form derivation of ICB, restricted to the       *)
(* algorithmic side:                                                   *)
(*                                                                     *)
(*   K = alpha * H                  (cognitive output as factor       *)
(*                                   combination of exploitable       *)
(*                                   structure and entropy traversed) *)
(*   K = 1   =>   alpha * H = 1     (normalization to one bit -        *)
(*                                   the unit hyperbola)               *)
(*                                                                     *)
(* The Inference Trilemma forces a one-unit deformation. On the       *)
(* structure side this yields:                                         *)
(*                                                                     *)
(*   (alpha - 1) * H = 1   =>   H = 1 / (alpha - 1)                    *)
(*                                                                     *)
(* This is the algorithmic architecture: the system halts and         *)
(* truncates at the boundary alpha = 1. The pole at alpha = 1 is the  *)
(* placement of the Halting Bit at the input.                         *)
(*                                                                     *)
(* The complementary architecture (alpha * (H - 1) = 1) is the        *)
(* structurally distinct CSI side; it is not formalized in this       *)
(* module, since this module's job is the impossibility argument for *)
(* algorithmic systems. The complementary curve is the constructive   *)
(* sequel and belongs to its own module.                               *)
(* ================================================================== *)

Require Import M05c_InferenceTrilemma.
Require Import Coq.Reals.Reals.
Require Import Coq.micromega.Lra.
Open Scope R_scope.

(* ------------------------------------------------------------------ *)
(* Cognitive output and unit normalization                             *)
(* ------------------------------------------------------------------ *)

(* The realized cognitive reduction of complexity is the product of  *)
(* exploitable structure (alpha) and entropy traversed (H). *)
Definition K (alpha H : R) : R := alpha * H.

(* The smallest meaningful unit of cognition is one bit. Normalizing *)
(* K to 1 yields the unit hyperbola alpha * H = 1. *)
Definition unit_hyperbola (alpha H : R) : Prop := K alpha H = 1.

(* The unit hyperbola passes through (alpha, 1/alpha) for any         *)
(* non-zero alpha. *)
Theorem K_at_baseline :
  forall alpha, alpha <> 0 -> K alpha (1 / alpha) = 1.
Proof.
  intros alpha Hneq. unfold K. field. exact Hneq.
Qed.

(* ------------------------------------------------------------------ *)
(* The algorithmic deformation                                         *)
(* ------------------------------------------------------------------ *)

(* Deformation of the unit hyperbola on the structure side: subtract *)
(* one unit from alpha. The truncation has moved into the denominator. *)
Definition algorithmic_form (alpha : R) : R := 1 / (alpha - 1).

(* The deformation identity: (alpha - 1) * H = 1, where H is the     *)
(* algorithmic form. *)
Theorem algorithmic_is_deformation :
  forall alpha, alpha > 1 ->
    (alpha - 1) * algorithmic_form alpha = 1.
Proof.
  intros alpha Halpha. unfold algorithmic_form. field. lra.
Qed.

(* ------------------------------------------------------------------ *)
(* Identification with the Trilemma's PayAtInput exit                  *)
(* ------------------------------------------------------------------ *)

(* The PayAtInput exit of the Inference Trilemma is exactly the       *)
(* algorithmic deformation: the system pays the Halting Bit at the   *)
(* input boundary, truncating there and producing a determinate      *)
(* output. *)
Theorem PayAtInput_is_algorithmic :
  forall alpha, alpha > 1 ->
    H_general alpha PayAtInput = algorithmic_form alpha.
Proof.
  intros alpha Halpha. unfold algorithmic_form.
  apply H_PayAtInput. assumption.
Qed.

(* ------------------------------------------------------------------ *)
(* Three "1"s coincide at the algorithmic deformation                  *)
(* ------------------------------------------------------------------ *)

(* At the algorithmic deformation, three quantities each evaluate    *)
(* to 1:                                                               *)
(*                                                                     *)
(*   (i)   the unit normalization K = 1 of the underlying hyperbola, *)
(*   (ii)  the deformation identity (alpha - 1) * H = 1, and         *)
(*   (iii) the Halting Bit of the Trilemma.                          *)
(*                                                                     *)
(* SCOPE: this theorem proves only the Level-1 algebraic surface —   *)
(* that these three quantities each evaluate to 1. The substantive   *)
(* structural-identity claim — that they are not numerical            *)
(* coincidences but three descriptions of the same underlying cost — *)
(* is not proved here. That stronger claim belongs                   *)
(* to a normal-form derivation that simultaneously generates the     *)
(* unit hyperbola and the algorithmic deformation from a single       *)
(* conservation law delta + rho_eps = 1, and shows the three          *)
(* expressions referring to one and the same mathematical object.     *)
(* Such a derivation is deferred to Volume 2 (CSI_Architecture).      *)
(*                                                                     *)
(* The theorem name has been chosen deliberately neutral —             *)
(* algorithmic_form_unit_identities — to avoid suggesting structural  *)
(* identity at the formal level. The earlier name "three_unities"     *)
(* did PR work the body does not deliver. The stronger claim awaits  *)
(* Volume 2.                                                            *)
Theorem algorithmic_form_unit_identities :
  forall alpha H, alpha > 1 -> H = algorithmic_form alpha ->
    K alpha (1 / alpha) = 1 /\
    (alpha - 1) * H = 1 /\
    halting_bit = 1.
Proof.
  intros alpha H Halpha HeqH.
  split; [|split].
  - apply K_at_baseline. lra.
  - rewrite HeqH. apply algorithmic_is_deformation. assumption.
  - unfold halting_bit. reflexivity.
Qed.

(* ------------------------------------------------------------------ *)
(* Reading: where this leaves the impossibility argument               *)
(* ------------------------------------------------------------------ *)

(* Modules 3 (Computability/Rice), 4 (Information/Shannon-Pareto),   *)
(* and 5 (Complexity/Kolmogorov-Chaitin) each measure the same       *)
(* H-side faculty (inference / processing) of the cognitive split.  *)
(* This module connects that triangulation back to the Inference     *)
(* Trilemma: the algorithmic deformation H = 1 / (alpha - 1) is the  *)
(* PayAtInput exit, the unique exit in which an algorithm halts and *)
(* delivers a determinate output by truncating its input space at   *)
(* the boundary alpha = 1.                                            *)
(*                                                                     *)
(* The pole at alpha = 1 is therefore not an empirical edge case; it *)
(* is the algorithmic system's structural limit — the Halting Bit  *)
(* paid at the input. By Module 4 (capacity_breaks_before_boundary  *)
(* and every_model_has_failure_regime), every algorithmic system     *)
(* lands on this curve and faces this pole.                          *)
(*                                                                     *)
(* The complementary architecture (PayAtOutput, H = 1/alpha + 1)     *)
(* and the intersection of the two architectures at alpha = phi      *)
(* belong to the constructive sequel and are not formalized here.    *)
(* The job of this module is the impossibility-side capstone: the    *)
(* algorithmic system is structurally bound to the algorithmic       *)
(* deformation, and the deformation has a pole. *)
