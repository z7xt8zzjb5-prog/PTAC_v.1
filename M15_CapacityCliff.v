(* ================================================================== *)
(* MODULE 15: Capacity Cliff — Taleb breakpoint, halt-bit balance,    *)
(*            quadratic escalation                                      *)
(*                                                                     *)
(* Prolegomena to a Theory of Algorithmic Cognition I                             *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* This module is the "extension package" for the V1 PTAC bundle.     *)
(* It adds no new axioms and no new parameters; it consists entirely  *)
(* of algebraic theorems over the existing apparatus of M4            *)
(* (M04_InformationPath: H_required), M6 (M06_Convergence: deformed unit      *)
(* hyperbola), and M13 (M13_QuadraticFeedback: sensitivity).               *)
(*                                                                     *)
(* CONTENT:                                                              *)
(*                                                                     *)
(*   (1) Taleb breakpoint at alpha = 3/2: empirical fat-tail collapse *)
(*       point identified by Taleb (2020) as the threshold below     *)
(*       which statistical models cease to function. In the PTAC       *)
(*       framework this corresponds to H_required = 2 bits and the    *)
(*       quadratic-feedback sensitivity coefficient = 4.                *)
(*                                                                     *)
(*   (2) Escalation sequence: halving (alpha - 1) doubles H_required  *)
(*       and quadruples the sensitivity coefficient. Concrete         *)
(*       anchors at alpha = 5/4 (H = 4, sensitivity = 16) and          *)
(*       alpha = 9/8 (H = 8, sensitivity = 64). Demonstrates the       *)
(*       computational cliff: each step deeper into the failure       *)
(*       regime amplifies the next.                                     *)
(*                                                                     *)
(*   (3) Halt-bit balance: H_required minus the halt-bit cost (1     *)
(*       bit) is the effective output-content capacity demand at the *)
(*       given alpha. At Taleb's alpha = 3/2 this balance equals      *)
(*       exactly 1 bit — meaning a system with 1-bit working          *)
(*       capacity is precisely at its limit on Taleb-marked           *)
(*       problems. The next datum tips it over.                        *)
(*                                                                     *)
(*   (4) Quadratic-cliff general theorem: for any positive delta,     *)
(*       halving (alpha - 1) from delta to delta/2 doubles            *)
(*       H_required and quadruples the sensitivity coefficient. The   *)
(*       computational cliff in its general algebraic form.            *)
(*                                                                     *)
(* GEOMETRIC INTERPRETATION (M6 bridge): all of these statements      *)
(* live on the deformed unit hyperbola of M06_Convergence.v, where the   *)
(* deformation is exactly the halt-bit shift (delta = 1) of the        *)
(* underlying alpha * H = 1 form. The quadratic feedback is therefore *)
(* not arbitrary algebra; it is the curvature of the deformed         *)
(* hyperbola at the points where the system's working capacity is    *)
(* tested.                                                              *)
(*                                                                     *)
(* AUDIT-DISCIPLINE: each theorem is provable directly with lra or    *)
(* field. No new parameters, no new axioms. The module compiles       *)
(* cleanly against the V1 bundle without modifying any existing       *)
(* file. *)
(* ================================================================== *)

Require Import M04_InformationPath.
Require Import M13_QuadraticFeedback.
Require Import M02_AlgorithmicSpecialization.
Require Import M03_ComputabilityPath.
Require Import Coq.Reals.Reals.
Require Import Coq.micromega.Lra.
Open Scope R_scope.

(* ------------------------------------------------------------------ *)
(* (1) Taleb breakpoint at alpha = 3/2                                 *)
(* ------------------------------------------------------------------ *)

(* THEOREM: at alpha = 3/2, H_required equals 2 bits. This is the     *)
(* empirical Taleb breakpoint where statistical model fitting ceases *)
(* to function on heavy-tail data — the PTAC framework places it at  *)
(* exactly twice the halt-bit threshold. *)
Theorem taleb_breakpoint_entropy : H_required (3/2) = 2.
Proof.
  unfold H_required. field.
Qed.

(* The sensitivity at the Taleb breakpoint — already in M13 as        *)
(* sensitivity_at_3_2, restated here for visibility. Sensitivity      *)
(* coefficient is 4 — a fourfold amplification of any further         *)
(* alpha-perturbation into the H-axis. *)
Theorem taleb_breakpoint_sensitivity : 1 / ((3/2 - 1) * (3/2 - 1)) = 4.
Proof. lra. Qed.

(* ------------------------------------------------------------------ *)
(* (2) Escalation sequence — one alpha-halving deeper                  *)
(* ------------------------------------------------------------------ *)

(* THEOREM: at alpha = 5/4 (one (alpha-1)-halving below 3/2),         *)
(* H_required equals 4 bits. *)
Theorem next_cliff_entropy : H_required (5/4) = 4.
Proof.
  unfold H_required. field.
Qed.

(* THEOREM: at alpha = 5/4, sensitivity equals 16. A doubling of H    *)
(* corresponds to a quadrupling of sensitivity. *)
Theorem next_cliff_sensitivity : 1 / ((5/4 - 1) * (5/4 - 1)) = 16.
Proof. lra. Qed.

(* ------------------------------------------------------------------ *)
(* (3) Escalation sequence — two alpha-halvings deeper                 *)
(* ------------------------------------------------------------------ *)

(* THEOREM: at alpha = 9/8 (two (alpha-1)-halvings below 3/2),         *)
(* H_required equals 8 bits. *)
Theorem deeper_cliff_entropy : H_required (9/8) = 8.
Proof.
  unfold H_required. field.
Qed.

(* THEOREM: at alpha = 9/8, sensitivity equals 64. Each subsequent    *)
(* (alpha - 1)-halving quadruples the sensitivity again — the         *)
(* sequence 4, 16, 64, ... is the discrete fingerprint of the          *)
(* computational cliff. *)
Theorem deeper_cliff_sensitivity : 1 / ((9/8 - 1) * (9/8 - 1)) = 64.
Proof. lra. Qed.

(* ------------------------------------------------------------------ *)
(* (4) Halt-bit balance                                                 *)
(* ------------------------------------------------------------------ *)

(* DEFINITION CLASS: the halt-bit balance is the effective output-    *)
(* content capacity demand on the system, given the cognitive entropy *)
(* H_required minus the halt-bit cost of 1 bit. A system whose         *)
(* working capacity equals halt_bit_balance(alpha) is exactly at its   *)
(* operating limit at that alpha. *)
Definition halt_bit_balance (alpha : R) : R := H_required alpha - 1.

(* THEOREM: at the Taleb breakpoint alpha = 3/2, the halt-bit balance *)
(* equals exactly 1 bit. A system with 1-bit working capacity is     *)
(* therefore precisely at its operating limit at this alpha — it can *)
(* still produce an output on Taleb-marked problems, but the next     *)
(* datum (which by quadratic feedback adds 4 times its alpha-impact   *)
(* into H) tips it over the limit. *)
Theorem balance_at_taleb_breakpoint : halt_bit_balance (3/2) = 1.
Proof.
  unfold halt_bit_balance. rewrite taleb_breakpoint_entropy. lra.
Qed.

(* THEOREM: at the phase boundary alpha = 2 (Halt-Bit threshold), the  *)
(* halt-bit balance equals 0. A system at this point spends its       *)
(* entire 1-bit working capacity on the halt-bit itself — there is no *)
(* room for output content. This is the formal counterpart of the     *)
(* prose claim that the phase boundary is the operating threshold of   *)
(* algorithmic cognition. *)
Theorem balance_at_phase_boundary : halt_bit_balance 2 = 0.
Proof.
  unfold halt_bit_balance, H_required. field.
Qed.

(* ------------------------------------------------------------------ *)
(* (5) Quadratic-cliff general theorem                                 *)
(* ------------------------------------------------------------------ *)

(* THEOREM (general computational cliff, entropy-side): halving      *)
(* (alpha - 1) from delta to delta/2 doubles H_required. *)
Theorem cliff_alpha_halving_doubles_H :
  forall (delta : R), delta > 0 ->
    H_required (1 + delta/2) = 2 * H_required (1 + delta).
Proof.
  intros delta Hpos.
  unfold H_required. field. lra.
Qed.

(* THEOREM (general computational cliff, sensitivity-side): halving   *)
(* (alpha - 1) from delta to delta/2 quadruples the sensitivity        *)
(* coefficient. Together with the entropy doubling above, this is the *)
(* algebraic statement of the computational cliff: each (alpha-1)-     *)
(* halving doubles entropy and quadruples how violently the next step *)
(* will respond. *)
Theorem cliff_alpha_halving_quadruples_sensitivity :
  forall (delta : R), delta > 0 ->
    1 / ((delta/2) * (delta/2)) = 4 * (1 / (delta * delta)).
Proof.
  intros delta Hpos.
  field. lra.
Qed.

(* COMBINED: both sides of the cliff in one theorem. *)
Theorem computational_cliff :
  forall (delta : R), delta > 0 ->
    H_required (1 + delta/2) = 2 * H_required (1 + delta) /\
    1 / ((delta/2) * (delta/2)) = 4 * (1 / (delta * delta)).
Proof.
  intros delta Hpos. split.
  - apply cliff_alpha_halving_doubles_H; assumption.
  - apply cliff_alpha_halving_quadruples_sensitivity; assumption.
Qed.

(* ------------------------------------------------------------------ *)
(* (6) Capacity-strained regime + the black-swan phenomenon            *)
(* ------------------------------------------------------------------ *)

(* DEFINITION CLASS: the capacity-strained regime is the alpha-region  *)
(* in which the Shannon-Hartley channel capacity falls strictly below *)
(* the halt-bit threshold of 1 bit. In algebraic form (without        *)
(* invoking ln explicitly): C < 1 iff alpha < 2 (since C = log_2 alpha).*)
(* Combined with alpha > 1 (operating regime), the capacity-strained  *)
(* condition is exactly alpha in (1, 2).                                *)
(*                                                                     *)
(* In this regime:                                                       *)
(*   - the Shannon-Hartley channel cannot reliably transmit the        *)
(*     1-bit halt-bit (channel capacity below the halt-bit cost), and *)
(*   - the halt-bit balance (H_required minus halt-bit cost) is        *)
(*     strictly positive — the system needs more than its 1-bit        *)
(*     working capacity to cover the output-content demand.            *)
Definition capacity_strained (alpha : R) : Prop :=
  1 < alpha /\ alpha < 2.

(* THEOREM: capacity-strained iff halt-bit balance is strictly          *)
(* positive. Algebraic equivalence: 1/(alpha-1) - 1 > 0 iff             *)
(* (alpha-1) < 1 iff alpha < 2. The iff makes capacity-strained and    *)
(* sub-halt-balance interchangeable formal characterisations of the   *)
(* failure-side regime. *)
Theorem capacity_strained_iff_positive_balance :
  forall (alpha : R), 1 < alpha ->
    capacity_strained alpha <-> halt_bit_balance alpha > 0.
Proof.
  intros alpha Hgt.
  unfold capacity_strained, halt_bit_balance, H_required.
  split.
  - intros [_ Hlt2].
    apply (Rmult_lt_reg_r (alpha - 1)); [lra|].
    replace ((1 / (alpha - 1) - 1) * (alpha - 1))
      with (1 - (alpha - 1)) by (field; lra).
    lra.
  - intros Hpos. split; [exact Hgt|].
    apply Rnot_le_lt. intro Hge2.
    assert (Hbnd : alpha - 1 >= 1) by lra.
    assert (Hcontra : 1 / (alpha - 1) <= 1).
    { apply (Rmult_le_reg_r (alpha - 1)); [lra|].
      replace (1 / (alpha - 1) * (alpha - 1)) with 1 by (field; lra).
      lra. }
    lra.
Qed.

(* THEOREM (the black-swan phenomenon, formal). The conjunction of:    *)
(*   - capacity-strained alpha (channel sub-halt, balance > 0), and   *)
(*   - Rice-undecidability of frame adequacy (M3 frame_adequacy_       *)
(*     undecidable applied to any algorithmic domain D and any        *)
(*     non-negative tolerance eps).                                    *)
(*                                                                     *)
(* In words: the system operates with insufficient channel capacity   *)
(* to reliably terminate on a clean 1-bit halt-decision, AND no       *)
(* internal implementable decider can warn the system that this is   *)
(* the case. The first conjunct is the M14/M15-side of the           *)
(* phenomenon (capacity geometry); the second conjunct is the M3-     *)
(* side (algorithmic self-undecidability). The conjunction is the    *)
(* black swan: maximal computational cost at zero internal warning.   *)
(*                                                                     *)
(* Note on the proof-theoretic content. The two conjuncts are         *)
(* formally independent — capacity-strain follows from algebraic      *)
(* properties of H_required at alpha < 2 (no axioms beyond Coq-       *)
(* stdlib classical reals); Rice-undecidability follows from          *)
(* rice_theorem (Imported textbook). The black-swan theorem is        *)
(* therefore a composition theorem, not a derivation: it combines two *)
(* independently-established results into the named phenomenon. The   *)
(* substance lives in the named composition, not in a new axiom or   *)
(* a new derivation step. *)
Theorem black_swan_phenomenon :
  forall (alpha : R) (D : AlgDomain) (eps : R),
    capacity_strained alpha ->
    eps >= 0 ->
    halt_bit_balance alpha > 0 /\
    ~ exists (decider : (Data -> Answer) -> bool),
        Implementable decider /\
        (forall f, decider f = true <-> adequate_fn f D eps).
Proof.
  intros alpha D eps Hstrain Heps.
  split.
  - apply capacity_strained_iff_positive_balance; [apply Hstrain | apply Hstrain].
  - apply frame_adequacy_undecidable. exact Heps.
Qed.

(* ------------------------------------------------------------------ *)
(* Reading                                                              *)
(* ------------------------------------------------------------------ *)

(* This module formalises Taleb's empirical breakpoint within the     *)
(* PTAC apparatus. The breakpoint sits at alpha = 3/2, where          *)
(* H_required = 2 bits, sensitivity = 4, and the halt-bit balance is *)
(* exactly 1 bit — meaning a 1-bit-capacity system is precisely at    *)
(* its limit. A single further alpha-halving doubles H to 4 and        *)
(* quadruples sensitivity to 16; the next halving brings H to 8 and    *)
(* sensitivity to 64. The escalation is quadratic in (alpha - 1)^{-1}, *)
(* not linear.                                                          *)
(*                                                                     *)
(* The geometric reading: this all happens on the deformed unit        *)
(* hyperbola of M6 (M06_Convergence). The deformation is the halt-bit     *)
(* shift; the cliff is the curvature of that deformation near the     *)
(* pole at alpha = 1.                                                   *)
(*                                                                     *)
(* The framework reading: combined with M3 (Rice's frame_adequacy_    *)
(* undecidable) and M14 (IOpenER), this gives the formal identity of  *)
(* the black-swan phenomenon. The system operating at alpha near the *)
(* Taleb breakpoint cannot detect from inside that its next datum    *)
(* will trigger quadratic entropy escalation — Rice forbids the self- *)
(* diagnosis, IOpenER provides the alpha-drop, and the quadratic       *)
(* cliff theorems here govern the magnitude of the resulting H-spike. *)
(*                                                                     *)
(* This module is intentionally additive and self-contained: it       *)
(* introduces no new parameters, no new axioms, and modifies no        *)
(* existing file. Removing this module from the build leaves the V1   *)
(* bundle intact. *)
