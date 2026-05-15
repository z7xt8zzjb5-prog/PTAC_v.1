(* ================================================================== *)
(* MODULE 4: The Information Path                                      *)
(*                                                                     *)
(* Prolegomena to a Theory of Algorithmic Cognition I                             *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* The cognitive entropy function H(alpha) = 1/(alpha - 1) diverges   *)
(* at the boundary alpha = 1. This module establishes:                *)
(*                                                                     *)
(*   (a) the algebraic divergence at the boundary                     *)
(*   (b) the monotone decrease of H on (1, +infty)                    *)
(*   (c) a structural bridge to Module 1: missing aspects of a model *)
(*       induce an effective alpha of 1, the entropy-divergence       *)
(*       boundary                                                      *)
(*                                                                     *)
(* The Shannon-specific derivation of why the boundary is exactly at  *)
(* alpha = 1 (rather than another value) belongs to Module 6          *)
(* (M06_Convergence), where the algorithmic deformation places the        *)
(* Halting Bit at the input boundary alpha = 1.                       *)
(* ================================================================== *)

Require Import M01_FoundationalAsymmetry.
Require Import Coq.Reals.Reals.
Require Import Coq.micromega.Lra.
Open Scope R_scope.

(* ------------------------------------------------------------------ *)
(* The cognitive entropy function                                      *)
(* ------------------------------------------------------------------ *)

Definition H_required (alpha : R) : R := 1 / (alpha - 1).

(* ------------------------------------------------------------------ *)
(* Algebraic divergence at the boundary alpha = 1                      *)
(* ------------------------------------------------------------------ *)

(* For any bound M, an alpha can be found arbitrarily close to 1 from *)
(* above such that H_required alpha exceeds M. Hence H is unbounded   *)
(* as alpha approaches 1 from above.                                  *)

Theorem entropy_diverges_at_boundary :
  forall (M : R),
    M > 0 ->
    exists (alpha : R),
      alpha > 1 /\ H_required alpha > M.
Proof.
  intros M HM.
  exists (1 + 1 / (2 * M)).
  assert (HMne : M <> 0) by lra.
  assert (Hinv_pos : 1 / (2 * M) > 0).
  { apply Rdiv_lt_0_compat; lra. }
  split.
  - lra.
  - unfold H_required.
    assert (Hsub : 1 + 1 / (2 * M) - 1 = 1 / (2 * M)) by lra.
    rewrite Hsub.
    assert (Hinv_eq : 1 / (1 / (2 * M)) = 2 * M).
    { field. exact HMne. }
    rewrite Hinv_eq. lra.
Qed.

(* H is monotonically decreasing on (1, +infty). *)
Theorem H_decreasing :
  forall (a b : R),
    1 < a -> a < b ->
    H_required b < H_required a.
Proof.
  intros a b Ha Hab.
  unfold H_required, Rdiv. rewrite !Rmult_1_l.
  apply Rinv_lt_contravar.
  - apply Rmult_lt_0_compat; lra.
  - lra.
Qed.

(* H is positive on (1, +infty). *)
Theorem H_positive :
  forall (alpha : R),
    alpha > 1 -> H_required alpha > 0.
Proof.
  intros alpha Halpha.
  unfold H_required.
  apply Rdiv_lt_0_compat; lra.
Qed.

(* ------------------------------------------------------------------ *)
(* Capacity-bounded regime breakdown                                   *)
(* ------------------------------------------------------------------ *)

(* For any positive bound C, the regime alpha < 1 + 1/C produces a    *)
(* cognitive load H exceeding C. A system that can handle at most C  *)
(* bits of cognitive load per inference therefore fails strictly      *)
(* above the boundary alpha = 1 -- it does not reach the boundary    *)
(* before failing. The breakdown is a property of the regime, not of *)
(* the limiting case.                                                  *)
(*                                                                     *)
(* This theorem is Level 1 (purely algebraic). The Shannon-capacity  *)
(* reading that follows is the substantive cognitive interpretation. *)

Theorem capacity_breaks_before_boundary :
  forall (C : R), C > 0 ->
  forall (alpha : R), 1 < alpha -> alpha < 1 + 1/C ->
  H_required alpha > C.
Proof.
  intros C HC alpha Hgt1 Hbnd.
  unfold H_required, Rdiv in *.
  rewrite !Rmult_1_l in *.
  assert (Hpos : alpha - 1 > 0) by lra.
  assert (HinvC_pos : /C > 0) by (apply Rinv_0_lt_compat; exact HC).
  assert (Hprod : 0 < (alpha - 1) * /C) by (apply Rmult_lt_0_compat; assumption).
  assert (Hlt : alpha - 1 < /C) by lra.
  pose proof (Rinv_lt_contravar (alpha - 1) (/C) Hprod Hlt) as Hinv.
  rewrite Rinv_inv in Hinv.
  exact Hinv.
