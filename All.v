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
Print Assumptions no_autonomous_self_diagnosis.
Print Assumptions algorithmic_has_failure_regime.

(* AGI_general (Module 9 — Schlereth synthesis + Level-3 empirical bridge) *)
Print Assumptions AGI_general_impossible.
Print Assumptions AGI_general_requires_non_pareto_world.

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
