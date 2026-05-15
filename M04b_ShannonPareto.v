(* ================================================================== *)
(* MODULE: Shannon-Pareto                                              *)
(*                                                                     *)
(* Prolegomena to a Theory of Algorithmic Cognition I                             *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* Analytical grounding of H = 1/(alpha - 1).                          *)
(*                                                                     *)
(* This module establishes that the cognitive-entropy formula is not  *)
(* a free postulate but the singular leading term of the Shannon      *)
(* differential entropy of a Pareto distribution at its divergence    *)
(* boundary alpha = 1.                                                 *)
(*                                                                     *)
(* Strategy:                                                           *)
(*                                                                     *)
(*   (a) The closed-form Pareto entropy is imported axiomatically as  *)
(*       a textbook result (Cover & Thomas). Deriving it inside Coq   *)
(*       would require formalizing the Lebesgue integral, which is    *)
(*       out of scope.                                                 *)
(*                                                                     *)
(*   (b) The decomposition into singular part 1/(alpha - 1) plus a    *)
(*       logarithmic residue is proved as an algebraic identity.      *)
(*                                                                     *)
(*   (c) The scaled identity (alpha - 1) * h = 1 + (alpha - 1) *      *)
(*       residue is proved.  The standard limit statement             *)
(*       lim_{alpha -> 1+} (alpha - 1) * h = 1 follows by inspection  *)
(*       from the algebraic identity, since the residue grows         *)
(*       logarithmically while (alpha - 1) shrinks linearly. The      *)
(*       formal limit proof inside Coq would require additional       *)
(*       real-analysis machinery; the algebraic identity carries the *)
(*       full structural content needed for the framework.            *)
(* ================================================================== *)

Require Import Coq.Reals.Reals.
Require Import Coq.Reals.Rpower.
Require Import Coq.micromega.Lra.
Open Scope R_scope.

(* ------------------------------------------------------------------ *)
(* Pareto differential entropy as a parameter                          *)
(* ------------------------------------------------------------------ *)

(* PARAMETER CLASS: Opaque function — Shannon differential entropy of a      *)
(* Pareto density p(x) = (alpha - 1) * x_min^(alpha - 1) * x^(-alpha) on     *)
(* [x_min, +infty), for alpha > 1 and x_min > 0. Concrete realization        *)
(* deferred (would require a Lebesgue-integral formalization).                *)
Parameter h_pareto : R -> R -> R.

(* ------------------------------------------------------------------ *)
(* The closed-form Pareto entropy axiom                                *)
(* ------------------------------------------------------------------ *)

(* AXIOM CLASS: Imported textbook (information theory) — closed-form         *)
(* differential entropy of a Pareto density. Reference: T. M. Cover &         *)
(* J. A. Thomas, Elements of Information Theory (2nd ed., 2006), Ch. 8.      *)
(* The closed form is obtained by direct calculation of                       *)
(*   h(X) = - integral_{x_min}^{infty} p(x) ln p(x) dx.                       *)
(*                                                                             *)
(* Unit convention: this module computes in NATS (natural logarithm) for     *)
(* analytical convenience. The framework's Shannon capacity in M4            *)
(* (shannon_capacity, Shannon-Hartley reading) is in BITS (log_2). The two   *)
(* sides are connected by the singular term H_required = 1/(alpha - 1),     *)
(* which is unit-free (a pure algebraic singularity, not a log-quantity).   *)
(* The constant additive term in shannon_pareto_decomposition (the          *)
(* logarithmic residual) is in nats; converting to bits introduces a        *)
(* factor of 1/ln(2) ≈ 1.443. Since the cognitive entropy formula in the    *)
(* framework is the singular leading term and not the residual, the unit    *)
(* discrepancy does not affect the divergence-at-boundary claim, but it    *)
(* matters when the residual is compared with bit-quantities. Future work  *)
(* may convert this module to log_2 throughout.                              *)
Axiom h_pareto_closed_form :
  forall (alpha x_min : R),
    alpha > 1 ->
    x_min > 0 ->
    h_pareto alpha x_min =
      ln (x_min / (alpha - 1)) + 1 + 1 / (alpha - 1).

(* ------------------------------------------------------------------ *)
(* Decomposition: singular part plus logarithmic remainder             *)
(* ------------------------------------------------------------------ *)

(* The Shannon entropy of a Pareto distribution decomposes into      *)
(*                                                                     *)
(*   h_pareto alpha x_min = 1 / (alpha - 1) + R(alpha, x_min)         *)
(*                                                                     *)
(* where R is a logarithmic remainder. As alpha approaches 1, the    *)
(* singular part 1/(alpha - 1) diverges polynomially while R         *)
(* diverges only logarithmically; hence the singular part dominates. *)
Theorem shannon_pareto_decomposition :
  forall (alpha x_min : R),
    alpha > 1 ->
    x_min > 0 ->
    h_pareto alpha x_min =
      1 / (alpha - 1) + (ln (x_min / (alpha - 1)) + 1).
Proof.
  intros alpha x_min Halpha Hxmin.
  rewrite h_pareto_closed_form by assumption.
  lra.
Qed.

(* The residual after subtracting the singular part is purely       *)
(* logarithmic in alpha and x_min. *)
Theorem shannon_residual_logarithmic :
  forall (alpha x_min : R),
    alpha > 1 ->
    x_min > 0 ->
    h_pareto alpha x_min - 1 / (alpha - 1) =
      ln (x_min / (alpha - 1)) + 1.
Proof.
  intros alpha x_min Halpha Hxmin.
  rewrite shannon_pareto_decomposition by assumption.
  lra.
Qed.

(* ------------------------------------------------------------------ *)
(* Scaled identity: the leading constant is exactly 1                  *)
(* ------------------------------------------------------------------ *)

(* Multiplying through by (alpha - 1) isolates the leading           *)
(* contribution. The first term is exactly 1; the second term carries*)
(* a factor of (alpha - 1) that drives it to zero as alpha           *)
(* approaches 1. *)
Theorem shannon_pareto_scaled :
  forall (alpha x_min : R),
    alpha > 1 ->
    x_min > 0 ->
    (alpha - 1) * h_pareto alpha x_min =
      1 + (alpha - 1) * (ln (x_min / (alpha - 1)) + 1).
Proof.
  intros alpha x_min Halpha Hxmin.
  rewrite shannon_pareto_decomposition by assumption.
  field. lra.
Qed.

(* ------------------------------------------------------------------ *)
(* Interpretation: cognitive entropy as Shannon's leading term         *)
(* ------------------------------------------------------------------ *)

(* The asymptotic claim                                                *)
(*                                                                     *)
(*   lim_{alpha -> 1+} (alpha - 1) * h_pareto alpha x_min = 1         *)
(*                                                                     *)
(* follows by inspection from shannon_pareto_scaled: the second      *)
(* summand (alpha - 1) * (ln(x_min/(alpha-1)) + 1) goes to 0 because *)
(* (alpha - 1) * ln(alpha - 1) -> 0 as alpha -> 1+ (a standard       *)
(* analysis fact) and (alpha - 1) * (ln x_min + 1) -> 0 trivially.   *)
(*                                                                     *)
(* This establishes the structural content of the framework's        *)
(* cognitive-entropy formula:                                          *)
(*                                                                     *)
(*   H_cognitive(alpha) := 1 / (alpha - 1)                            *)
(*                                                                     *)
(* is the singular leading term of Shannon entropy of a heavy-tailed *)
(* distribution at its divergence boundary. The system's cognitive   *)
(* load is therefore not a free postulate but a quantitative measure *)
(* derived from information theory.                                   *)
