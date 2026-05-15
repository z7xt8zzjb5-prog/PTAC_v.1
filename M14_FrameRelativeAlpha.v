(* ================================================================== *)
(* MODULE 14: Frame-Relative alpha and IOpenER                         *)
(*                                                                     *)
(* Prolegomena to a Theory of Algorithmic Cognition I                             *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* Source: ICB II §5.5.                                                *)
(*                                                                     *)
(* IOpenER reclassification. IOpenER (Information                      *)
(* Opens, Entropy Rises) is a V1 phenomenon within algorithmic         *)
(* systems, not a V2/CSI complementary-architecture concept. When an   *)
(* algorithmic frame Omega processes input whose structure exceeds    *)
(* the frame, additional data lowers the effective tail exponent      *)
(* alpha_eff(Omega, W) and thereby raises the cognitive entropy        *)
(* H_required(alpha_eff). The system is in trouble; Rice (M3) prevents *)
(* it from noticing.                                                    *)
(*                                                                     *)
(* The corresponding System-2 phenomenon — meaningful entropy increase *)
(* as epistemic progress (frame-extension capacity, ε = 1) — is        *)
(* distinct and lives in V2/CSI_Architecture, not here.                 *)
(*                                                                     *)
(* This module operationalises Layer 2 of the Shannon-Pareto bridge:   *)
(* alpha is not a property of an external distribution, it is the      *)
(* fingerprint of the frame-environment coupling. M4                  *)
(* M04_InformationPath supplies the static identity H = 1/(alpha-1); this  *)
(* module supplies the dynamic alpha_eff(Omega, W) and the IOpenER    *)
(* monotonicity theorem that the Quadratic Feedback (M13) governs     *)
(* algebraically.                                                       *)
(*                                                                     *)
(* SCOPE NOTE — mechanics vs. inevitability. M14 formalises the        *)
(* *mechanics* of IOpenER: given that alpha drops on incorporation,    *)
(* H rises (IOpenER_raises_entropy); given that alpha crosses the      *)
(* phase boundary, the operating regime shifts (IOpenER_can_cross_     *)
(* boundary); given that alpha hits the pole, entropy diverges         *)
(* (paradox_entropy_diverges). What M14 deliberately does NOT          *)
(* formalise is the *inevitability* of the alpha-drop — the claim      *)
(* that for any algorithmic frame, Frame-exceeding inputs exist and    *)
(* the system cannot detect its own inadequacy on them. That           *)
(* inevitability is a Level-2 composition argument (ICB II §5.5,       *)
(* IOpenER inevitability), built from three PTAC components already    *)
(* in the Coq:                                                          *)
(*                                                                     *)
(*   (i)   M2 AlgDomain.alg_asymmetry (constructor obligation):        *)
(*         every algorithmic domain carries witness Frame-exceeding   *)
(*         inputs at every tolerance.                                   *)
(*   (ii)  M3 frame_adequacy_undecidable (Rice): no implementable      *)
(*         decider judges the frame adequacy uniformly.                *)
(*   (iii) M14 IOpenER_raises_entropy (this module): alpha-drop         *)
(*         translates to H-rise.                                        *)
(*                                                                     *)
(* The composition (i)+(ii)+(iii) gives the Level-2 inevitability      *)
(* claim, but the explicit bridge from (i) to a witness datum d with    *)
(* alpha_eff omega (incorporate w d) < alpha_eff omega w is not laid   *)
(* down here — it would require a connecting axiom or definition       *)
(* relating the M2 frame-exceeding-input witness to the M14            *)
(* alpha_eff/incorporate apparatus. V1 carries that bridge in the      *)
(* prose (ICB II §5.5), parallel to how M11 carries                    *)
(* pareto_dominance_thesis as Prop hypothesis rather than axiom. A V2  *)
(* refactor could compose M2+M3+M14 into an explicit                    *)
(* IOpenER_inevitability theorem; V1 keeps the composition at the      *)
(* prose level. Contesting inevitability therefore engages the         *)
(* Level-2 argument (Goedel + Rice + algorithmic-domain asymmetry),    *)
(* not a Coq axiom — which is the intended audit-discipline placement *)
(* of Level-2 claims.                                                   *)
(* ================================================================== *)

