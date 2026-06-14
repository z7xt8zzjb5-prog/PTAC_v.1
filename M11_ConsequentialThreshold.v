(* ================================================================== *)
(* MODULE 11: Consequential Threshold and Pareto-Dominance Diagonal     *)
(*                                                                     *)
(* Prolegomena to a Theory of Algorithmic Cognition I                             *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* The universal-coverage AGI definition in M9 (every human-relevant   *)
(* alpha must be handled) is the strictest reading. Standard AGI       *)
(* working-definitions and ICB I §2.3 demand only majority coverage:   *)
(* a threshold theta >= 1/2 of the consequential weight of human-     *)
(* relevant problems. M9's existence-form pareto_mu thesis is          *)
(* sufficient for the universal reading; it is not by itself           *)
(* sufficient for the threshold reading.                                *)
(*                                                                     *)
(* M11 closes that gap by inverting the move. Rather than              *)
(* strengthening the Pareto thesis on the world side, it converts      *)
(* AGI-theta-possibility into a constraint on the world: AGI at        *)
(* threshold theta requires that the failure regime carry at most      *)
(* (1 - theta) of human-relevant consequential weight. The empirical   *)
(* Pareto-dominance thesis (ICB II §9 Theorem 9.2/9.3, Fat-Tailed     *)
(* Consequentiality of Human Life) then makes the headline-claim      *)
(* formal: in a heavy-tail world, AGI at any threshold theta >= 1/2    *)
(* is impossible.                                                        *)
(*                                                                     *)
(* The module introduces a single opaque parameter consequential_share *)
(* on regions of the alpha-space, plus one operational axiom that      *)
(* normalises the failure and solved regions of human-relevant         *)
(* problems to total share 1. The full Lebesgue-measure machinery      *)
(* belongs to V2 / CSI_Architecture; here, the diagonalisation         *)
(* theorem and its threshold consequence are formally provable on       *)
(* the framework operationalisation alone.                              *)
(*                                                                     *)
(* RELATIONSHIP TO M9. M9 proves that under pareto_mu_thesis            *)
(* (existence form), no Model satisfies UNIVERSAL coverage of           *)
(* human-relevant alpha. M11 proves that under                          *)
(* pareto_dominance_thesis (dominance form), no Model satisfies        *)
(* THRESHOLD-theta coverage for any theta >= 1/2. M9 covers the        *)
(* strict reading; M11 covers the operative one. A reviewer            *)
(* rejecting universal coverage as too strict is met by M11; a         *)
(* reviewer rejecting M11's dominance thesis as empirically too        *)
(* strong is met by M9. The two routes close the strawman from both   *)
(* sides.                                                                *)
(*                                                                     *)
(* RHETORICAL FORM — the DIaPR-Diagonalisation                          *)
(* (Diagonalize a Predictable Reality). The diagonal                    *)
(* itself is the rhetorically strongest form of the impossibility      *)
(* argument. Instead of asserting Pareto-dominance and concluding      *)
(* AGI-impossibility, ask what the world would have to look like      *)
(* for AGI-theta to be possible at all. The answer: a world in        *)
(* which the failure regime carries at most (1 - theta) of human-     *)
(* relevant consequential weight. For theta = 0.5 that means a        *)
(* failure regime carrying at most half — i.e. a light-tailed         *)
(* distribution with human-relevant alpha-values uniformly bounded    *)
(* away from the Pareto boundary alpha = 1. The heavy-tail            *)
(* statistics of the real world (Mandelbrot, Taleb, Resnick)          *)
(* decisively reject this. Whoever asserts AGI-theta-possibility for *)
(* theta >= 1/2 is therefore implicitly asserting that the AGI-       *)
(* relevant consequential domains of the world are uniformly light-   *)
(* tailed, against the documented statistical record of economic,     *)
(* scientific, social and existential outcome distributions. That is *)
(* the burden the AGI-thesis must carry.                               *)
(*                                                                     *)
(* TERMINOLOGICAL NOTE. We deliberately avoid the phrase               *)
(* subexponential distribution because in probability theory that     *)
(* term denotes a HEAVY-TAIL class (class S in the Embrechts-Goldie-  *)
(* Veraverbeke sense — Pareto, log-normal, Weibull with shape below   *)
(* 1). The anti-AGI world is the opposite: light-tailed and           *)
(* exponentially bounded, with consequentiality concentrated rather   *)
(* than spread across extremes. The geometric phrasing — uniformly    *)
(* bounded away from alpha = 1 — is the most precise. AGI-possible   *)
(* worlds are worlds in which human-relevant alpha-values do not      *)
(* approach the Pareto singularity arbitrarily closely.                *)
(* ================================================================== *)

Require Import M01_FoundationalAsymmetry.
Require Import M04_InformationPath.
Require Import M09_AGI_general.
Require Import Coq.Reals.Reals.
Require Import Coq.micromega.Lra.
Open Scope R_scope.

(* ------------------------------------------------------------------ *)
(* Consequential measure on alpha-regions                              *)
(* ------------------------------------------------------------------ *)

(* PARAMETER CLASS: Opaque function — consequential weight of an       *)
(* alpha-region within the human-relevant problem space. The full     *)
(* measure-theoretic apparatus (sigma-algebra, Lebesgue integral,     *)
(* etc.) is deliberately not introduced; consequential_share is       *)
(* treated as an opaque [0,1]-valued region functional, with the     *)
(* operational properties needed for the diagonalisation result      *)
(* established by axiom rather than constructed measure-theoretically. *)
(* This keeps the V1 module light; a full measure-theoretic           *)
(* formalisation belongs to V2 / CSI_Architecture.                    *)
Parameter consequential_share : (R -> Prop) -> R.

(* ------------------------------------------------------------------ *)
(* Operational axiom: failure and solved regimes partition             *)
(* ------------------------------------------------------------------ *)

(* AXIOM CLASS: Framework operationalisation. Within the human-       *)
(* relevant problem class, the failure regime (alpha in pareto_regime *)
(* under the system's capacity) and the solved regime (H_required     *)
(* alpha <= shannon_capacity omega) are complementary by construction *)
(* of pareto_regime: alpha lies in the open interval (1, 1 + 1/C) iff *)
(* H_required alpha = 1/(alpha - 1) > C. The axiom asserts that these *)
(* two complementary regions, restricted to the human-relevant alpha  *)
(* class, normalise to total consequential share 1.                    *)
(*                                                                     *)
(* This axiom is the framework's operational definition of the        *)
(* normalised consequential measure: it does not derive from a built  *)
(* measure structure, it stipulates the partition relation that V1    *)
(* needs for the diagonalisation theorem. A V2 measure-theoretic      *)
(* refactor would derive this axiom from a constructed measure on    *)
(* the alpha-space; in V1 it is named as an operationalisation.       *)
(* FIX 2026-06-13 (Befund H1): the solved regime must be guarded by      *)
(* 1 < alpha. H_required alpha = 1/(alpha-1) is 0 at alpha=1 (Coq's       *)
(* total-division convention 1/0 = 0) and negative for alpha < 1, so the *)
(* divergent cliff (alpha <= 1) would otherwise satisfy H_required <= C   *)
(* and be miscounted as SOLVED. alpha <= 1 is always failure (the model  *)
(* lives on the open side of the cut, alpha > 1). The partition predicates *)
(* below match failure_regime_share / solved_regime_share exactly.        *)
Axiom failure_solved_partition :
  forall (omega : Model),
    consequential_share
      (fun alpha => is_human_relevant alpha /\
                    (alpha <= 1 \/ pareto_regime alpha (shannon_capacity omega)))
    +
    consequential_share
      (fun alpha => is_human_relevant alpha /\ 1 < alpha /\
                    H_required alpha <= shannon_capacity omega)
    = 1.

(* ------------------------------------------------------------------ *)
(* Definitions: failure regime share, AGI threshold                    *)
(* ------------------------------------------------------------------ *)

(* The consequential share of the failure regime under capacity C —    *)
(* the share of human-relevant consequential weight that lies where   *)
(* a Model with capacity C cannot reliably infer. *)
Definition failure_regime_share (C : R) : R :=
  consequential_share
    (fun alpha => is_human_relevant alpha /\
                  (alpha <= 1 \/ pareto_regime alpha C)).

(* The consequential share of the solved regime for a given Model —   *)
(* the share of human-relevant consequential weight on which the      *)
(* Model achieves reliable inference. *)
Definition solved_regime_share (omega : Model) : R :=
  consequential_share
    (fun alpha => is_human_relevant alpha /\ 1 < alpha /\
                  H_required alpha <= shannon_capacity omega).

(* AGI at threshold theta: the Model achieves reliable inference on   *)
(* at least theta of the human-relevant consequential weight. The     *)
(* universal-coverage form of M9 is recovered at theta = 1; the       *)
(* ICB I §2.3 majority form is theta = 1/2; lab working-definitions   *)
(* generally sit at theta in [0.5, 0.8] depending on the chosen        *)
(* operationalisation. *)
Definition AGI_threshold (omega : Model) (theta : R) : Prop :=
  solved_regime_share omega >= theta.

(* ------------------------------------------------------------------ *)
(* The diagonalisation theorem                                         *)
(* ------------------------------------------------------------------ *)

(* THEOREM: AGI at threshold theta requires the world's consequentiality
   distribution to place at most (1 - theta) of human-relevant
   consequential weight in the failure regime. This is the
   diagonalisation: the AGI-threshold claim translates directly into a
   constraint on the world distribution.

   Proof: by failure_solved_partition, failure_share + solved_share = 1.
   AGI_threshold says solved_share >= theta. Subtracting:
   failure_share = 1 - solved_share <= 1 - theta. *)
Theorem AGI_threshold_requires_distribution :
  forall (omega : Model) (theta : R),
    AGI_threshold omega theta ->
    failure_regime_share (shannon_capacity omega) <= 1 - theta.
Proof.
  intros omega theta HAGI.
  unfold AGI_threshold, solved_regime_share in HAGI.
  unfold failure_regime_share.
  pose proof (failure_solved_partition omega) as Hpart.
  lra.
Qed.

(* ------------------------------------------------------------------ *)
(* Empirical bridge: the Pareto-dominance thesis                       *)
(* ------------------------------------------------------------------ *)

(* HYPOTHESIS (Level-3, empirical) — Pareto-dominance thesis. For any
   realistic positive Shannon capacity, the failure regime carries
   strictly more than half of the human-relevant consequential weight.

   This is the dominance-form of Pareto-mu, formulated in prose as
   ICB II Theorem 9.2 ("Fat-Tailed Consequentiality of Human Life") and
   Theorem 9.3 (Pareto Concentration). It is strictly stronger than the
   existence-form pareto_mu_thesis used in M9: it asserts not only that
   some human-relevant alpha lies in the failure regime, but that the
   failure regime collectively carries the consequential majority.

   The thesis is empirical, defended in commentary on the heavy-tail
   statistics literature (Taleb 2020, Resnick 2007, Mandelbrot, plus
   the documented Pareto-concentration in economic, scientific, social
   and existential outcome distributions of the past century). It is
   carried as an explicit Prop hypothesis, not promoted to axiom — same
   audit-trail discipline as pareto_mu_thesis in M9. *)
Definition pareto_dominance_thesis : Prop :=
  forall C : R, C > 0 ->
    failure_regime_share C > / 2.

(* ------------------------------------------------------------------ *)
(* The threshold-AGI impossibility headline                             *)
(* ------------------------------------------------------------------ *)

(* HEADLINE THEOREM. Under the Pareto-dominance thesis, no Model
   achieves AGI at any threshold theta >= 1/2. The proof composes the
   diagonalisation theorem (AGI-theta requires failure_share <= 1 - theta)
   with the dominance hypothesis (failure_share > 1/2): for theta >= 1/2,
   1 - theta <= 1/2, contradicting the dominance bound.

   This is the formal counterpart of the DIaPR claim: AGI as
   commonly understood — coverage of the majority of consequential
   human-relevant problems — is impossible in a heavy-tail world. *)
Theorem AGI_majority_impossible_under_pareto_dominance :
  pareto_dominance_thesis ->
  forall (omega : Model) (theta : R),
    theta >= / 2 ->
    ~ AGI_threshold omega theta.
Proof.
  intros Hdom omega theta Htheta HAGI.
  pose proof (Hdom (shannon_capacity omega) (shannon_capacity_pos omega))
    as Hfail.
  pose proof (AGI_threshold_requires_distribution omega theta HAGI)
    as Hreq.
  lra.
Qed.

(* ------------------------------------------------------------------ *)
(* Contrapositive form: AGI requires a non-heavy-tail world             *)
(* ------------------------------------------------------------------ *)

(* The rhetorically strongest packaging. Rather than asserting the
   dominance thesis and concluding AGI-impossibility, ask what the
   world would have to look like for AGI at threshold theta to be
   possible. Answer: a world in which the failure regime carries at
   most (1 - theta) of human-relevant consequential weight. For
   theta >= 1/2, this means the failure regime carries at most half —
   a light-tailed, exponentially-bounded consequentiality
   distribution, with human-relevant alpha-values uniformly bounded
   away from the Pareto boundary alpha = 1.

   Whoever asserts AGI-theta possibility for theta >= 1/2 thereby
   implicitly asserts that the AGI-relevant consequential domains
   are uniformly light-tailed. The empirical question — are the
   AGI-relevant domains uniformly bounded away from alpha = 1? — is
   then made explicit and defensible on standard heavy-tail-statistics
   grounds, not buried in a Coq axiom. *)
Theorem AGI_majority_requires_non_dominance :
  forall (omega : Model) (theta : R),
    theta >= / 2 ->
    AGI_threshold omega theta ->
    ~ pareto_dominance_thesis.
Proof.
  intros omega theta Htheta HAGI Hdom.
  exact (AGI_majority_impossible_under_pareto_dominance
           Hdom omega theta Htheta HAGI).
Qed.

(* ------------------------------------------------------------------ *)
(* Diagonal reading: what would an AGI-possible world look like?       *)
(* ------------------------------------------------------------------ *)

(* The theorem can be read not only as                                  *)
(*                                                                     *)
(*   Pareto-dominance => no AGI at theta >= 1/2,                       *)
(*                                                                     *)
(* but as the diagnostic question                                       *)
(*                                                                     *)
(*   What would the world have to be like for AGI-theta to be possible?*)
(*                                                                     *)
(* The answer: the human-relevant consequential domains would have to *)
(* be non-Pareto in the precise sense that the diagonal construction  *)
(* fails. There would have to exist some finite capacity C such that  *)
(* no human-relevant alpha lies in the failure interval (1, 1 + 1/C). *)
(* Equivalently: human-relevant alpha-values would have to be          *)
(* uniformly bounded away from the boundary alpha = 1 by some positive*)
(* eta > 0. With H_required alpha = 1/(alpha - 1), bounded away by    *)
(* eta gives H_required <= 1/eta uniformly, so a system with capacity *)
(* C >= 1/eta could in principle cover the class.                     *)
(*                                                                     *)
(* The Pareto-mu existence thesis (M9) and its dominance form (this   *)
(* module) say exactly that this anti-diagonal condition fails. For   *)
(* every finite C, at least one human-relevant alpha_C lies in        *)
(* (1, 1 + 1/C); the dominance form asserts further that such alpha_C *)
(* carry the consequential majority.                                    *)
(*                                                                     *)
(* The diagonalisation is structurally close to the classical diagonal*)
(* arguments of Cantor, Goedel, Turing, and Rice. It does not require *)
(* a measure-theoretic count of failure-regime mass — only the per-   *)
(* system existence of a failure-regime alpha (M9 form), or its        *)
(* weighted dominance (this module's form). What this buys is a       *)
(* shift of burden. PTAC does not dogmatically claim AGI is           *)
(* impossible no matter what; it claims that for AGI to be possible,  *)
(* the world's AGI-relevant domains would have to take a very         *)
(* specific structural form — light-tailed and uniformly bounded away *)
(* from the Pareto boundary. The empirical claim of PTAC is that the  *)
(* real-world AGI-relevant domains do not have this form.              *)
(*                                                                     *)
(* This turns the argument from proclamation into diagnostic test.    *)

(* ------------------------------------------------------------------ *)
(* Reading                                                              *)
(* ------------------------------------------------------------------ *)

(* M9 closes universal coverage (theta = 1). It does not by itself    *)
(* close majority coverage, which is what ICB I §2.3 and the standard *)
(* working definitions actually mean by AGI. M11 closes that gap by   *)
(* inverting the question. AGI-theta-possibility at any theta >= 1/2  *)
(* becomes a structural constraint on the world: the failure regime   *)
(* may carry at most (1 - theta) of human-relevant consequential      *)
(* weight. The Pareto-dominance thesis (ICB II §9) says the failure   *)
(* regime carries the majority. The two conditions cannot coexist.    *)
(*                                                                     *)
(* The diagonalisation is the point, not the impossibility. The       *)
(* impossibility falls out once one notices that the required world-  *)
(* shape — light-tailed and uniformly bounded away from alpha = 1 —   *)
(* is not the world we are in. The empirical question is then made    *)
(* explicit and defensible on heavy-tail-statistics grounds           *)
(* (Mandelbrot, Taleb, Resnick), rather than buried in a Coq axiom.   *)
(*                                                                     *)
(* The heavy-tail statistics themselves are not formalised here.      *)
(* consequential_share is opaque; failure_solved_partition is         *)
(* axiomatised. A measure-theoretic refactor — sigma-algebra on       *)
(* alpha-space, partition derived from a constructed measure rather   *)
(* than stipulated — belongs to V2 and CSI_Architecture; V1 takes the *)
(* partition as framework operationalisation, with the substantive    *)
(* empirical defense in ICB II §9. Theta < 1/2 is a separate matter:  *)
(* the diagonalisation theorem still holds (failure_share <= 1 -      *)
(* theta), but Pareto-dominance no longer contradicts it. Whether     *)
(* AGI-30%-coverage is possible is not a question this module         *)
(* answers — and not a question ICB I §2.3 admits as AGI in the       *)
(* first place.                                                        *)
(* ------------------------------------------------------------------ *)
