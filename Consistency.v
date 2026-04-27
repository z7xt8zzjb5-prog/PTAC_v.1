(* ================================================================== *)
(* Consistency Witness for GTAC                                        *)
(*                                                                     *)
(* General Theory of Algorithmic Cognition                             *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* This file demonstrates that the framework's parameters and axioms   *)
(* admit a concrete model in which all axiom-shaped statements hold    *)
(* AND the Implementable predicates are inhabited. It closes two        *)
(* distinct objections that a reviewer could raise:                     *)
(*                                                                     *)
(*   (1) Joint consistency. The reviewer asks how we know the 8       *)
(*       axioms are jointly consistent. Answer: by exhibiting a        *)
(*       concrete model in which all of them hold simultaneously.      *)
(*       The framework is not vacuously safe; there is at least one    *)
(*       structure in which everything coheres.                        *)
(*                                                                     *)
(*   (2) Non-vacuous Implementable-guards. The reviewer asks whether   *)
(*       the negative theorems with Implementable-guards               *)
(*       (frame_adequacy_undecidable, chaitin_self_blindness,          *)
(*       algorithmic_closure) might be vacuously true if Implementable *)
(*       is empty. Answer: by exhibiting                               *)
(*       positive Implementable witnesses in the concrete model: the   *)
(*       constant-true decider is Implementable_dec_C; the              *)
(*       constant-true aspect-decider is Implementable_aspect_C; the   *)
(*       (delta=1, epsilon=0) signature is ImplementableSystem_C. The  *)
(*       Rice and Chaitin lemmas remain valid on these inhabited       *)
(*       predicates: constant deciders cannot match nontrivial         *)
(*       semantic properties.                                            *)
(*                                                                     *)
(* METHODOLOGICAL NOTE. The framework declares its primitives as       *)
(* opaque Parameters, so this file cannot literally substitute them     *)
(* (that would require Module Type / Functor refactoring of the entire *)
(* framework). Instead it mirrors each Parameter by a concrete          *)
(* definition (suffix _C for "concrete") and proves the axiom-shaped   *)
(* lemmas as theorems about the concrete counterparts. The framework's *)
(* shape is preserved exactly; the demonstration is at the model-       *)
(* existence level, which is the standard practice for Coq formal       *)
(* artifacts. A full Module-Type refactor is recorded as an Open Item  *)
(* in HANDOVER.md but is not required for the consistency claim.        *)
(*                                                                     *)
(* The trick that makes alg_asymmetry satisfiable is to set            *)
(* Intermediate_C := unit. With a one-element intermediate type, every *)
(* Frame is forced to be constant (its pattern collapses to the unique *)
(* element of unit), so Frame_C cannot capture the identity ground     *)
(* truth. The unbounded loss function then provides the witness datum  *)
(* at any tolerance. This directly mirrors what the framework's        *)
(* AlgDomain typing carves out: domains in which no Frame achieves a   *)
(* uniform error bound.                                                 *)
(* ================================================================== *)

Require Import Coq.Reals.Reals.
Require Import Coq.micromega.Lra.
Require Import Coq.Arith.PeanoNat.
Require Import Lia.

Open Scope R_scope.

(* ================================================================== *)
(* I. Concrete instantiations of all framework parameter types         *)
(* ================================================================== *)

Definition Modeled_C       : Type := nat.
Definition Aspect_C        : Type := nat.
Definition Data_C          : Type := nat.
Definition Answer_C        : Type := nat.
Definition Intermediate_C  : Type := unit.

Definition aspect_of_C    (a : Aspect_C) (m : Modeled_C) : Prop := True.
Definition manifests_C    (a : Aspect_C) (d : Data_C) : Prop := True.
Definition ground_truth_C (d : Data_C) : Answer_C := d.

(* Loss: 0 iff equal, otherwise INR(S(max a1 a2)) — strictly positive  *)
(* and unbounded, so for any tolerance eps and any constant frame      *)
(* output c there exists a datum d with loss(c,d) > eps. *)
Definition loss_C (a1 a2 : Answer_C) : R :=
  if Nat.eq_dec a1 a2 then 0 else INR (S (Nat.max a1 a2)).

(* ================================================================== *)
(* II. The framework's 8 axioms hold for the concrete instantiations   *)
(* ================================================================== *)

(* (1) loss_zero_iff_equal *)
Lemma loss_zero_iff_equal_C :
  forall a1 a2 : Answer_C, loss_C a1 a2 = 0 <-> a1 = a2.
Proof.
  intros a1 a2. unfold loss_C. destruct (Nat.eq_dec a1 a2) as [Heq|Hneq].
  - split; intros; auto.
  - split.
    + intros H. exfalso.
      assert (INR (S (Nat.max a1 a2)) > 0) by (apply lt_0_INR; lia).
      lra.
    + intros. contradiction.
Qed.

(* (2) Implementable on (Data -> Answer) deciders: realized as the   *)
(* class of constant deciders. This is non-empty (constant-true is    *)
(* Implementable, see Implementable_dec_C_inhabited below) and Rice's *)
(* theorem still holds on it (constant deciders cannot match a        *)
(* nontrivial semantic property). *)
Definition Implementable_dec_C : ((Data_C -> Answer_C) -> bool) -> Prop :=
  fun d => exists b, forall f, d f = b.

Lemma Implementable_dec_C_inhabited :
  Implementable_dec_C (fun _ => true).
Proof. exists true. reflexivity. Qed.

Lemma rice_theorem_C :
  forall (P : (Data_C -> Answer_C) -> Prop),
    (forall f g, (forall d, f d = g d) -> (P f <-> P g)) ->
    ((exists f, P f) /\ (exists f, ~ P f)) ->
    ~ exists d, Implementable_dec_C d /\
                (forall f, d f = true <-> P f).
Proof.
  intros P _ [Htrue Hfalse] [d [[b Hb] Hagree]].
  destruct b.
  - destruct Hfalse as [f Hf]. apply Hf.
    apply (proj1 (Hagree f)). apply Hb.
  - destruct Htrue as [f Hf].
    pose proof (proj2 (Hagree f) Hf) as Hd.
    rewrite (Hb f) in Hd. discriminate.
Qed.

(* (3) Implementable on (Aspect -> bool) deciders: same construction *)
(* for Chaitin's self-blindness. *)
Definition Implementable_aspect_C : (Aspect_C -> bool) -> Prop :=
  fun d => exists b, forall a, d a = b.

Lemma Implementable_aspect_C_inhabited :
  Implementable_aspect_C (fun _ => true).
Proof. exists true. reflexivity. Qed.

(* Concrete K and capacity for Chaitin. K := id (so K is unbounded),  *)
(* capacity := 0 (so the property "K a > capacity" is "K a > 0",      *)
(* which is nontrivial on Aspect_C := nat). *)
Definition K_C : Aspect_C -> nat := fun n => n.

Lemma kolmogorov_complexity_unbounded_C :
  forall n : nat, exists a : Aspect_C, (K_C a > n)%nat.
Proof. intros n. exists (S n). unfold K_C. lia. Qed.

Lemma chaitin_self_blindness_C :
  forall (cap : nat),
    ~ exists d : Aspect_C -> bool,
        Implementable_aspect_C d /\
        (forall a, d a = true <-> (K_C a > cap)%nat).
Proof.
  intros cap [d [[b Hb] Hagree]].
  destruct b.
  - (* d is constantly true: requires K_C 0 > cap, i.e. 0 > cap *)
    pose proof (proj1 (Hagree O) (Hb O)) as H.
    unfold K_C in H. lia.
  - (* d is constantly false: but kolmogorov gives an a with K_C a > cap *)
    destruct (kolmogorov_complexity_unbounded_C cap) as [a Ha].
    pose proof (proj2 (Hagree a) Ha) as Hd.
    rewrite (Hb a) in Hd. discriminate.
Qed.

(* (4) church_turing_identification + (5) algorithmic_epsilon_closure  *)
(* Realized as: ImplementableSystem characterizes systems with        *)
(* epsilon = 0; StructurallyAlgorithmic is the same predicate; both   *)
(* axioms are then trivially provable. The (1, 0) signature inhabits  *)
(* ImplementableSystem_C, demonstrating the predicate is non-empty.   *)
Definition ImplementableSystem_C    (delta epsilon : R) : Prop := epsilon = 0.
Definition StructurallyAlgorithmic_C (delta epsilon : R) : Prop := epsilon = 0.

Lemma ImplementableSystem_C_inhabited : ImplementableSystem_C 1 0.
Proof. unfold ImplementableSystem_C. reflexivity. Qed.

Lemma church_turing_identification_C :
  forall delta epsilon, ImplementableSystem_C delta epsilon ->
                        StructurallyAlgorithmic_C delta epsilon.
Proof. intros delta epsilon H. exact H. Qed.

Lemma algorithmic_epsilon_closure_C :
  forall delta epsilon, StructurallyAlgorithmic_C delta epsilon ->
                        delta + epsilon <> 0 -> epsilon = 0.
Proof. intros delta epsilon H _. exact H. Qed.

(* (6) h_pareto_closed_form: define h_pareto_C literally as the       *)
(* closed form. *)
Definition h_pareto_C (alpha x_min : R) : R :=
  ln (x_min / (alpha - 1)) + 1 + 1 / (alpha - 1).

Lemma h_pareto_closed_form_C :
  forall alpha x_min, alpha > 1 -> x_min > 0 ->
    h_pareto_C alpha x_min = ln (x_min / (alpha - 1)) + 1 + 1 / (alpha - 1).
Proof. intros. reflexivity. Qed.

(* ================================================================== *)
(* III. Concrete records (Model_C, Frame_C, AlgDomain_C)               *)
(* ================================================================== *)

Record Model_C : Type := mkModel_C {
  modeled_C     : Modeled_C;
  contains_C    : Aspect_C -> Prop;
  has_outside_C : exists a, aspect_of_C a modeled_C /\ ~ contains_C a
}.

(* Concrete Model: modeled := 0, contains := empty. has_outside is    *)
(* trivially satisfied since contains is empty. *)
Definition concrete_model_witness : Model_C.
Proof.
  refine (mkModel_C O (fun _ => False) _).
  exists O. split; [exact I|]. tauto.
Defined.

Theorem foundational_asymmetry_C :
  forall (omega : Model_C),
    exists a, aspect_of_C a (modeled_C omega) /\ ~ contains_C omega a.
Proof. exact has_outside_C. Qed.

(* (7) shannon_capacity_pos: defined on Model_C, takes value 1. *)
Definition shannon_capacity_C (m : Model_C) : R := 1.
Lemma shannon_capacity_pos_C : forall m, shannon_capacity_C m > 0.
Proof. intros m. unfold shannon_capacity_C. lra. Qed.

(* capacity_C for the Chaitin commentary side. *)
Definition capacity_C (m : Model_C) : nat := 0.

(* Frame_C *)
Record Frame_C : Type := mkFrame_C {
  pattern_C   : Data_C -> Intermediate_C;
  inference_C : Intermediate_C -> Answer_C
}.

Definition apply_frame_C (omega : Frame_C) (d : Data_C) : Answer_C :=
  inference_C omega (pattern_C omega d).

(* Key fact: every Frame_C is constant, because Intermediate_C = unit *)
(* has only one element. *)
Lemma Frame_C_constant :
  forall omega, exists a, forall d, apply_frame_C omega d = a.
Proof.
  intros omega. exists (inference_C omega tt).
  intros d. unfold apply_frame_C. destruct (pattern_C omega d). reflexivity.
Qed.

(* Archimedean lemma — for any real r, some natural n exceeds it.     *)
(* Used in alg_asymmetry to find a witness datum at any tolerance.    *)
Lemma archimedean_nat : forall r : R, exists n : nat, INR n > r.
Proof.
  intros r.
  destruct (Rle_or_lt r 0) as [Hle|Hgt].
  - exists 1%nat. simpl. lra.
  - destruct (archimed r) as [Hupgt _].
    assert (Hup_pos : (0 < up r)%Z).
    { apply lt_IZR. simpl. lra. }
    exists (Z.to_nat (up r)).
    rewrite INR_IZR_INZ.
    rewrite Z2Nat.id by lia.
    exact Hupgt.
Qed.

(* The constructor obligation alg_asymmetry, witnessed concretely.    *)
(* For any frame omega (constant by Frame_C_constant) and any         *)
(* tolerance eps, choose a datum d larger than both the frame's       *)
(* output and the integer ceiling of eps. The loss exceeds eps by    *)
(* the unbounded loss function. *)
Lemma alg_asymmetry_witness :
  forall (omega : Frame_C) (eps : R),
    exists a : Aspect_C, aspect_of_C a O /\
              exists d, manifests_C a d /\
                loss_C (apply_frame_C omega d) (ground_truth_C d) > eps.
Proof.
  intros omega eps.
  exists O. split; [exact I|].
  destruct (Frame_C_constant omega) as [c Hc].
  destruct (archimedean_nat eps) as [n Hn].
  exists ((c + n + 1)%nat).
  split; [exact I|].
  rewrite Hc. unfold ground_truth_C, loss_C.
  destruct (Nat.eq_dec c (c + n + 1)%nat) as [Heq|Hneq]; [lia|].
  assert (Hmax : Nat.max c (c + n + 1)%nat = (c + n + 1)%nat) by lia.
  rewrite Hmax.
  apply Rlt_le_trans with (INR n); [exact Hn|].
  apply le_INR. lia.
Qed.

(* AlgDomain_C with the constructor obligation discharged by the      *)
(* witness lemma. *)
Record AlgDomain_C : Type := mkAlgDomain_C {
  alg_modeled_C        : Modeled_C;
  ground_truth_C_field : Data_C -> Answer_C;
  manifests_C_field    : Aspect_C -> Data_C -> Prop;
  alg_asymmetry_C : forall (omega : Frame_C) (eps : R),
    exists a, aspect_of_C a alg_modeled_C /\
              exists d, manifests_C_field a d /\
                loss_C (apply_frame_C omega d) (ground_truth_C_field d) > eps
}.

Definition concrete_alg_domain_witness : AlgDomain_C :=
  mkAlgDomain_C O ground_truth_C manifests_C alg_asymmetry_witness.

(* ================================================================== *)
(* IV. Pareto-mu thesis: also satisfiable in the concrete model       *)
(* ================================================================== *)

(* is_human_relevant := alpha > 1, the broadest reading. *)
Definition is_human_relevant_C : R -> Prop := fun alpha => alpha > 1.

Definition pareto_regime_C (alpha C : R) : Prop :=
  C > 0 /\ 1 < alpha /\ alpha < 1 + 1/C.

(* For any positive C, alpha := 1 + 1/(2C) lies strictly inside      *)
(* (1, 1 + 1/C) and is human-relevant. *)
Lemma pareto_mu_thesis_C :
  forall (C : R), C > 0 ->
    exists alpha, is_human_relevant_C alpha /\ pareto_regime_C alpha C.
Proof.
  intros C HC.
  exists (1 + 1 / (2 * C)).
  unfold is_human_relevant_C, pareto_regime_C.
  assert (HCpos : 2 * C > 0) by lra.
  assert (Hquot_pos : 1 / (2 * C) > 0) by (apply Rdiv_lt_0_compat; lra).
  assert (Hquot_lt : 1 / (2 * C) < 1 / C).
  { unfold Rdiv. rewrite !Rmult_1_l.
    apply Rinv_lt_contravar.
    - apply Rmult_lt_0_compat; assumption.
    - lra. }
  split; [lra|]. split; [exact HC|]. split; lra.
Qed.

(* ================================================================== *)
(* V. Master observation                                                *)
(* ================================================================== *)

(* All eight axiom-shaped statements have been discharged on the      *)
(* concrete instantiations:                                            *)
(*                                                                     *)
(*   (1) loss_zero_iff_equal_C                                         *)
(*   (2) rice_theorem_C                                                *)
(*   (3) chaitin_self_blindness_C                                      *)
(*   (4) church_turing_identification_C                                *)
(*   (5) algorithmic_epsilon_closure_C                                 *)
(*   (6) h_pareto_closed_form_C                                        *)
(*   (7) shannon_capacity_pos_C                                        *)
(*   (8) kolmogorov_complexity_unbounded_C                             *)
(*                                                                     *)
(* Both constructor obligations are discharged:                        *)
(*                                                                     *)
(*   - has_outside_C in concrete_model_witness                         *)
(*   - alg_asymmetry_witness in concrete_alg_domain_witness            *)
(*                                                                     *)
(* Three Implementable predicates are inhabited:                       *)
(*                                                                     *)
(*   - Implementable_dec_C_inhabited                                   *)
(*   - Implementable_aspect_C_inhabited                                *)
(*   - ImplementableSystem_C_inhabited                                 *)
(*                                                                     *)
(* And the empirical Pareto-mu thesis is also satisfiable:             *)
(*                                                                     *)
(*   - pareto_mu_thesis_C                                              *)
(*                                                                     *)
(* The framework therefore admits a concrete model in which            *)
(* everything coheres simultaneously, and the negative theorems with  *)
(* Implementable-guards are non-vacuous: they hold under inhabited    *)
(* Implementable predicates, ruling out the "vacuously trivial"        *)
(* objection.                                                            *)
(*                                                                     *)
(* OPEN ITEM (not load-bearing for V1). A full Module-Type / Functor  *)
(* refactor of the framework would let the witness be applied as a    *)
(* literal instantiation of the framework itself, rather than a       *)
(* parallel demonstration. Deferred to V2 / publish-time.              *)