Require Import M02_AlgorithmicSpecialization.
Require Import M04_InformationPath.
Require Import M12_ThreeRegimes.
Require Import Coq.Reals.Reals.
Require Import Coq.micromega.Lra.
Require Import Coq.micromega.Psatz.
Open Scope R_scope.

(* ------------------------------------------------------------------ *)
(* The environment parameter                                           *)
(* ------------------------------------------------------------------ *)

(* PARAMETER CLASS: Primitive type — opaque environment in which the   *)
(* frame operates. Distinct from Data (single datum) and Modeled       *)
(* (the abstract domain): an Env is a state of accumulated data, the  *)
(* running residual distribution against which alpha_eff is measured. *)
Parameter Env : Type.

(* ------------------------------------------------------------------ *)
(* Frame-relative alpha and incorporation                              *)
(* ------------------------------------------------------------------ *)

(* PARAMETER CLASS: Opaque function — the effective tail exponent of   *)
(* the residual distribution of environment W under frame Omega.      *)
(* This is the operative reading of alpha (Layer 2): not a world       *)
(* property, but a property of the frame-environment coupling. Same   *)
(* environment can have high alpha for one frame and low alpha for    *)
(* another. *)
Parameter alpha_eff : Frame -> Env -> R.

(* PARAMETER CLASS: Opaque function — incorporation of a single datum *)
(* into the running environment. Models the dynamic accumulation of   *)
(* data as the frame processes more input. *)
Parameter incorporate : Env -> Data -> Env.

(* The frame-relative cognitive entropy. Equal to H_required at        *)
(* alpha_eff(Omega, W); the M4 closed form is reused here as a direct *)
(* bridge between the static and dynamic readings of the formula.     *)
Definition H_frame (omega : Frame) (w : Env) : R :=
  H_required (alpha_eff omega w).

(* ------------------------------------------------------------------ *)
(* IOpenER and its Shannon-normal complement                           *)
(* ------------------------------------------------------------------ *)

(* DEFINITION CLASS: a datum d is IOpenER-inducing for the frame-     *)
(* environment pair (Omega, W) iff incorporating d into W lowers      *)
(* alpha_eff. Mathematical statement of (more data, lower alpha,      *)
(* higher entropy) — the algorithmic-side pathology under frame       *)
(* inadequacy. *)
Definition is_IOpenER (omega : Frame) (w : Env) (d : Data) : Prop :=
  alpha_eff omega (incorporate w d) < alpha_eff omega w.

(* The complementary concept: Shannon-normal data raises alpha_eff,   *)
(* lowering H. The expected case under frame adequacy. *)
Definition is_Shannon_normal (omega : Frame) (w : Env) (d : Data) : Prop :=
  alpha_eff omega (incorporate w d) > alpha_eff omega w.

(* ------------------------------------------------------------------ *)
(* IOpenER raises entropy (the headline)                               *)
(* ------------------------------------------------------------------ *)

(* THEOREM CLASS: load-bearing dynamic statement. Under the regime in *)
(* which alpha stays above 1 before and after incorporation, IOpenER  *)
(* strictly raises the frame-entropy. This is the formal counterpart  *)
(* of the prose claim (additional data hurts the algorithmic frame in *)
(* the failure regime). The proof reuses M04_InformationPath            *)
(* H_decreasing theorem directly. *)
Theorem IOpenER_raises_entropy :
  forall (omega : Frame) (w : Env) (d : Data),
    alpha_eff omega w > 1 ->
    alpha_eff omega (incorporate w d) > 1 ->
    is_IOpenER omega w d ->
    H_frame omega (incorporate w d) > H_frame omega w.
Proof.
  intros omega w d Hgt1 Hgt1' HIOpen.
  unfold H_frame, is_IOpenER in *.
  apply Rlt_gt. apply H_decreasing; assumption.
Qed.

