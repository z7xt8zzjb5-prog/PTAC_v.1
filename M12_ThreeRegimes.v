(* ================================================================== *)
(* MODULE 12: Three Regimes — Phase Boundary of H_required             *)
(*                                                                     *)
(* Prolegomena to a Theory of Algorithmic Cognition I                             *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* Adds the algorithmic-side dynamic structure that PTAC v1 M4       *)
(* M04_InformationPath supplies only statically: H_required alpha decomposes*)
(* the alpha-axis into three regimes around the phase boundary alpha=2,*)
(* and is strictly monotone decreasing for alpha > 1.                   *)
(*                                                                     *)
(*   Regime I   (alpha > 2):       H_required alpha < 1 — sub-bit      *)
(*                                  regime, frame ample.                 *)
(*   Boundary   (alpha = 2):       H_required alpha = 1 — exactly one  *)
(*                                  bit, the cognitive minimum.          *)
(*   Regime II  (1 < alpha < 2):   H_required alpha > 1 — supra-bit    *)
(*                                  regime, frame strained.              *)
(*   Regime III (alpha <= 1):      pole — denominator <= 0, H formally *)
(*                                  diverges; this is the failure regime*)
(*                                  of M4 / the IOpenER limit case in   *)
(*                                  M14 (M14_FrameRelativeAlpha).            *)
(*                                                                     *)
(* No new axioms; no new parameters. Pure algebra over the existing   *)
(* H_required from M4. Belongs in V1 because it is genuinely           *)
(* algorithmic-side (talks only about H_required, not about a          *)
(* complementary architecture). The strict monotonicity result is what *)
(* the IOpenER theorems in M14 rely on.                                *)
(* ================================================================== *)

Require Import M04_InformationPath.
Require Import Coq.Reals.Reals.
Require Import Coq.micromega.Lra.
Require Import Coq.micromega.Psatz.
Open Scope R_scope.

(* ------------------------------------------------------------------ *)
(* The phase boundary at alpha = 2                                     *)
(* ------------------------------------------------------------------ *)

(* THEOREM CLASS: definitional algebra over H_required. *)
Theorem phase_boundary : H_required 2 = 1.
Proof. unfold H_required. lra. Qed.

(* ------------------------------------------------------------------ *)
(* Regime I — alpha > 2, sub-bit regime                                *)
(* ------------------------------------------------------------------ *)

Theorem regime_I :
  forall alpha : R, alpha > 2 -> H_required alpha < 1.
Proof.
  intros alpha Hgt.
  unfold H_required.
  assert (Hpos : alpha - 1 > 0) by lra.
  assert (Hgt1 : alpha - 1 > 1) by lra.
  apply (Rmult_lt_reg_r (alpha - 1)); [lra|].
  assert (Hdiv : 1 / (alpha - 1) * (alpha - 1) = 1) by (field; lra).
  lra.
Qed.

(* ------------------------------------------------------------------ *)
(* Regime II — 1 < alpha < 2, supra-bit regime                         *)
(* ------------------------------------------------------------------ *)

Theorem regime_II :
  forall alpha : R, 1 < alpha < 2 -> H_required alpha > 1.
Proof.
  intros alpha [Hgt1 Hlt2].
  unfold H_required.
  assert (Hpos : alpha - 1 > 0) by lra.
  assert (Hlt1 : alpha - 1 < 1) by lra.
  apply Rlt_gt.
  apply (Rmult_lt_reg_r (alpha - 1)); [lra|].
  assert (Hdiv : 1 / (alpha - 1) * (alpha - 1) = 1) by (field; lra).
  lra.
Qed.

(* ------------------------------------------------------------------ *)
(* Regime III — alpha <= 1, pole regime                                *)
(* ------------------------------------------------------------------ *)

(* The denominator alpha - 1 vanishes (alpha = 1) or becomes negative *)
(* (alpha < 1). H_required is formally undefined as a probabilistic   *)
(* entropy in this regime — the framework's failure regime of M4 and *)
(* the IOpenER paradox limit of M14.                                   *)
Theorem regime_III_pole :
  forall alpha : R, alpha <= 1 -> alpha - 1 <= 0.
Proof. intros alpha Hle. lra. Qed.

(* ------------------------------------------------------------------ *)
(* Strict monotonicity for alpha > 1                                   *)
(* ------------------------------------------------------------------ *)

(* THEOREM CLASS: load-bearing for IOpenER (M14).                     *)
(* If alpha decreases, H_required strictly increases — the formal     *)
(* statement that (lower alpha means higher entropy) is monotone, not *)
(* merely correlational.                                                *)
Theorem H_monotone_decreasing :
  forall a1 a2 : R, a1 > a2 -> a2 > 1 -> H_required a1 < H_required a2.
Proof.
  intros a1 a2 Hgt Hgt1.
  unfold H_required.
  assert (Ha1 : a1 - 1 > 0) by lra.
  assert (Ha2 : a2 - 1 > 0) by lra.
  assert (Ha12 : a1 - 1 > a2 - 1) by lra.
  assert (Hprod : (a1 - 1) * (a2 - 1) > 0) by nra.
  apply (Rmult_lt_reg_r ((a1 - 1) * (a2 - 1))); [lra|].
  assert (Hlhs : 1 / (a1 - 1) * ((a1 - 1) * (a2 - 1)) = a2 - 1)
    by (field; lra).
  assert (Hrhs : 1 / (a2 - 1) * ((a1 - 1) * (a2 - 1)) = a1 - 1)
    by (field; lra).
  rewrite Hlhs, Hrhs. lra.
Qed.

(* ------------------------------------------------------------------ *)
(* Reading                                                              *)
(* ------------------------------------------------------------------ *)

(* The three regimes carve the alpha-axis into a sub-bit,              *)
(* boundary, and supra-bit zone. The supra-bit zone (1 < alpha < 2)    *)
(* is exactly where the M4 every_model_has_failure_regime theorem      *)
(* places the unavoidable Shannon-capacity-bounded failure interval    *)
(* (1, 1 + 1/C). The pole regime alpha <= 1 is the limit case          *)
(* (paradox) addressed in M14 M14_FrameRelativeAlpha. Strict monotonicity *)
(* makes the dynamics formal: in IOpenER, alpha drops with each        *)
(* incorporated datum, and entropy strictly rises in response. *)
