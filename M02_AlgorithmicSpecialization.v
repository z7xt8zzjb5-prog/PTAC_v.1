(* ================================================================== *)
(* MODULE 2: The Algorithmic Specialization                            *)
(*                                                                     *)
(* Prolegomena to a Theory of Algorithmic Cognition I                             *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* The foundational asymmetry of M1, specialized to the algorithmic   *)
(* case. A Frame is Pattern + Inference. The substantive ICB           *)
(* commitment lives in the AlgDomain record itself as a constructor   *)
(* obligation alg_asymmetry: every algorithmic domain carries, in    *)
(* its very type, the witness that no Frame captures it perfectly    *)
(* within any tolerance. Pseudo-domains in which nothing manifests   *)
(* (manifests := fun _ _ => False) are not constructible — the proof *)
(* obligation cannot be discharged.                                    *)
(*                                                                     *)
(* The ICB-Baseline becomes a theorem rather than an axiom.           *)
(* frame_asymmetry, previously stipulated, is now obtained by         *)
(* specialising alg_asymmetry to the contains_aspect form. The         *)
(* substantive commitment is fully in the type.                        *)
(*                                                                     *)
(* The baseline applies universally to AlgDomains. Whether a          *)
(* particular system is rich, open, and self-referential (Goedel-     *)
(* class) rather than a trivially closed combinatorial game is a      *)
(* condition encoded one layer up at the Inference Trilemma, via the *)
(* Openness guarantee — not at this module's level. icb_baseline       *)
(* therefore carries no nontriviality hypothesis.                      *)
(* ================================================================== *)

Require Import M01_FoundationalAsymmetry.
Require Import Coq.Reals.Reals.
Require Import Coq.Logic.Classical_Pred_Type.
Require Import Coq.Logic.Classical_Prop.
Require Import Coq.micromega.Lra.
Open Scope R_scope.

(* ------------------------------------------------------------------ *)
(* SCOPE NOTE — the (Σ, R) definition and its Coq operationalisation. *)
(*                                                                     *)
(* ICB I §1.3 and ICB II Definition 2.1 give the canonical definition *)
(* of an algorithmic system as a tuple                                  *)
(*                                                                     *)
(*     Ω = (Σ, R)                                                       *)
(*                                                                     *)
(* where Σ is a finite set of representational primitives and R is a  *)
(* finite set of computable composition rules. ICB III Definition 1   *)
(* extends this to the Probabilistic Bounded Semantic System          *)
(*                                                                     *)
(*     Ω = (Σ, R, P, π, B).                                             *)
(*                                                                     *)
(* The Coq formalisation does not bundle these as a single tuple;     *)
(* instead it operationalises the components one abstraction layer    *)
(* higher, distributed across modules:                                  *)
(*                                                                     *)
(*   Σ (primitives)        ↔ Modeled, Aspect (M1) and                  *)
(*                            Data, Answer, Intermediate (M2 above).   *)
(*   R (composition rules) ↔ the Frame record below                    *)
(*                            { pattern : Data → Intermediate;         *)
(*                              inference : Intermediate → Answer }    *)
(*                            and apply_frame : Frame → Data → Answer. *)
(*   P (parameter space)   ↔ implicit in the opaque ImplementableSystem*)
(*                            predicate (M7).                           *)
(*   π (policy)             ↔ apply_frame (M2).                         *)
(*   B (resource bound)    ↔ ImplementableSystem on the parametric    *)
(*                            (δ, ε)-axes (M7) with halting             *)
(*                            corresponding to δ + ε = 1.               *)
(*                                                                     *)
(* The two views — the (Σ, R) tuple of the papers and the Frame-and-  *)
(* parametric encoding here — refer to the same algorithmic systems   *)
(* through the framework's cross-module structure: each component of  *)
(* the tuple appears as a Coq-level construct, and the impossibility  *)
(* arguments operate on the Frame/parametric level without unpacking  *)
(* the constructive (Σ, R) decomposition. The paper's prose is the    *)
(* canonical (Σ, R) reading; the Coq carries the structural argument  *)
(* at the Frame level on which (Σ, R)-detail is not load-bearing.     *)
(*                                                                     *)
(* This documents an architectural choice, not an open item. A future *)
(* V2 or P-BOSS-aligned refactor could introduce an explicit          *)
(* AlgorithmicSystem record bundling Σ and R; in V1 the prose-Coq     *)
(* correspondence is recorded here as a scope note rather than as a   *)
(* bundled type.                                                        *)
(* ------------------------------------------------------------------ *)

(* PARAMETER CLASS: Primitive types — left opaque at this layer;       *)
(* concrete instantiation is supplied by an importing module (see      *)
(* Witness_Consistency.v for a witness instantiation).                          *)
Parameter Data         : Type.
Parameter Answer       : Type.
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
(* AlgDomain does not denote a closed task specification. Not a               *)
(* benchmark, not a finite combinatorial game, not a normalized              *)
(* input-output exercise. It denotes an algorithmically approached           *)
(* real-world domain: an embedded consequential situation whose             *)
(* relevant aspects are not exhausted by any fixed Frame.                    *)
(*                                                                            *)
(* The standard counterexamples — pure chess as a rule system,              *)
(* benchmark classification with a fixed test set, database lookup         *)
(* with stipulated schema — do not bear on alg_asymmetry. They are         *)
(* the open real-world embedding bracketed away. The chess rule           *)
(* system is closed only as a rule system; chess as a real event —        *)
(* player fatigue, cheating, tournament rules, social meaning,           *)
(* hardware failure, downstream consequences — is open, and the rule     *)
(* system does not exhaust it.                                              *)
(*                                                                            *)
(* The universal quantification over eps in alg_asymmetry is what          *)
(* expresses this. For any fixed Frame and any tolerance, the              *)
(* real-world domain manifests some aspect whose loss exceeds the          *)
(* tolerance — consequential loss under frame failure is unbounded. A     *)
(* closed task does not satisfy that condition; its aspects have been      *)
(* finitely bounded by stipulation. The framework's intended scope is     *)
(* precisely the unbracketed real-world situation — what a deployed       *)
(* autonomous system would actually face if it were AGI in the              *)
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

(* HISTORICAL NOTE — frame_as_model removed.                            *)
(* In rc-versions through rc12 there was a definition frame_as_model    *)
(* that bridged an algorithmic Frame + AlgDomain + tolerance into an    *)
(* M1 Model record, used to derive icb_baseline via                     *)
(* foundational_asymmetry. After the M0 refactor (single ontological    *)
(* root in M00_OntologicalManifold) the bridge becomes redundant: M2's       *)
(* frame_asymmetry already gives the same content directly without      *)
(* repackaging through Model. The proofs of icb_baseline and             *)
(* icb_baseline_strong are now expressed against frame_asymmetry         *)
(* directly. The frame_as_model packaging would require importing M0     *)
(* primitives (FrameOfAccess, AspectSpace) into M2 and constructing      *)
(* them on demand, which adds friction without theorem content. M0       *)
(* and M1 carry the bridge philosophically (every algorithmic Frame is   *)
(* a concrete instance of a finite FrameOfAccess), the Coq does not      *)
(* need to mechanise the conversion at this layer. *)

(* The ICB-Baseline: every Frame leaves at least one datum in its    *)
(* error set, for any tolerance eps. This holds unconditionally.     *)
(* frame_asymmetry guarantees a missing aspect of the modeled domain;*)
(* the classical not_all_ex_not move extracts a witness datum at      *)
(* which the loss exceeds eps. No assumption on eps sign or on        *)
(* richness of the domain is required at this level. *)
Theorem icb_baseline :
  forall (omega : Frame) (D : AlgDomain) (eps : R),
    exists d : Data, error_set omega D eps d.
Proof.
  intros omega D eps.
  destruct (frame_asymmetry omega D eps) as [a [_ Hnot]].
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
  destruct (frame_asymmetry omega D eps) as [a [Hin Hnot]].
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