(* Symmetric statement: Shannon-normal data lowers entropy.           *)
Theorem Shannon_normal_lowers_entropy :
  forall (omega : Frame) (w : Env) (d : Data),
    alpha_eff omega w > 1 ->
    alpha_eff omega (incorporate w d) > 1 ->
    is_Shannon_normal omega w d ->
    H_frame omega (incorporate w d) < H_frame omega w.
Proof.
  intros omega w d Hgt1 Hgt1' HShannon.
  unfold H_frame, is_Shannon_normal in *.
  apply H_decreasing; lra.
Qed.

(* ------------------------------------------------------------------ *)
(* IOpenER can cross the phase boundary                                *)
(* ------------------------------------------------------------------ *)

(* THEOREM CLASS: explicit boundary-crossing. If alpha_eff starts in   *)
(* Regime I (above 2) and the incorporation of d drives it into       *)
(* Regime II (between 1 and 2), then the system simultaneously        *)
(* exhibits IOpenER, sub-bit entropy before, and supra-bit entropy    *)
(* after. This is the crisp statement of (data crossed the cognitive  *)
(* phase boundary) — the systems operating regime moved from         *)
(* sub-bit (frame-ample) to supra-bit (frame-strained). *)
Theorem IOpenER_can_cross_boundary :
  forall (omega : Frame) (w : Env) (d : Data),
    alpha_eff omega w > 2 ->
    alpha_eff omega (incorporate w d) > 1 ->
    alpha_eff omega (incorporate w d) < 2 ->
    is_IOpenER omega w d /\
    H_frame omega w < 1 /\
    H_frame omega (incorporate w d) > 1.
