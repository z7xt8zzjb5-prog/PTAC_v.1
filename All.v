(* ================================================================== *)
(* MASTER FILE: PTAC                                                    *)
(*                                                                     *)
(* Prolegomena to a Theory of Algorithmic Cognition I - all modules               *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* Opening this file in CoqIDE loads every module's compiled .vo.     *)
(* Stepping through it does NOT re-verify the proofs (Coq trusts      *)
(* the .vo files); for full re-verification use 'make' from the       *)
(* terminal, which recompiles every .v file from scratch.             *)
(*                                                                     *)
(* AI-collaboration disclosure. This Coq formalization was developed  *)
(* in collaboration with AI systems in clearly distinguished roles:   *)
(* concepts, theory, and architecture are the sole responsibility of  *)
(* the author; Coq implementation was carried out with Anthropic      *)
(* Claude (via Claude Code) as implementation assistant under the     *)
(* author's editorial control and direction; multiple revisions were *)
(* red-teamed against OpenAI GPT and Google Gemini as adversarial    *)
(* reviewers. Full Acknowledgements: see README.md.                   *)
(* ================================================================== *)

(* ================================================================== *)
(* TWO-STAGE ARCHITECTURE                                              *)
(*                                                                     *)
(* The framework operates on two levels. The separation is             *)
(* methodologically important: each stage has its own modal status    *)
(* and its own attack surface; rejecting one stage does not collapse  *)
(* the other.                                                           *)
(*                                                                     *)
(* STAGE 1 \u2014 AGI per se (analytic). The pure definition: an             *)
(* algorithmic system that is autonomous, halt-bounded, and            *)
(* structurally general. Stage 1 establishes that AGI per se is        *)
(* impossible by analytic argument alone, independent of empirical    *)
(* world-assumptions. The argument is a TRIANGULATION through three   *)
(* structurally independent strands, plus a CATEGORICAL BRACKET that  *)
(* re-reads the triangulation in functorial vocabulary.                *)
(*                                                                     *)
(* TRIANGULATION (three independent strands of the analytic argument): *)
(*                                                                     *)
(*   (1) Computability (M3 M03_ComputabilityPath, Rice): frame-adequacy  *)
(*       as a semantic property of computable functions is            *)
(*       undecidable from within. The system cannot algorithmically  *)
(*       decide whether its own representation is up to the task.    *)
(*                                                                     *)
(*   (2) Information (M4 M04_InformationPath, Shannon-Pareto):           *)
(*       H = 1/(alpha-1) diverges at alpha = 1; for any finite       *)
(*       Shannon capacity C, the failure regime (1, 1+1/C) is        *)
(*       mathematically forbidden by the noisy-channel theorem.      *)
(*       Every finite-capacity Model has a failure regime.            *)
(*                                                                     *)
(*   (3) Complexity (M5 M05_ComplexityPath, Kolmogorov-Chaitin):         *)
(*       unbounded aspect-complexity against finite frame-capacity   *)
(*       (pigeonhole), plus Chaitin self-blindness on the complexity *)
(*       boundary.                                                    *)
(*                                                                     *)
(* These three strands are independent: rejecting one (e.g.           *)
(* "Rice does not apply") does not collapse the others. They           *)
(* compose into the structural-analytic AGI corollary M8              *)
(* (AGI_impossible) via the Inference Trilemma: discreteness +        *)
(* conservation + implementable + halting + openness is jointly       *)
(* inconsistent.                                                       *)
(*                                                                     *)
(* CATEGORICAL BRACKET (M10 M10_FunctorialAsymmetry):                     *)
(*                                                                     *)
(* Not a fourth strand, but the *categorical re-reading* of the       *)
(* triangulation. The structural Frame-asymmetry that each strand    *)
(* exhibits in its own vocabulary (computability, information,        *)
(* complexity) takes a single categorical form: functorial asymmetry *)
(* between frames. Newton -> Einstein is the canonical historical    *)
(* witness. The bracket is anschlussfaehig (connectable) to other    *)
(* category-theoretic frameworks (Tarski, Lawvere, Yoneda, Topos)    *)
(* and dissolves the strawman attack on quantitative coverage by      *)
(* reformulating AGI as categorical accessibility (AGI_class_based). *)
(*                                                                     *)
(* The bracket itself does NOT carry an independent Stage-1 argument *)
(* \u2014 it re-expresses the triangulation in higher abstraction. The    *)
(* categorical machinery (Category, Functor, faithful) does not      *)
(* contribute to the proof of AGI_impossible_functorial; it provides *)
(* the vocabulary in which the empirical hypothesis (frame_jump_     *)
(* thesis, Stage 2) is formulated.                                    *)
(*                                                                     *)
(* STAGE 2 \u2014 AGI in the world (empirical). The empirical               *)
(* specialisation: in the real world, AGI is required to cover the    *)
(* majority of human-relevant problems by frequency or                *)
(* consequentiality (ICB I \u00a72.3, ICB II Def 2.2). Stage 2             *)
(* establishes AGI-in-the-world impossibility under three named      *)
(* Prop-hypotheses, each modulating the same empirical commitment    *)
(* (the world delivers inputs that exceed bounded frames) in a       *)
(* different vocabulary:                                                *)
(*                                                                     *)
(*   - pareto_mu_thesis (M9, existence form): for any realistic      *)
(*     capacity, at least one human-relevant alpha lies in the       *)
(*     failure regime. Defeats universal coverage. Distributional    *)
(*     vocabulary.                                                    *)
(*                                                                     *)
(*   - pareto_dominance_thesis (M11, dominance form, DIaPR-          *)
(*     Diagonalisation = Diagonalize a Predictable Reality): the     *)
(*     failure regime carries strictly more than half of human-       *)
(*     relevant consequential weight. Defeats threshold-theta         *)
(*     coverage for theta >= 1/2. Distributional vocabulary,         *)
(*     strictly stronger than M9.                                      *)
(*                                                                     *)
(*   - frame_jump_thesis (M10, categorical \u2200\u2203 form): for every       *)
(*     algorithmic frame there exists a required-for-human-domain    *)
(*     frame in functorial asymmetry to it. Witnesses: Newton ->    *)
(*     Einstein -> Quantum. Categorical vocabulary; the empirical   *)
(*     bridge of the Stage-1 categorical bracket.                    *)
(*                                                                     *)
(* The three Stage-2 hypotheses are NOT independent argumentative    *)
(* routes. They are three vocabularies \u2014 distributional (M9, M11)    *)
(* and categorical (M10) \u2014 for the same empirical commitment, each   *)
(* with its own attack surface. M11 is strictly stronger             *)
(* than M9 (dominance implies existence); M10 is parallel to both,   *)
(* expressing the commitment in categorical rather than measure-     *)
(* theoretic form. All three are Props, never promoted to formal     *)
(* axioms; every consuming theorem carries the hypothesis visibly    *)
(* in its statement and audit trail.                                  *)
(*                                                                     *)
(* WHAT A REVIEWER MUST DO:                                            *)
(*                                                                     *)
(* To dismiss Stage 1, a reviewer must reject one of three            *)
(* independent classical theorems (Rice, Shannon-Hartley, Kolmogorov *)
(* -Chaitin) \u2014 or abandon the open-world condition that defines AGI. *)
(* To dismiss Stage 2, a reviewer must reject the empirical          *)
(* commitment in three different vocabularies (M9, M10, M11). Heavy-*)
(* tail rejection has to defeat all three simultaneously.             *)
(*                                                                     *)
(* The Coq below records the analytic stage completely; Stage-2      *)
(* hypotheses live in M9, M10, M11 as named Props with explicit      *)
(* historical witnesses. For the audit trail and the falsification   *)
(* conditions, see the trailing PHILOSOPHICAL READING block at the   *)
(* end of this file.                                                   *)
(* ================================================================== *)

(* ================================================================== *)
(* TWO INDEPENDENT CLOSURE ROUTES INSIDE STAGE 1                       *)
(*                                                                     *)
(* The analytic stage rests on two structurally distinct closure      *)
(* mechanisms. Both are necessary; they apply to different classes    *)
(* of systems and counter different lines of attack. Escaping one     *)
(* route does not evade Stage 1, because the other still applies.    *)
(*                                                                     *)
(* ROUTE A \u2014 open-world asymmetry (Module 2). The real-world domain   *)
(* to which an algorithmic frame is applied is not exhausted by any  *)
(* fixed frame. Closure fails from outside: the world manifests       *)
(* aspects no fixed Frame captures within tolerance. This is the     *)
(* AlgDomain.alg_asymmetry constructor obligation in M2.              *)
(*                                                                     *)
(* Route A applies to algorithmic systems facing real, embedded,      *)
(* consequential domains. It does not apply to artificially closed   *)
(* task specifications \u2014 pure chess, benchmark classification,       *)
(* database lookup \u2014 which are closed by stipulation, having been    *)
(* obtained by bracketing away the real-world embedding. The          *)
(* framework's intended object is unbracketed real-world situations; *)
(* closed task projections fall outside its scope and are not         *)
(* counterexamples (see SCOPE NOTE in M2).                            *)
(*                                                                     *)
(* ROUTE B \u2014 reflexive formal closure (Modules 3 and 5). Even when a *)
(* domain is formally closed, if the system is strong enough to      *)
(* encode its own computations or to pose its own adequacy as a      *)
(* decision question, semantic closure fails by G\u00f6del/Rice/Chaitin   *)
(* from inside. The Implementable-guarded forms of rice_theorem (M3) *)
(* and chaitin_self_blindness (M5) capture this.                      *)
(*                                                                     *)
(* Route B applies to systems sufficiently expressive in the          *)
(* G\u00f6del/Rice sense \u2014 recursively axiomatisable, capable of          *)
(* representing their own syntax and semantic decisions. Trivially   *)
(* weak systems (e.g. pure tic-tac-toe as a decidable rule game)     *)
(* escape Route B because they are too weak for self-reference, but *)
(* they are also irrelevant for AGI by construction (no autonomy,    *)
(* no generality).                                                      *)
(*                                                                     *)
(* The two routes are independent. Route A breaks closure from        *)
(* outside (the world exceeds the frame); Route B breaks closure     *)
(* from inside (self-reference exceeds the system). A finite toy     *)
(* game might escape Route A as a counterexample (closed by           *)
(* stipulation), but if it is G\u00f6del-class strong it falls under      *)
(* Route B. A sub-G\u00f6del toy might escape Route B (too weak for       *)
(* self-reference) but is also too weak to be a candidate for AGI    *)
(* in the first place. The conjunction therefore covers exactly the *)
(* class of systems AGI claims would have to be: strong enough for  *)
(* non-trivial cognition (Route B applicable) and embedded in the    *)
(* real world (Route A applicable).                                    *)
(*                                                                     *)
(* The category-theoretic formulation in M10 (M10_FunctorialAsymmetry)   *)
(* unifies both routes at the level of structure. Functorial         *)
(* asymmetry is the categorical signature of frame transcendence;   *)
(* the asymmetry manifests as Route A when the F1->F2 gap lies in   *)
(* the world-frame relation, and as Route B when the gap lies in    *)
(* the system's self-reference relation. Same structural fact, two  *)
(* different sites of manifestation.                                  *)
(* ================================================================== *)

Require Import M00_OntologicalManifold.
Require Import M01_FoundationalAsymmetry.
Require Import M02_AlgorithmicSpecialization.
Require Import M02b_OntologicalOrthogonality.
Require Import M03_ComputabilityPath.
Require Import M04_InformationPath.
Require Import M12_ThreeRegimes.
Require Import M13_QuadraticFeedback.
Require Import M14_FrameRelativeAlpha.
Require Import M05_ComplexityPath.
Require Import M04b_ShannonPareto.
Require Import M05c_InferenceTrilemma.
Require Import M03b_RiceQuestion.
Require Import M06_Convergence.
Require Import M07_AlgorithmicClosure.
Require Import M08_AGICorollary.
Require Import M09_AGI_general.
Require Import M10_FunctorialAsymmetry.
Require Import M11_ConsequentialThreshold.
Require Import Witness_Consistency.
Require Import M15_CapacityCliff.
Require Import M16_GodelAsymptote.

(* ------------------------------------------------------------------ *)
(* Print the dependency tree of every main theorem                     *)
(* ------------------------------------------------------------------ *)

(* Module 0 — M00_OntologicalManifold (single substantive root commitment) *)
Print Assumptions frame_nonclosure.

(* Module 1 — derived from M0 *)
Print Assumptions foundational_asymmetry.
Print Assumptions modeled_richer_than_model.
Print Assumptions model_not_identical_to_modeled.

(* Module 2 *)
Print Assumptions icb_baseline.
Print Assumptions icb_baseline_strong.

(* Ontological Orthogonality (ICB III \u00a75 / ICB II \u00a77.1.4) *)
Print Assumptions ontological_orthogonality.
Print Assumptions scaling_does_not_help.

(* Module 3 *)
Print Assumptions frame_adequacy_undecidable.
Print Assumptions AGI_impossible_via_computability.
Print Assumptions AGI_impossible_via_rice.

(* Module 4 *)
Print Assumptions entropy_diverges_at_boundary.
Print Assumptions capacity_breaks_before_boundary.
Print Assumptions alpha_crit_above_one.
Print Assumptions every_model_has_failure_regime.
Print Assumptions AGI_impossible_via_shannon.

(* Module 12 — M12_ThreeRegimes *)
Print Assumptions phase_boundary.
Print Assumptions regime_I.
Print Assumptions regime_II.
Print Assumptions regime_III_pole.
Print Assumptions H_monotone_decreasing.

(* Module 13 — M13_QuadraticFeedback *)
Print Assumptions sensitivity_is_H_squared.
Print Assumptions exact_difference_quotient.
Print Assumptions sensitivity_increases.

(* Module 14 — M14_FrameRelativeAlpha + IOpenER *)
Print Assumptions IOpenER_raises_entropy.
Print Assumptions Shannon_normal_lowers_entropy.
Print Assumptions IOpenER_can_cross_boundary.
Print Assumptions paradox_entropy_diverges.
Print Assumptions alpha_snr_identity.
Print Assumptions H_frame_inverse_snr.
Print Assumptions phase_boundary_snr.

(* Module 5 *)
Print Assumptions every_model_has_missing_aspect.
Print Assumptions every_model_has_high_complexity_aspect.
Print Assumptions complexity_path_main.
Print Assumptions AGI_impossible_via_kolmogorov.

(* M04b_ShannonPareto *)
Print Assumptions shannon_pareto_decomposition.
Print Assumptions shannon_pareto_scaled.

(* M05c_InferenceTrilemma *)
Print Assumptions conservation_law.
Print Assumptions exits_exhaustive.
Print Assumptions exits_exhaustive_param.
Print Assumptions exitmode_satisfies_premises.
Print Assumptions halting_implies_pays_param.
Print Assumptions halting_exits_pay.

(* M03b_RiceQuestion (ICB IV \u00a75.3) *)
Print Assumptions rice_question_two_resolutions.
Print Assumptions rice_question_two_resolutions_inductive.

(* M07_AlgorithmicClosure (Module 7 / ICB IV \u00a77) *)
Print Assumptions algorithmic_closure.
Print Assumptions implementable_halting_is_pay_at_input.
Print Assumptions random_generator_not_complementary.

(* M08_AGICorollary (Module 8) *)
Print Assumptions algorithmic_sacrifices_openness.
Print Assumptions AGI_impossible.
Print Assumptions no_uniform_adequacy_decider.
Print Assumptions algorithmic_has_failure_regime.

(* M09_AGI_general (Module 9 \u2014 capacity-level reframing + Level-3 empirical bridge) *)
Print Assumptions AGI_general_impossible.
Print Assumptions AGI_general_requires_non_pareto_world.

(* M10_FunctorialAsymmetry (Module 10 \u2014 category-theoretic frame transcendence) *)
Print Assumptions algorithmic_inaccessibility.
Print Assumptions AGI_impossible_functorial.
Print Assumptions AGI_requires_no_frame_jumps.

(* M11_ConsequentialThreshold (Module 11 \u2014 threshold-AGI diagonalisation) *)
Print Assumptions AGI_threshold_requires_distribution.
Print Assumptions AGI_majority_impossible_under_pareto_dominance.
Print Assumptions AGI_majority_requires_non_dominance.

(* M06_Convergence (Module 6) *)
Print Assumptions algorithmic_is_deformation.
Print Assumptions PayAtInput_is_algorithmic.
Print Assumptions algorithmic_form_unit_identities.

(* M15_CapacityCliff (Module 15 — Extension Package) *)
Print Assumptions taleb_breakpoint_entropy.
Print Assumptions balance_at_taleb_breakpoint.
Print Assumptions balance_at_phase_boundary.
Print Assumptions cliff_alpha_halving_doubles_H.
Print Assumptions cliff_alpha_halving_quadruples_sensitivity.
Print Assumptions computational_cliff.
Print Assumptions capacity_strained_iff_positive_balance.
Print Assumptions black_swan_phenomenon.

(* M16_GodelAsymptote (Module 16 — Triangulation M06_Convergence) *)
Print Assumptions godel_asymptote.
Print Assumptions icb_simultaneous_failure.
Print Assumptions icb_synchronous.
Print Assumptions godel_asymptote_synchronous.
Print Assumptions icb_full.

(* ------------------------------------------------------------------ *)
(* Witness_Consistency Witness                                                 *)
(* ------------------------------------------------------------------ *)
(* The witness lemmas demonstrate that the framework's parameters     *)
(* and axioms admit a concrete model. Their assumption sets show only *)
(* Coq-stdlib classical real-axioms, or report Closed under the       *)
(* global context (zero axioms), confirming that the witnesses are    *)
(* non-circular: they do not consume the framework's own axioms to    *)
(* establish the framework's consistency. *)
Print Assumptions loss_zero_iff_equal_C.
Print Assumptions rice_theorem_C.
Print Assumptions chaitin_self_blindness_C.
Print Assumptions church_turing_identification_C.
Print Assumptions algorithmic_rho_eps_closure_C.
Print Assumptions h_pareto_closed_form_C.
Print Assumptions shannon_capacity_pos_C.
Print Assumptions kolmogorov_complexity_unbounded_C.
Print Assumptions foundational_asymmetry_C.
Print Assumptions alg_asymmetry_witness.
Print Assumptions pareto_mu_thesis_C.
Print Assumptions Implementable_dec_C_inhabited.
Print Assumptions Implementable_dec_C_inhabited_false.
Print Assumptions Implementable_aspect_C_inhabited.
Print Assumptions Implementable_aspect_C_inhabited_false.
Print Assumptions ImplementableSystem_C_inhabited.
Print Assumptions ImplementableSystem_C_inhabited_refuse.
Print Assumptions ImplementableSystem_C_inhabited_full_axis.
Print Assumptions frame_jump_thesis_C.
Print Assumptions failure_solved_partition_C2.
Print Assumptions pareto_dominance_thesis_C2.

(* ================================================================== *)
(* PHILOSOPHICAL READING: Four Falsification Conditions                *)
(*                                                                     *)
(* The Print Assumptions audit above is not only a technical record   *)
(* of axiom-dependence \u2014 it is the explicit statement of the          *)
(* theory's falsifiability. Following Popper, a theory's scientific  *)
(* status rests on the explicit identification of conditions under   *)
(* which it would fail. The framework exposes four such conditions,  *)
(* each individually decidable, jointly necessary for the theory to  *)
(* hold: falsifying any one collapses the framework.                  *)
(*                                                                     *)
(* F0 \u2014 ONTOLOGICAL FALSIFICATION. The framework's underlying          *)
(* ontological setting at M0 \u2014 that no finite representational frame  *)
(* closes upon every aspect of the modelled domain \u2014 fails. A         *)
(* sufficiently rich representation is shown to be at least as rich   *)
(* as what it represents (the JPEG of a pipe is the pipe). The theory *)
(* falls if valid_unbounded is unsatisfiable in any cognition-        *)
(* relevant case \u2014 equivalently, if some finite frame is shown to     *)
(* losslessly capture what it represents. F0 is not visible in the    *)
(* Print Assumptions block above as an axiom because it is not an     *)
(* additional assumption sitting alongside the imports; it is the     *)
(* constructor obligation that the type M00_OntologicalManifold enforces  *)
(* on its own constructors (Spencer-Brown discipline). Falsifying it  *)
(* dissolves M0, and through M0 the entire deductive chain.            *)
(*                                                                     *)
(* F1 \u2014 MATHEMATICS FALSIFICATION. The imported textbook results \u2014    *)
(* Rice (1953), Chaitin (1971/1974), Shannon (1948), Kolmogorov       *)
(* (1965), Cover-Thomas (Pareto entropy), Church-Turing \u2014 are false, *)
(* or they are not applicable to the class of physical algorithmic   *)
(* systems. The theory falls if any of these classical results turns *)
(* out to be wrong, or if the identification of contemporary AI       *)
(* systems with the Turing-realisable class fails (e.g. physical     *)
(* systems realise some genuine hyper-computation that escapes       *)
(* Church-Turing). Visible in the audit as: rice_theorem,             *)
(* chaitin_self_blindness, church_turing_identification,              *)
(* algorithmic_rho_eps_closure, h_pareto_closed_form,                 *)
(* kolmogorov_complexity_unbounded.                                    *)
(*                                                                     *)
(* F2 \u2014 EMPIRICAL FALSIFICATION. The AGI-relevant consequential       *)
(* domains \u2014 those in which an autonomous algorithmic system would   *)
(* have to operate \u2014 are uniformly light-tailed: human-relevant      *)
(* alpha-values are uniformly bounded away from the Pareto failure   *)
(* boundary alpha = 1. The theory falls if it can be shown that      *)
(* consequential outcomes in AGI-relevant domains are exponentially  *)
(* concentrated rather than heavy-tailed \u2014 that the failure-regime   *)
(* alpha-values do not approach the singularity arbitrarily closely. *)
(*                                                                     *)
(* F2 does not claim the world overall is gaussian \u2014 only that the   *)
(* AGI-relevant consequential domains are light-tailed in the        *)
(* relevant sense. Gaussian regimes elsewhere in the world do not    *)
(* falsify F2; only a demonstration that the AGI-relevant failure-   *)
(* regime alpha-values are uniformly bounded away from 1 would        *)
(* falsify it. We also avoid the term                                 *)
(* subexponential, which in probability theory denotes a HEAVY-      *)
(* tail class (class S in the Embrechts-Goldie-Veraverbeke sense \u2014   *)
(* Pareto, log-normal, Weibull with shape < 1). The anti-AGI world   *)
(* is the opposite: light-tailed and exponentially bounded, with     *)
(* consequentiality concentrated rather than spread across extremes. *)
(*                                                                     *)
(* Visible in the audit as Level-3 named hypotheses carried           *)
(* explicitly by consuming theorems: pareto_mu_thesis in M9, its     *)
(* functorial generalisation frame_jump_thesis in M10, and its       *)
(* dominance-form pareto_dominance_thesis in M11. The hypotheses are *)
(* not promoted to axioms; they are carried as Props, and the        *)
(* consuming theorems fail if the hypotheses fail.                    *)
(*                                                                     *)
(* F3 \u2014 EXISTENCE-WITNESS FALSIFICATION. A documented case exists in *)
(* which an algorithmic system has autonomously transcended its own *)
(* representational frame \u2014 generated a categorically new frame in   *)
(* functorial asymmetry to its training-frame, without external       *)
(* non-algorithmic intervention. The theory falls the moment such a *)
(* case is reproducibly documented.                                    *)
(*                                                                     *)
(* Not visible in the Coq audit \u2014 this falsification route lives in *)
(* the empirical world. So far no documented case exists; the        *)
(* leading successes of contemporary AI (AlphaGo, AlphaFold, current *)
(* LLMs, diffusion models) all operate within their training-frames. *)
(* The moment one does not, the framework owes the world an          *)
(* admission.                                                          *)
(*                                                                     *)
(* The four conditions are jointly necessary. This is the strength    *)
(* of the Popperian formulation: the theory does not hide behind one *)
(* untestable assumption, but exposes four independent test routes,   *)
(* each individually decidable on different epistemic terrain \u2014      *)
(* model/modelled identity, mathematics, statistics of the real      *)
(* world, documented history of AI.                                    *)
(*                                                                     *)
(* Whoever asserts AGI-possibility implicitly assumes the burden of  *)
(* refuting one of the four: model-modelled identity (F0), classical *)
(* mathematics for algorithmic systems (F1), the heavy-tail           *)
(* distribution of consequentiality in human domains (F2), or the    *)
(* absence of any documented case of autonomous algorithmic frame    *)
(* transcendence (F3). Rewriting mathematics, statistics, or the     *)
(* documented history of AI \u2014 or showing that some finite model is   *)
(* lossless against its modelled domain \u2014 that is the burden the AGI *)
(* thesis must carry. The Coq below encodes the deduction; the       *)
(* falsification routes encode the empirical doors through which the *)
(* theory could be refuted.                                            *)
(* ================================================================== *)
