(* ================================================================== *)
(* MASTER FILE: GTAC                                                    *)
(*                                                                     *)
(* General Theory of Algorithmic Cognition - all modules               *)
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
(* The framework operates on two levels. The separation is methodically *)
(* important: each stage has its own modal status, its own attack      *)
(* surface, and its own range of validity. A reviewer rejecting one    *)
(* stage still has to engage the other.                                *)
(*                                                                     *)
(* STAGE 1 — AGI per se (analytic).                                   *)
(*                                                                     *)
(* The pure definition: an algorithmic system that is autonomous,     *)
(* halt-bounded, and structurally general (functor-reach into all     *)
(* required frame-classes). Stage 1 establishes that AGI per se is    *)
(* impossible by analytic argument alone, independent of empirical    *)
(* world-assumptions. Four converging vocabularies of one structural *)
(* fact:                                                                *)
(*                                                                     *)
(*   - Computability (Rice, Chaitin, Turing): probabilistic           *)
(*     inference does not escape the Implementable class. The frame  *)
(*     cannot decide its own adequacy.                                *)
(*                                                                     *)
(*   - Information (Shannon-Hartley with frame-relational alpha):    *)
(*     alpha(F,D) <= 1 is the formal identity of frame-inadequacy;   *)
(*     H = 1/(alpha-1) diverges; reliable inference is mathematically *)
(*     forbidden in that regime.                                      *)
(*                                                                     *)
(*   - Complexity (Kolmogorov, Chaitin): unbounded aspect-complexity *)
(*     against finite frame-capacity; pigeonhole.                     *)
(*                                                                     *)
(*   - Category-theory (Functorial Asymmetry): Newton -> Einstein   *)
(*     as the canonical signature; structure-preserving lift from a  *)
(*     prior frame to the new frame does not exist.                   *)
(*                                                                     *)
(* These four are not independent constraints that compose into       *)
(* impossibility. They are one structural fact in four languages,    *)
(* each unfolding the same boundary condition.                        *)
(*                                                                     *)
(* STAGE 2 — AGI in the world (empirical).                            *)
(*                                                                     *)
(* The empirical specialisation: in the real world, AGI is required   *)
(* to cover the majority of human-relevant problems (frequency and/or *)
(* consequentiality, ICB I §2.3, ICB II Def 2.2). Stage 2 establishes *)
(* that AGI in the world is also impossible, under named hypotheses  *)
(* about how the world relates to algorithmic frames:                 *)
(*                                                                     *)
(*   - Pareto-mu thesis (M9): consequential outcomes in human         *)
(*     domains are heavy-tail-distributed, the consequential          *)
(*     majority sits in the failure regime alpha <= 1 + 1/C.          *)
(*                                                                     *)
(*   - Frame-Jump thesis (M10): for every algorithmic frame, there   *)
(*     exists at least one required frame-class in functorial        *)
(*     asymmetry to it. Witness: Newton -> Einstein -> Quantum.       *)
(*                                                                     *)
(* These two are different empirical readings of the same boundary —  *)
(* statistical-distributional (Pareto) and structural-existential    *)
(* (Frame-Jump). Both are carried as named Prop hypotheses by the    *)
(* consuming theorems, never promoted to formal axioms.               *)
(*                                                                     *)
(* CONVERGENCE.                                                        *)
(*                                                                     *)
(* The two stages converge on the same conclusion through different  *)
(* premise sets. A reviewer who rejects Stage 1 (the analytic         *)
(* impossibility) must engage Stage 2 (the empirical impossibility), *)
(* and vice versa. The Coq below records the analytic stage          *)
(* completely; Stage 2 lives in M9 and M10 as named hypotheses with  *)
(* explicit historical witnesses.                                     *)
(*                                                                     *)
(* For the audit trail and the falsification conditions, see the      *)
(* trailing PHILOSOPHICAL READING block at the end of this file.     *)
(* ================================================================== *)