Proof.
  intros omega w d Hgt2 Hgt1' Hlt2.
  unfold is_IOpenER, H_frame.
  set (a := alpha_eff omega w) in *.
  set (a' := alpha_eff omega (incorporate w d)) in *.
  repeat split.
  - lra.
  - unfold H_required.
    assert (Hpos : a - 1 > 0) by lra.
    assert (Hgt1 : a - 1 > 1) by lra.
    apply (Rmult_lt_reg_r (a - 1)); [lra|].
    assert (Hdiv : 1 / (a - 1) * (a - 1) = 1) by (field; lra).
    lra.
  - unfold H_required.
    assert (Hpos : a' - 1 > 0) by lra.
    assert (Hlt1 : a' - 1 < 1) by lra.
    apply Rlt_gt.
    apply (Rmult_lt_reg_r (a' - 1)); [lra|].
    assert (Hdiv : 1 / (a' - 1) * (a' - 1) = 1) by (field; lra).
    lra.
Qed.

(* ------------------------------------------------------------------ *)
(* Paradox as the limit case of IOpenER                                *)
(* ------------------------------------------------------------------ *)

(* DEFINITION CLASS: a paradox relative to Omega is an input that      *)
(* drives alpha_eff to 1 or below — the pole regime of M12             *)
(* M12_ThreeRegimes. The system must process it (the input has structure, *)
(* it triggers pattern-matching) but processing cannot converge        *)
(* (every step opens the fork that the previous step closed). *)
Definition is_paradox (omega : Frame) (w : Env) (d : Data) : Prop :=
  alpha_eff omega (incorporate w d) <= 1.

(* THEOREM: a paradox makes the H_required denominator non-positive — *)
(* the entropy formula has a pole. Composes with M12 regime_III_pole. *)
Theorem paradox_entropy_diverges :
  forall (omega : Frame) (w : Env) (d : Data),
    is_paradox omega w d ->
    alpha_eff omega (incorporate w d) - 1 <= 0.
Proof.
  intros omega w d Hpar.
  unfold is_paradox in Hpar. lra.
Qed.

(* ------------------------------------------------------------------ *)
(* Signal-to-Noise reading: alpha - 1 = S/N                            *)
(* ------------------------------------------------------------------ *)

(* DEFINITION CLASS: signal-to-noise ratio of the frame-environment    *)
(* coupling. Derived from alpha_eff, not primitive. Under the          *)
(* framework's normalisation where signal S = 1 (the minimal cognitive *)
(* quantum, the Halting-Bit unit, the convergence boundary unit), the  *)
(* effective signal-to-noise ratio is exactly alpha_eff - 1. This is a *)
(* Coq-level translation, not a new commitment: no new parameter, no   *)
(* new axiom; pure algebra over the existing alpha_eff. The "1"        *)
(* anchoring this normalisation is the same "1" that ICB IV §3.5       *)
(* derives as the minimal unit of cognition (alpha * H = 1 baseline),  *)
(* that the Inference Trilemma identifies as the Halting-Bit, and that *)
(* the Pareto-entropy integral exhibits as the convergence threshold.  *)
(* Three appearances, one mathematical object. *)
Definition signal_noise_ratio (omega : Frame) (w : Env) : R :=
  alpha_eff omega w - 1.

(* THEOREM: alpha = 1 + S/N. The S/N reading of frame-relative alpha,  *)
(* in formal form. Trivial algebra given the definition; substantive   *)
(* in that it makes the bridge between the alpha-language (M12-M14)    *)
(* and the signal-noise-language (M4 M04_InformationPath commentary)        *)
(* explicit at theorem level. *)
Theorem alpha_snr_identity :
  forall (omega : Frame) (w : Env),
    alpha_eff omega w = 1 + signal_noise_ratio omega w.
Proof.
  intros omega w. unfold signal_noise_ratio. lra.
Qed.

(* THEOREM: H_frame = 1 / (S/N). Frame entropy is the multiplicative   *)
(* inverse of the signal-to-noise ratio. Under the normalisation       *)
(* S = 1, H is exactly the noise — the number of unresolved forks the *)
(* system faces. The operative reading for LLMs: H = log_2(PP)         *)
(* (perplexity), so S/N = 1/log_2(PP) and alpha_eff = 1 + 1/log_2(PP) *)
(* — making alpha_eff measurable from the system's own perplexity      *)
(* trajectory without external instrumentation.                         *)
Theorem H_frame_inverse_snr :
  forall (omega : Frame) (w : Env),
    H_frame omega w = 1 / signal_noise_ratio omega w.
Proof.
  intros omega w.
  unfold H_frame, H_required, signal_noise_ratio. reflexivity.
Qed.

(* THEOREM: phase boundary in S/N language. The M12 M12_ThreeRegimes phase *)
(* boundary at alpha = 2 corresponds exactly to S/N = 1 — the parity   *)
(* point where signal equals noise. Above this point (alpha > 2,       *)
(* S/N > 1) the frame is ample; below it (1 < alpha < 2, S/N < 1) the  *)
(* frame is strained but operative; at alpha = 1, S/N = 0 and the      *)
(* entropy diverges. *)
Theorem phase_boundary_snr :
  forall (omega : Frame) (w : Env),
    alpha_eff omega w = 2 <-> signal_noise_ratio omega w = 1.
Proof.
  intros omega w. unfold signal_noise_ratio. split; intro H; lra.
Qed.

(* ------------------------------------------------------------------ *)
(* Reading                                                              *)
(* ------------------------------------------------------------------ *)

(* This module supplies IOpenER as a Coq-level definition rather       *)
(* than only as commentary in M4. The framework's                      *)
(* claim about scaling — that adding more data to an inadequate frame *)
(* compounds rather than mitigates the inadequacy — is now formal:   *)
(* IOpenER_raises_entropy together with M13_QuadraticFeedback            *)
(* sensitivity_increases give the dynamics. M3 Rice-undecidability  *)
(* gives the diagnosis-blindness. The combination is the framework's *)
(* response to the scaling-will-help rebuttal: not (scaling cannot    *)
(* reach the asymptote) but (scaling under frame inadequacy generates *)
(* its own tail, and the system cannot detect that it is doing so).   *)
(*                                                                     *)
(* The two new parameters (Env, alpha_eff, incorporate) extend the    *)
(* PTAC v1 parameter set conservatively. No new axioms; the           *)
(* monotonicity result is a theorem reusing M4 H_monotone_           *)
(* decreasing. The architecture-symmetric extensions (System 2        *)
(* counterpart, complementary entropy increase) are deliberately       *)
(* deferred to V2/CSI; this module is strictly within the algorithmic *)
(* class. *)