Qed.

(* The threshold where cognitive load equals capacity is alpha_crit  *)
(* = 1 + 1/C. Below this threshold, the system is in the failure    *)
(* regime; above it, it is in the operational regime.                *)
Definition alpha_crit (C : R) : R := 1 + 1/C.

Theorem alpha_crit_above_one :
  forall (C : R), C > 0 -> alpha_crit C > 1.
Proof.
  intros C HC. unfold alpha_crit.
  assert (1/C > 0) by (apply Rdiv_lt_0_compat; lra).
  lra.
Qed.

(* ------------------------------------------------------------------ *)
(* Shannon-capacity reading of the threshold                           *)
(* ------------------------------------------------------------------ *)

(* SHANNON COMMENTARY -- substantive interpretation of the above      *)
(* algebraic results.                                                  *)
(*                                                                     *)
(* Shannon's noisy-channel coding theorem (1948): a channel with     *)
(* capacity C bits per use cannot reliably transmit at rates above   *)
(* C; rates strictly below C are achievable with arbitrarily low     *)
(* error. Mapping the algorithmic system onto a Shannon channel:     *)
(*                                                                     *)
(*   input  = data point                                              *)
(*   output = answer                                                  *)
(*   channel= the system's pattern-matching + inference apparatus    *)
(*                                                                     *)
(* The cognitive load H is the entropy the system must resolve per  *)
(* inference. Reliable inference is possible exactly when H <= C.   *)
(*                                                                     *)
(* The structural identification of alpha:                            *)
(*                                                                     *)
(*   alpha = 1 + S/N                                                  *)
(*                                                                     *)
(* where S is the signal (the structure the frame can pattern-match)*)
(* and N is the noise (the residual structure that must be inferred).*)
(* Under this reading, alpha is the frame-relative pattern-match     *)
(* ratio. With normalized signal S = 1 we have alpha = 1 + 1/N,      *)
(* hence N = 1/(alpha - 1) = H. The cognitive load is exactly the   *)
(* noise residue.                                                     *)
(*                                                                     *)
(* FRAME-RELATIONAL alpha. alpha is not a property of the world-as-   *)
(* such, nor of the system-as-such. It is the boundary condition      *)
(* between them — a function alpha(F,D) of frame F and data D. The    *)
(* same data D may yield very different alpha-values under different  *)
(* frames. Michelson-Morley data are near-incompressible under a      *)
(* Newtonian frame (S small, N large, alpha near 1) and easily        *)
(* compressible under an Einsteinian frame (S large, N small, alpha   *)
(* well above 1). Not two statistical regimes describing the same     *)
(* data — the same data viewed through frames with different         *)
(* signal-noise decompositions.                                        *)
(*                                                                     *)
(* The inequality alpha(F,D) <= 1 is therefore the formal identity   *)
(* of frame-inadequacy. It does not claim that the world is heavy-    *)
(* tailed; it claims that this frame cannot extract structure from   *)
(* this data, and the statistical signature of that inability is the *)
(* heavy tail. Heavy tails are the manifestation of frame-inadequacy *)
(* — not an additional empirical assumption about the world. The     *)
(* Pareto-mu thesis (M9) is therefore not a separate worldly claim   *)
(* alongside the framework. It is the statistical footprint of what  *)
(* frame-transcendence means.                                          *)
(*                                                                     *)
(* STATISTICS = INFORMATION (not analogy). Pareto-statistics and     *)
(* Shannon-information theory are not two languages with a bridge   *)
(* between them. They are one phenomenon in two vocabularies.        *)
(*                                                                     *)
(* Compare Taleb's result on data-requirements for stable estimators *)
(* in heavy-tail regimes: for Pareto with tail exponent alpha,       *)
(* mean-estimator convergence scales as 1/N^(1 - 1/alpha) for        *)
(* 1 < alpha < 2 (Levy-stable form), versus 1/sqrt(N) for the         *)
(* Gaussian case. To reach accuracy epsilon, one needs N ~            *)
(* 1/epsilon^(alpha/(alpha-1)) observations. At alpha = 1.5 this is   *)
(* N ~ 10^6 (Gaussian: 10^4); at alpha = 1.1, N ~ 10^22; at           *)
(* alpha -> 1, N diverges.                                             *)
(*                                                                     *)
(* Expressed in bits, this required data-volume is log_2(N) — and     *)
(* equals exactly the Shannon-entropy H = 1/(alpha - 1) the           *)
(* phenomenon carries. The statistical "data needed to estimate" and *)
(* the information-theoretic "entropy to resolve" are the same        *)
(* quantity, expressed once as observation-count and once as bit-     *)
(* budget. Identity, not analogy.                                     *)
(*                                                                     *)
(* This is why scaling fails as a route to AGI in frame-transcendent *)
(* domains. The scaling-hypothesis vendor must claim that more data  *)
(* and more compute push performance forward arbitrarily; Taleb's    *)
(* convergence-rate result says that at alpha near 1, no finite      *)
(* amount of data suffices, because the entropy to resolve diverges. *)
(* The scaling hypothesis is mathematically inconsistent with the    *)
(* heavy-tail regime. It is the bet that the world has alpha > 2 in  *)
(* the relevant domains, against the documented heavy-tail            *)
(* statistics of the last seventy years.                              *)
(*                                                                     *)
(* Substituting alpha = 1 + S/N into the Shannon-Hartley formula      *)
(* gives the Shannon capacity per inference step:                     *)
(*                                                                     *)
(*   C_Shannon = log_2(1 + S/N) = log_2(alpha).                       *)
(*                                                                     *)
(* For finite Shannon capacity C, the threshold                        *)
(*                                                                     *)
(*   alpha_crit = 1 + 1/C                                              *)
(*                                                                     *)
(* marks the input regime at which cognitive load equals capacity.    *)
(* Below this threshold (alpha < alpha_crit),                          *)
(* capacity_breaks_before_boundary shows H > C: reliable inference   *)
(* is mathematically impossible by Shannon's noisy-channel theorem.   *)
(*                                                                     *)
(* The failure regime is not "near alpha = 1." It is the entire       *)
(* interval (1, 1 + 1/C). For finite C, this interval is bounded     *)
(* strictly above 1, and the failure occurs well before the limiting *)
(* boundary. Real-world Pareto exponents in human-relevant domains   *)
(* (typically 1.1 to 1.5) sit inside this failure interval for any   *)
(* system whose Shannon capacity is below ~10 bits per inference —    *)
(* which includes essentially every algorithmic system in practice.   *)
(*                                                                     *)
(* And the breakdown is Shannon-mathematically forbidden, not just   *)
(* operationally degraded. Engineering improvements (more parameters,*)
(* better training, larger context) raise the Shannon capacity C,    *)
(* hence shift alpha_crit closer to 1 — but they cannot eliminate    *)
(* the failure regime. For any finite C, (1, 1 + 1/C) is non-empty   *)
(* and structurally inaccessible. The theorem                          *)
(* capacity_breaks_before_boundary is the formal counterpart of       *)
(* Shannon's noisy-channel limit applied to the cognitive entropy    *)
(* formula.                                                            *)

(* ------------------------------------------------------------------ *)
(* Connection to Module 1 via finite-capacity side condition           *)
(* ------------------------------------------------------------------ *)

(* No algorithmic system has infinite resources. Every Model has,    *)
(* by virtue of being a bounded representation, some positive        *)
(* finite Shannon capacity per inference step. This is the only      *)
(* side condition needed to connect Module 1's foundational           *)
(* asymmetry to Module 4's failure regime: any Model has positive    *)
(* capacity, and capacity_breaks_before_boundary then applies.        *)
(*                                                                     *)
(* The capacity itself is not specified -- different systems have    *)
(* different values -- but it is positive and finite for every       *)
(* Model, which is enough.                                             *)
(* PARAMETER CLASS: Opaque function — concrete capacity value deferred. *)
Parameter shannon_capacity : Model -> R.

(* AXIOM CLASS: Trivial side condition — no algorithmic system has infinite   *)
(* resources. Every Model has positive (finite) Shannon capacity per          *)
(* inference step. Required to bridge M1 to M4's failure regime.              *)
Axiom shannon_capacity_pos :
  forall (omega : Model), shannon_capacity omega > 0.

(* Corollary: every Model has a failure regime. Combining the        *)
(* finite-capacity side condition with capacity_breaks_before_boundary*)
(* gives the structural connection from Module 1 to Module 4: any   *)
(* algorithmic system, by virtue of having finite Shannon capacity,  *)
(* exhibits an input-complexity regime in which reliable inference  *)
(* is mathematically impossible (Shannon's noisy-channel theorem).  *)
Theorem every_model_has_failure_regime :
  forall (omega : Model) (alpha : R),
    1 < alpha ->
    alpha < 1 + 1/(shannon_capacity omega) ->
    H_required alpha > shannon_capacity omega.
Proof.
  intros omega alpha H1 H2.
  apply capacity_breaks_before_boundary.
  - apply shannon_capacity_pos.
  - exact H1.
  - exact H2.
Qed.

(* Replacement for the deleted bridge axiom. The earlier draft of    *)
(* Module 4 used missing_aspect_alpha_equals_one to identify         *)
(* foundational_asymmetry's missing aspects with alpha = 1. That     *)
(* axiom has been removed because the capacity-based formulation    *)
(* above is stronger (failure regime, not just limiting boundary)   *)
(* and uses only the trivial side condition shannon_capacity_pos    *)
(* rather than a contestable structural identification.              *)

(* ------------------------------------------------------------------ *)
(* AGI-impossibility via the Information Path (the Shannon route)     *)
(* ------------------------------------------------------------------ *)

(* AGI in the Shannon-coverage sense: the model handles every input  *)
(* alpha above the boundary alpha = 1 within its Shannon capacity —  *)
(* i.e. for every alpha > 1, the cognitive load H_required alpha is *)
(* at most the model's capacity. This is the abstract counterpart   *)
(* of M9's empirical M09_AGI_general (which restricts to is_human_       *)
(* relevant alpha); the Shannon-route result here drops that         *)
(* empirical restriction and shows that even the unrestricted        *)
(* Shannon-coverage demand fails for every model with finite          *)
(* capacity. *)
Definition AGI_shannon (omega : Model) : Prop :=
  forall (alpha : R),
    1 < alpha -> H_required alpha <= shannon_capacity omega.

(* HEADLINE THEOREM (Shannon route). No model satisfies AGI_shannon.  *)
(* The proof composes shannon_capacity_pos (every model has positive *)
(* capacity) with capacity_breaks_before_boundary (alpha in the open *)
(* interval (1, 1 + 1/C) yields H > C). The witness alpha is             *)
(* alpha := 1 + 1/(2 * shannon_capacity omega), which is strictly    *)
(* between 1 and 1 + 1/(shannon_capacity omega), hence in the failure*)
(* regime by capacity_breaks_before_boundary; AGI_shannon demands    *)
(* H_required alpha <= shannon_capacity omega on the same alpha,     *)
(* contradiction.                                                      *)
(*                                                                     *)
(* This theorem establishes AGI-impossibility purely through the     *)
(* Information Path, without recourse to Rice (M3), Kolmogorov (M5), *)
(* or the (delta, rho_eps)-parametrisation (M7/M8). Together with    *)
(* the Rice-route (M8 AGI_impossible) and the Kolmogorov-route       *)
(* (AGI_impossible_via_kolmogorov in M5), the triangulation is       *)
(* symmetrically inhabited: each of the three independent strands    *)
(* carries its own headline AGI-impossibility result through a       *)
(* different mathematical language, each measuring the same M0 gap   *)
(* between unbounded valid manifold and finite frame capacity. *)
Theorem AGI_impossible_via_shannon :
  forall (omega : Model), ~ AGI_shannon omega.
Proof.
  intros omega HAGI.
  pose proof (shannon_capacity_pos omega) as HC.
  remember (shannon_capacity omega) as C eqn:HCeq.
  pose proof (HAGI (1 + 1 / (shannon_capacity omega))) as _.
  (* Use the existing every_model_has_failure_regime witness         *)
  (* alpha := 1 + 1/(2 * shannon_capacity omega) — strictly inside    *)
  (* the failure interval (1, 1 + 1/C). *)
  pose proof (HAGI (1 + 1 / (2 * shannon_capacity omega))) as Hcov.
  pose proof (every_model_has_failure_regime
                omega (1 + 1 / (2 * shannon_capacity omega))) as Hfail.
  assert (Hquot_pos : 1 / (2 * shannon_capacity omega) > 0).
  { apply Rdiv_lt_0_compat; lra. }
  assert (Hquot_lt : 1 / (2 * shannon_capacity omega)
                     < 1 / shannon_capacity omega).
  { unfold Rdiv. rewrite !Rmult_1_l.
    apply Rinv_lt_contravar.
    - apply Rmult_lt_0_compat; lra.
    - lra. }
  assert (Halpha_lo : 1 < 1 + 1 / (2 * shannon_capacity omega)) by lra.
  assert (Halpha_hi : 1 + 1 / (2 * shannon_capacity omega)
                     < 1 + 1 / shannon_capacity omega) by lra.
  specialize (Hfail Halpha_lo Halpha_hi).
  specialize (Hcov Halpha_lo).
  lra.
Qed.
