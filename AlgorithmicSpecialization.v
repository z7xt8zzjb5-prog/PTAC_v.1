(* ================================================================== *)
(* MODULE 2: The Algorithmic Specialization                            *)
(*                                                                     *)
(* General Theory of Algorithmic Cognition                             *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* Specialization of the foundational asymmetry to the algorithmic    *)
(* case. A Frame is Pattern + Inference. The substantive ICB           *)
(* commitment lives here in the AlgDomain record itself, as a          *)
(* constructor obligation alg_asymmetry: every algorithmic domain     *)
(* carries, in its very type, the witness that no Frame captures it   *)
(* perfectly within any tolerance. Pseudo-domains in which nothing    *)
(* manifests (manifests := fun _ _ => False) are syntactically not    *)
(* constructible — the proof obligation cannot be discharged.         *)
(*                                                                     *)
(* The ICB-Baseline is a theorem derived from the constructor         *)
(* obligation. frame_asymmetry, previously an axiom, is now a theorem *)
(* obtained by specialising alg_asymmetry to the contains_aspect      *)
(* form. The substantive commitment is fully in the type.              *)
(*                                                                     *)
(* The baseline applies universally to AlgDomains. The framework's    *)
(* substantive scope condition — that the system is rich, open, and  *)
(* self-referential (Goedel-class) rather than a trivially closed    *)
(* combinatorial game — is encoded one layer up at the Inference     *)
(* Trilemma via the Openness guarantee, not at the level of this     *)
(* module. Hence icb_baseline carries no nontriviality hypothesis.   *)
(* ================================================================== *)

Require Import FoundationalAsymmetry.
Require Import Coq.Reals.Reals.
Require Import Coq.Logic.Classical_Pred_Type.
Require Import Coq.Logic.Classical_Prop.
Require Import Coq.micromega.Lra.
Open Scope R_scope.

(* PARAMETER CLASS: Primitive type — instantiated by the user of the framework. *)
Parameter Data         : Type.

(* PARAMETER CLASS: Primitive type — instantiated by the user of the framework. *)
Parameter Answer       : Type.

(* PARAMETER CLASS: Primitive type — instantiated by the user of the framework. *)
Parameter Intermediate : Type.

Record Frame : Type := mkFrame {
  pattern   : Data -> Intermediate;
  inference : Intermediate -> Answer
}.

Definition apply_frame (omega : Frame) (d : Data) : Answer :=
  inference omega (pattern omega d).

(* PARAMETER CLASS: Opaque function — concrete loss metric deferred.            *)
(* Declared before AlgDomain because the AlgDomain constructor obligation       *)
(* alg_asymmetry refers to it.                                                   *)
Parameter loss : Answer -> Answer -> R.

(* AXIOM CLASS: Definitional — encodes the meaning of "zero loss" as           *)
(* identity of answers. Required for ground-truth adequacy in M3.              *)
Axiom loss_zero_iff_equal :
  forall a1 a2, loss a1 a2 = 0 <-> a1 = a2.

(* The AlgDomain record carries the asymmetry as a constructor obligation:    *)
(* alg_asymmetry. Anyone constructing an AlgDomain must supply, for every     *)
(* Frame and every tolerance, a witness aspect of the modeled domain          *)
(* together with a witness datum where the aspect manifests AND the frame's   *)
(* loss exceeds the tolerance. This is the ICB-specific form of the           *)
(* foundational asymmetry, built into the type so that pseudo-domains with    *)
(* degenerate manifests (e.g. manifests := fun _ _ => False) are              *)
(* syntactically not expressible — there is no proof term for the obligation *)
(* in such a case. The asymmetry of the inside/outside distinction (Spencer-  *)
(* Brown discipline) propagates from M1 to M2 by this constructor pattern.   *)
(* SCOPE NOTE — what AlgDomain means and what it does not.                   *)
(*                                                                            *)
(* AlgDomain does not denote an arbitrary closed task specification, a       *)
(* benchmark, a finite combinatorial game, or a normalized input-output     *)
(* exercise. It denotes an algorithmically approached real-world domain:    *)
(* an embedded consequential situation whose relevant aspects are not       *)
(* exhausted by any fixed Frame.                                              *)
(*                                                                            *)
(* Closed task specifications — pure chess as a rule system, benchmark      *)
(* classification with a fixed test set, database lookup with stipulated    *)
(* schema — are obtained by bracketing away the open real-world embedding.  *)
(* They are useful abstractions but they are not counterexamples to         *)
(* alg_asymmetry. They are cases in which the real-life situation has been  *)
(* replaced by a closed formal projection. The chess rule system is closed  *)
(* only as a rule system; chess as a real event (player fatigue, cheating,  *)
(* tournament rules, social meaning, hardware failure, downstream           *)
(* consequences) is open and not exhausted by the rule system.              *)
(*                                                                            *)
(* The universal quantification over eps in alg_asymmetry expresses the     *)
(* unboundedness of consequential loss under frame failure: for any fixed   *)
(* Frame and any tolerance, the real-world domain manifests some aspect    *)
(* whose loss exceeds the tolerance. A closed task does not satisfy this   *)
(* condition because its aspects have been finitely bounded by             *)
(* stipulation. The framework's intended scope is therefore precisely the  *)
(* domain of unbracketed real-world situations — what a deployed           *)
(* autonomous system would actually face if it were an AGI in the          *)
(* relevant sense.                                                            *)
Record AlgDomain : Type := mkAlgDomain {
  alg_modeled   : Modeled;
  ground_truth  : Data -> Answer;
  manifests     : Aspect -> Data -> Prop;
  alg_asymmetry : forall (omega : Frame) (eps : R),
    exists a, aspect_of a alg_modeled /\
              exists d, manifests a d /\
                loss (apply_frame omega d) (ground_truth d) > eps
}.

Definition contains_aspect (omega : Frame) (D : AlgDomain)
                           (a : Aspect) (eps : R) : Prop :=
  forall d : Data, manifests D a d ->
    loss (apply_frame omega d) (ground_truth D d) <= eps.

Definition error_set (omega : Frame) (D : AlgDomain) (eps : R)
  : Data -> Prop :=
  fun d => loss (apply_frame omega d) (ground_truth D d) > eps.

(* THEOREM CLASS: derived from the AlgDomain constructor obligation.         *)
(* Every Frame, faced with any algorithmic domain D and any tolerance eps,   *)
(* fails to capture at least one aspect of the domain within that tolerance. *)
(* Previously stated as an axiom; now derived from alg_asymmetry by          *)
(* specialising to the contains_aspect form. The substantive commitment     *)
(* lives in the AlgDomain record itself, not as a separate axiom.            *)
Theorem frame_asymmetry :
  forall (omega : Frame) (D : AlgDomain) (eps : R),
    exists a, aspect_of a (alg_modeled D) /\
              ~ contains_aspect omega D a eps.
Proof.
  intros omega D eps.
  destruct (alg_asymmetry D omega eps) as [a [Hin [d [Hman Hloss]]]].
  exists a. split.
  - exact Hin.
  - intro Hcontains.
    unfold contains_aspect in Hcontains.
    pose proof (Hcontains d Hman) as Hle.
    lra.
Qed.

Definition frame_as_model (omega : Frame) (D : AlgDomain) (eps : R)
  : Model :=
  mkModel
    (alg_modeled D)
    (fun a => contains_aspect omega D a eps)
    (frame_asymmetry omega D eps).

(* The ICB-Baseline: every Frame leaves at least one datum in its    *)
(* error set, for any tolerance eps. This holds unconditionally.     *)
(* frame_asymmetry guarantees a missing aspect of the modeled domain;*)
(* the classical not_all_ex_not move extracts a witness datum at      *)
(* which the loss exceeds eps. No assumption on eps's sign or on     *)
(* richness of the domain is required at this level. *)
Theorem icb_baseline :
  forall (omega : Frame) (D : AlgDomain) (eps : R),
    exists d : Data, error_set omega D eps d.
Proof.
  intros omega D eps.
  destruct (foundational_asymmetry (frame_as_model omega D eps))
    as [a [Hin Hnot]].
  unfold frame_as_model in Hnot. simpl in Hnot.
  unfold contains_aspect in Hnot.
  apply not_all_ex_not in Hnot.
  destruct Hnot as [d Hd].
  apply imply_to_and in Hd.
  destruct Hd as [_ Hloss].
  exists d.
  unfold error_set.
  apply Rnot_le_lt in Hloss.
  exact Hloss.
Qed.

(* Strengthened form of icb_baseline: not only does an error-set      *)
(* datum exist, but it manifests an aspect of the modeled domain     *)
(* that is missing from the frame. This is the explicit link between *)
(* the missing aspect (frame_asymmetry) and the data witness          *)
(* (apply_frame failure). The previous form discarded the manifests- *)
(* hypothesis; this one preserves it, making the structural          *)
(* connection between aspect-side and data-side visible.              *)
Theorem icb_baseline_strong :
  forall (omega : Frame) (D : AlgDomain) (eps : R),
    exists (a : Aspect) (d : Data),
      aspect_of a (alg_modeled D) /\
      manifests D a d /\
      error_set omega D eps d.
Proof.
  intros omega D eps.
  destruct (foundational_asymmetry (frame_as_model omega D eps))
    as [a [Hin Hnot]].
  unfold frame_as_model in Hin, Hnot. simpl in Hin, Hnot.
  unfold contains_aspect in Hnot.
  apply not_all_ex_not in Hnot.
  destruct Hnot as [d Hd].
  apply imply_to_and in Hd.
  destruct Hd as [Hman Hloss].
  exists a, d. split; [|split].
  - exact Hin.
  - exact Hman.
  - unfold error_set. apply Rnot_le_lt in Hloss. exact Hloss.
Qed.