(* ================================================================== *)
(* TWO INDEPENDENT CLOSURE ROUTES INSIDE STAGE 1                       *)
(*                                                                     *)
(* The analytic stage is supported by two structurally distinct        *)
(* closure mechanisms. Both are necessary; they apply to different    *)
(* classes of systems and counter different reviewer attacks. A       *)
(* reviewer cannot evade Stage 1 by escaping one route; the other     *)
(* still applies.                                                      *)
(*                                                                     *)
(* ROUTE A — open-world asymmetry (Module 2).                          *)
(*                                                                     *)
(* The real-world domain to which an algorithmic frame is applied is  *)
(* not exhausted by any fixed frame. Closure fails from outside: the  *)
(* world manifests aspects no fixed Frame captures within tolerance.  *)
(* This is the AlgDomain.alg_asymmetry constructor obligation in M2.  *)
(*                                                                     *)
(* Route A applies to algorithmic systems facing real, embedded,      *)
(* consequential domains. It does NOT apply to artificially closed   *)
(* task specifications (pure chess, benchmark classification,         *)
(* database lookup) — those are closed by stipulation, having been    *)
(* obtained by bracketing away the real-world embedding. The          *)
(* framework's intended object is therefore unbracketed real-world    *)
(* situations; closed task projections fall outside its scope and    *)
(* are not counterexamples (see SCOPE NOTE in M2).                    *)
(*                                                                     *)
(* ROUTE B — reflexive formal closure (Modules 3 and 5).               *)
(*                                                                     *)
(* Even when a domain is formally closed, if the system is strong     *)
(* enough to encode its own computations or to pose its own           *)
(* adequacy as a decision question, semantic closure fails by         *)
(* Gödel/Rice/Chaitin from inside. The Implementable-guarded forms    *)
(* of rice_theorem (M3) and chaitin_self_blindness (M5) capture this. *)
(*                                                                     *)
(* Route B applies to systems that are sufficiently expressive in the *)
(* Gödel/Rice sense — recursively axiomatisable, capable of           *)
(* representing their own syntax and semantic decisions. This is      *)
(* what "strong enough" means in the framework's commentary on        *)
(* algorithmic cognition; trivially weak systems (e.g. pure tic-tac-  *)
(* toe as a decidable rule game) escape Route B because they are too  *)
(* weak for self-reference, but they are also irrelevant for AGI by   *)
(* construction (no autonomy, no generality).                         *)
(*                                                                     *)
(* INDEPENDENCE.                                                       *)
(*                                                                     *)
(* The two routes are independent. Route A breaks closure from        *)
(* outside (the world exceeds the frame), Route B breaks closure      *)
(* from inside (self-reference exceeds the system). A finite toy game *)
(* might escape Route A as a counterexample (closed by stipulation),  *)
(* but if it is Gödel-class strong it falls under Route B. A          *)
(* sub-Gödel toy might escape Route B (too weak for self-reference)   *)
(* but is also too weak to be a candidate for AGI in the first place. *)
(* The conjunction therefore covers exactly the class of systems     *)
(* that AGI claims would have to be: strong enough for non-trivial   *)
(* cognition (Route B applicable) and embedded in the real world      *)
(* (Route A applicable).                                                *)
(*                                                                     *)
(* The category-theoretic formulation in M10 (FunctorialAsymmetry)    *)
(* unifies both routes at the level of structure: functorial          *)
(* asymmetry is the categorical signature of frame transcendence,     *)
(* and frame transcendence manifests as Route A when the F1->F2       *)
(* gap lies in the world-frame relation, and as Route B when the gap *)
(* lies in the system's self-reference relation. Same structural      *)
(* fact, two different sites of manifestation.                         *)
(* ================================================================== *)

Require Import FoundationalAsymmetry.
Require Import AlgorithmicSpecialization.
Require Import OntologicalOrthogonality.
Require Import ComputabilityPath.
Require Import InformationPath.
Require Import ComplexityPath.
Require Import ShannonPareto.
Require Import InferenceTrilemma.
Require Import RiceQuestion.
Require Import Convergence.
Require Import AlgorithmicClosure.
Require Import AGICorollary.
Require Import AGI_general.
Require Import FunctorialAsymmetry.
Require Import ConsequentialThreshold.
Require Import Consistency.

(* ------------------------------------------------------------------ *)
(* Print the dependency tree of every main theorem                     *)
(* ------------------------------------------------------------------ *)

(* Module 1 *)
Print Assumptions modeled_richer_than_model.
Print Assumptions model_not_identical_to_modeled.

(* Module 2 *)
Print Assumptions icb_baseline.
Print Assumptions icb_baseline_strong.

(* Ontological Orthogonality (ICB III §5 / ICB II §7.1.4) *)
Print Assumptions ontological_orthogonality.
Print Assumptions scaling_does_not_help.

(* Module 3 *)
Print Assumptions frame_adequacy_undecidable.

(* Module 4 *)
Print Assumptions entropy_diverges_at_boundary.
Print Assumptions capacity_breaks_before_boundary.
Print Assumptions alpha_crit_above_one.
Print Assumptions every_model_has_failure_regime.

(* Module 5 *)
Print Assumptions every_model_has_missing_aspect.
Print Assumptions every_model_has_high_complexity_aspect.
Print Assumptions complexity_path_main.

(* ShannonPareto *)
Print Assumptions shannon_pareto_decomposition.
Print Assumptions shannon_pareto_scaled.

(* InferenceTrilemma *)
Print Assumptions conservation_law.
Print Assumptions exits_exhaustive.
Print Assumptions exits_exhaustive_param.
Print Assumptions exitmode_satisfies_premises.
Print Assumptions halting_implies_pays_param.
Print Assumptions halting_exits_pay.

(* RiceQuestion (ICB IV §5.3) *)
Print Assumptions rice_question_two_resolutions.
Print Assumptions rice_question_two_resolutions_inductive.

(* AlgorithmicClosure (Module 7 / ICB IV §7) *)
Print Assumptions algorithmic_closure.
Print Assumptions implementable_halting_is_pay_at_input.
Print Assumptions random_generator_not_complementary.

(* AGICorollary (Module 8) *)
Print Assumptions algorithmic_sacrifices_openness.
Print Assumptions AGI_impossible.
Print Assumptions no_uniform_adequacy_decider.
Print Assumptions algorithmic_has_failure_regime.

(* AGI_general (Module 9 — Schlereth synthesis + Level-3 empirical bridge) *)
Print Assumptions AGI_general_impossible.
Print Assumptions AGI_general_requires_non_pareto_world.

(* FunctorialAsymmetry (Module 10 — category-theoretic frame transcendence) *)
Print Assumptions algorithmic_inaccessibility.
Print Assumptions AGI_impossible_functorial.
Print Assumptions AGI_requires_no_frame_jumps.

(* ConsequentialThreshold (Module 11 — threshold-AGI diagonalisation) *)
Print Assumptions AGI_threshold_requires_distribution.
Print Assumptions AGI_majority_impossible_under_pareto_dominance.
Print Assumptions AGI_majority_requires_non_dominance.

(* Convergence (Module 6) *)
Print Assumptions algorithmic_is_deformation.
Print Assumptions PayAtInput_is_algorithmic.
Print Assumptions algorithmic_form_unit_identities.

(* ------------------------------------------------------------------ *)
(* Consistency Witness                                                 *)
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
Print Assumptions algorithmic_epsilon_closure_C.
Print Assumptions h_pareto_closed_form_C.
Print Assumptions shannon_capacity_pos_C.
Print Assumptions kolmogorov_complexity_unbounded_C.
Print Assumptions foundational_asymmetry_C.
Print Assumptions alg_asymmetry_witness.
Print Assumptions pareto_mu_thesis_C.
Print Assumptions Implementable_dec_C_inhabited.
Print Assumptions Implementable_aspect_C_inhabited.
Print Assumptions ImplementableSystem_C_inhabited.

(* ================================================================== *)
(* PHILOSOPHICAL READING: Three Falsification Conditions               *)
(*                                                                     *)
(* The Print Assumptions audit above is not only a technical record    *)
(* of axiom-dependence; it is the explicit statement of the theory's   *)
(* falsifiability. Following Popper, a theory's scientific status      *)
(* rests on the explicit identification of conditions under which it   *)
(* would fail. The framework exposes three such conditions, each       *)
(* individually decidable, jointly conjunctively falsifying — i.e.     *)
(* falsifying any one of them suffices to bring down the theory.       *)
(*                                                                     *)
(* F1 — MATHEMATICS FALSIFICATION                                      *)
(*                                                                     *)
(* The imported textbook results — Rice (1953), Chaitin (1971/1974),   *)
(* Shannon (1948), Kolmogorov (1965), Cover-Thomas (Pareto entropy),   *)
(* Church-Turing — are false, OR they are not applicable to the class  *)
(* of physical algorithmic systems. The theory falls if (a) any of     *)
(* these classical results turns out to be wrong, or (b) the           *)
(* identification of contemporary AI systems with the Turing-          *)
(* realisable class fails (e.g., physical systems realise some genuine *)
(* hyper-computation that escapes Church-Turing).                      *)
(*                                                                     *)
(* Visible in the audit as: rice_theorem, chaitin_self_blindness,      *)
(* church_turing_identification, algorithmic_epsilon_closure,          *)
(* h_pareto_closed_form, kolmogorov_complexity_unbounded.              *)
(*                                                                     *)
(* F2 — EMPIRICAL FALSIFICATION                                        *)
(*                                                                     *)
(* The AGI-relevant consequential domains — those in which an          *)
(* autonomous algorithmic system would have to operate — are           *)
(* uniformly light-tailed: human-relevant alpha-values are uniformly  *)
(* bounded away from the Pareto failure boundary alpha = 1. The       *)
(* theory falls if it can be shown that consequential outcomes in    *)
(* AGI-relevant domains are exponentially concentrated rather than    *)
(* heavy-tailed — that the failure-regime alpha-values do NOT         *)
(* approach the singularity arbitrarily closely.                       *)
(*                                                                     *)
(* TERMINOLOGICAL NOTE. F2 does NOT claim that the world overall is   *)
(* gaussian — only that the AGI-relevant consequential domains are    *)
(* light-tailed in the relevant sense. The distinction matters: a    *)
(* reviewer pointing to gaussian regimes elsewhere in the world does *)
(* not falsify F2; only a demonstration that the AGI-relevant         *)
(* failure-regime alpha-values are uniformly bounded away from 1     *)
(* would falsify it. We also deliberately avoid the term              *)
(* "subexponential", which in probability theory denotes a HEAVY-tail *)
(* class (class S in the Embrechts-Goldie-Veraverbeke sense — Pareto, *)
(* log-normal, Weibull with shape < 1). The anti-AGI world is the     *)
(* OPPOSITE: light-tailed, exponentially bounded, with consequentiality *)
(* concentrated rather than spread across extremes.                    *)
(*                                                                     *)
(* Visible in the audit as: Level-3 named hypotheses carried           *)
(* explicitly by consuming theorems (pareto_mu_thesis in M9, its       *)
(* functorial generalisation frame_jump_thesis in M10, and its        *)
(* dominance-form pareto_dominance_thesis in M11). The hypotheses are *)
(* not promoted to axioms; they are carried as Props and the          *)
(* consuming theorems fail if the hypotheses fail.                    *)
(*                                                                     *)
(* F3 — EXISTENCE-WITNESS FALSIFICATION                                *)
(*                                                                     *)
(* A documented case exists in which an algorithmic system has         *)
(* autonomously transcended its own representational frame — i.e.      *)
(* generated a categorically new frame in functorial asymmetry to its  *)
(* training-frame, without external non-algorithmic intervention. The  *)
(* theory falls the moment such a case is reproducibly documented.    *)
(*                                                                     *)
(* Not visible in the Coq audit — this falsification route lives in    *)
(* the empirical world. So far no documented case exists; the leading  *)
(* successes of contemporary AI (AlphaGo, AlphaFold, current LLMs,     *)
(* diffusion models) all operate within their training-frames. The     *)
(* moment one does not, the framework owes the world an admission.    *)
(*                                                                     *)
(* CONJUNCTIVE STRUCTURE                                               *)
(*                                                                     *)
(* The three conditions are conjunctively falsifying — falsifying any  *)
(* one of them suffices. This is the strength of the popperian         *)
(* formulation: the theory does not hide behind one untestable         *)
(* assumption, but exposes three independent test routes, each         *)
(* individually decidable on different epistemic terrain (mathematics, *)
(* statistics of the real world, documented history of AI).            *)
(*                                                                     *)
(* Whoever asserts AGI-possibility implicitly assumes the burden of    *)
(* refuting one of the three: classical mathematics for algorithmic    *)
(* systems, the heavy-tail distribution of consequentiality in human   *)
(* domains, or the absence of any documented case of autonomous        *)
(* algorithmic frame transcendence. That burden — rewriting            *)
(* mathematics, statistics, or the documented history of AI — is the   *)
(* burden the AGI thesis must carry. The Coq below encodes the         *)
(* deduction; the falsification routes encode the empirical doors      *)
(* through which the theory could be refuted.                          *)
(* ================================================================== *)
