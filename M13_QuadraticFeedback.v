(* ================================================================== *)
(* MODULE 13: Quadratic Feedback — sensitivity coefficient = H^2       *)
(*                                                                     *)
(* Prolegomena to a Theory of Algorithmic Cognition I                             *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* The sensitivity of H_required to alpha-perturbation is the square   *)
(* of H_required itself:                                                *)
(*                                                                     *)
(*     |dH/dalpha| = 1/(alpha-1)^2 = (H_required alpha)^2.              *)
(*                                                                     *)
(* This is a positive feedback loop: higher entropy implies greater   *)
(* sensitivity implies faster entropy growth implies sharper           *)
(* transitions. It is the algebraic core of why IOpenER (M14) is not  *)
(* a small-perturbation phenomenon: once alpha drifts toward the       *)
(* boundary, each additional drop is amplified quadratically.          *)
(*                                                                     *)
(* Without Coquelicot we cannot state the differential dH/dalpha       *)
(* directly; instead we prove the algebraic identity that the          *)
(* sensitivity coefficient equals H squared, and the exact difference *)
(* quotient that approximates it.                                       *)
(*                                                                     *)
(* No new axioms; no new parameters. Pure algebra.                     *)
(* ================================================================== *)

Require Import M04_InformationPath.
Require Import Coq.Reals.Reals.
Require Import Coq.micromega.Lra.
Require Import Coq.micromega.Psatz.
Open Scope R_scope.

(* ------------------------------------------------------------------ *)
(* The algebraic identity: sensitivity = H squared                     *)
(* ------------------------------------------------------------------ *)

(* THEOREM CLASS: definitional algebra. The sensitivity coefficient   *)
(* 1/(alpha-1)^2 equals (H_required alpha)^2. *)
Theorem sensitivity_is_H_squared :
  forall alpha : R, alpha > 1 ->
    1 / ((alpha - 1) * (alpha - 1)) =
    (H_required alpha) * (H_required alpha).
Proof.
  intros alpha Hgt.
  unfold H_required.
  assert (Hneq : alpha - 1 <> 0) by lra.
  field. exact Hneq.
Qed.

(* ------------------------------------------------------------------ *)
(* Exact difference quotient                                           *)
(* ------------------------------------------------------------------ *)

(* THEOREM CLASS: exact algebra of the discrete derivative. For any    *)
(* offset da <> 0, the difference quotient                              *)
(*                                                                     *)
(*   [H(alpha) - H(alpha + da)] / da = 1 / [(alpha-1)(alpha+da-1)]      *)
(*                                                                     *)
(* This is exact (no limit yet); as da -> 0 the right-hand side        *)
(* approaches 1/(alpha-1)^2, the sensitivity coefficient. *)
Theorem exact_difference_quotient :
  forall alpha da : R,
    alpha > 1 -> da <> 0 -> alpha + da > 1 ->
    (H_required alpha - H_required (alpha + da)) / da =
    1 / ((alpha - 1) * (alpha + da - 1)).
Proof.
  intros alpha da Hgt Hda_neq Hgt2.
  unfold H_required.
  assert (H1 : alpha - 1 <> 0) by lra.
  assert (H2 : alpha + da - 1 <> 0) by lra.
  field. repeat split; lra.
Qed.

(* The quotient at offset 0: (alpha-1)*(alpha+0-1) = (alpha-1)^2.     *)
(* This is the algebraic anchor for the limit dH/dalpha = -H^2.        *)
Theorem quotient_at_zero_offset :
  forall alpha : R, alpha > 1 ->
    1 / ((alpha - 1) * (alpha + 0 - 1)) =
    1 / ((alpha - 1) * (alpha - 1)).
Proof.
  intros alpha Hgt.
  replace (alpha + 0 - 1) with (alpha - 1) by ring.
  reflexivity.
Qed.

(* ------------------------------------------------------------------ *)
(* Numerical anchors                                                    *)
(* ------------------------------------------------------------------ *)

(* At the phase boundary alpha = 2: sensitivity = 1. No amplification, *)
(* no damping. Cognition operates at unit gain. *)
Theorem sensitivity_at_boundary : 1 / ((2 - 1) * (2 - 1)) = 1.
Proof. lra. Qed.

(* At alpha = 3/2 (deep in Regime II): sensitivity = 4. A small        *)
(* perturbation in alpha is amplified fourfold in H. *)
Theorem sensitivity_at_3_2 : 1 / ((3/2 - 1) * (3/2 - 1)) = 4.
Proof. lra. Qed.

(* At alpha = 4/3: sensitivity = 9. Ninefold amplification. *)
Theorem sensitivity_at_4_3 : 1 / ((4/3 - 1) * (4/3 - 1)) = 9.
Proof. lra. Qed.

(* ------------------------------------------------------------------ *)
(* Sensitivity is strictly increasing as alpha approaches 1            *)
(* ------------------------------------------------------------------ *)

(* THEOREM CLASS: load-bearing for IOpenER (M14). The closer alpha     *)
(* sits to 1, the larger the sensitivity coefficient, hence the         *)
(* sharper the response of H to further alpha-decrement. The IOpenER  *)
(* dynamic is therefore self-reinforcing: each datum that lowers      *)
(* alpha leaves H more sensitive to the next datum. *)
Theorem sensitivity_increases :
  forall a1 a2 : R, a1 > a2 -> a2 > 1 ->
    1 / ((a1 - 1) * (a1 - 1)) < 1 / ((a2 - 1) * (a2 - 1)).
Proof.
  intros a1 a2 Hgt Hgt1.
  assert (Ha1 : a1 - 1 > 0) by lra.
  assert (Ha2 : a2 - 1 > 0) by lra.
  assert (Ha12 : a1 - 1 > a2 - 1) by lra.
  assert (Hsq1 : (a1 - 1) * (a1 - 1) > 0) by nra.
  assert (Hsq2 : (a2 - 1) * (a2 - 1) > 0) by nra.
  assert (Hsq12 : (a1 - 1) * (a1 - 1) > (a2 - 1) * (a2 - 1)) by nra.
  assert (Hprod : (a1 - 1) * (a1 - 1) * ((a2 - 1) * (a2 - 1)) > 0) by nra.
  apply (Rmult_lt_reg_r ((a1 - 1) * (a1 - 1) * ((a2 - 1) * (a2 - 1)))); [lra|].
  assert (Hlhs : 1 / ((a1 - 1) * (a1 - 1)) *
                 ((a1 - 1) * (a1 - 1) * ((a2 - 1) * (a2 - 1))) =
                 (a2 - 1) * (a2 - 1)) by (field; lra).
  assert (Hrhs : 1 / ((a2 - 1) * (a2 - 1)) *
                 ((a1 - 1) * (a1 - 1) * ((a2 - 1) * (a2 - 1))) =
                 (a1 - 1) * (a1 - 1)) by (field; lra).
  rewrite Hlhs, Hrhs. lra.
Qed.

(* ------------------------------------------------------------------ *)
(* Reading                                                              *)
(* ------------------------------------------------------------------ *)

(* The quadratic feedback is the algebraic core of the framework's   *)
(* claim that scaling does not help (M2 M02b_OntologicalOrthogonality       *)
(* corollary scaling_does_not_help). Adding capacity does not change  *)
(* the geometry of H_required around the boundary; the closer to     *)
(* alpha = 1 the operating point sits, the more violently H responds  *)
(* to small alpha-perturbations. M14 IOpenER theorem then names the *)
(* dynamic phenomenon that this static algebraic fact governs:        *)
(* algorithmic systems facing real-world data drift toward lower      *)
(* alpha and are hit ever harder by the next datum. *)
