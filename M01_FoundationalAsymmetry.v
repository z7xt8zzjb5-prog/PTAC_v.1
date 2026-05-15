(* ================================================================== *)
(* MODULE 1: The Foundational Asymmetry (derived from M0)              *)
(*                                                                     *)
(* Prolegomena to a Theory of Algorithmic Cognition I                             *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* Transcendental commitment, restated:                                *)
(*   A model is less rich than what it models.                         *)
(*                                                                     *)
(* The substantive content of this commitment now lives in M0          *)
(* M00_OntologicalManifold (one root: AspectSpace.valid_unbounded plus     *)
(* FrameOfAccess.finitely_formulates). M1 is the immediate Theorem     *)
(* layer above M0: the Model record bundles a Thing, a frame of        *)
(* access through which it is addressed, and the aspect space within   *)
(* which validity is structured. The foundational asymmetry is not     *)
(* stipulated here but derived from M0 frame_nonclosure.               *)
(*                                                                     *)
(* For backward compatibility with the M3-M14 theorem signatures the   *)
(* M1 layer reintroduces Modeled, Aspect, and aspect_of as synonyms /  *)
(* definitions over the M0 primitives. The downstream modules then     *)
(* type-check unchanged: they see a Modeled, an Aspect, and an         *)
(* aspect_of relation, exactly as before, but the substantive          *)
(* commitment has moved one layer down.                                *)
(*                                                                     *)
(* What the previous V1 architecture did with two parallel constructor *)
(* obligations (M1 has_outside + M2 alg_asymmetry, both stipulating    *)
(* the asymmetry on different layers) is now done with one root        *)
(* (M0 valid_unbounded) plus two derived theorems (M1                  *)
(* foundational_asymmetry, M2 frame_asymmetry, both proven). The       *)
(* substantive Coq commitment in the framework reduces from two to     *)
(* one. *)
(* ================================================================== *)

Require Import M00_OntologicalManifold.

(* ------------------------------------------------------------------ *)
(* Backward-compatibility synonyms over the M0 primitives              *)
(* ------------------------------------------------------------------ *)

(* M3-M14 reference Modeled, Aspect, and aspect_of by these names.    *)
(* They are now Definitions over the M0 primitives; the surface API   *)
(* of M1 is preserved. *)
Definition Modeled : Type := Thing.
Definition Aspect  : Type := AspectCandidate.
Definition aspect_of (a : Aspect) (m : Modeled) : Prop :=
  valid_aspect m a.

(* ------------------------------------------------------------------ *)
(* The Model record                                                     *)
(* ------------------------------------------------------------------ *)

(* A Model bundles a Thing modelled, an access frame through which    *)
(* the modelling system addresses the Thing, the aspect-space in      *)
(* which validity is structured for that Thing, the contains          *)
(* relation that says which aspects the model claims to capture, and  *)
(* the constructor obligation that ties contains to the access frame: *)
(* a model can only contain what its frame can formulate.              *)
(*                                                                     *)
(* This obligation (contains_only_formulated) is not a substantive    *)
(* axiom — it is the definition of what makes a model a model in       *)
(* this framework, parallel to: an algorithm only outputs what it      *)
(* computes. Pseudo-models in which contains is unconstrained          *)
(* (e.g. fun _ => True) are syntactically not constructible because   *)
(* contains_only_formulated cannot be discharged for them: the        *)
(* access_frame is finite (FrameOfAccess.finitely_formulates), so any *)
(* contains relation that is unbounded violates the obligation.       *)
Record Model : Type := mkModel {
  modeled        : Modeled;
  access_frame   : FrameOfAccess;
  frame_finite   : is_finite_frame access_frame;
  aspect_space   : AspectSpace modeled;
  contains       : Aspect -> Prop;
  contains_only_formulated :
    forall a : Aspect,
      contains a -> formulates access_frame modeled a
}.

(* ------------------------------------------------------------------ *)
(* foundational_asymmetry: now a Theorem derived from M0               *)
(* ------------------------------------------------------------------ *)

(* THEOREM CLASS: derived from M0 frame_nonclosure plus the Model     *)
(* contains_only_formulated obligation. Every Model is strictly less  *)
(* rich than what it models. In the previous V1 architecture this was *)
(* derived from a constructor obligation has_outside on Model itself; *)
(* in this architecture has_outside has been dissolved — the          *)
(* asymmetry follows from the M0 manifold-vs-finite-frame structure   *)
(* without any per-Model stipulation.                                  *)
Theorem foundational_asymmetry :
  forall (omega : Model),
    exists (a : Aspect),
      aspect_of a (modeled omega) /\ ~ contains omega a.
Proof.
  intros omega.
  destruct (frame_nonclosure
              (modeled omega)
              (aspect_space omega)
              (access_frame omega)
              (frame_finite omega))
    as [a [Hvalid Hnotform]].
  exists a. split.
  - unfold aspect_of. exact Hvalid.
  - intro Hcontains.
    apply Hnotform.
    apply (contains_only_formulated omega).
    exact Hcontains.
Qed.

Theorem modeled_richer_than_model :
  forall (omega : Model),
    exists (a : Aspect),
      aspect_of a (modeled omega) /\ ~ contains omega a.
Proof.
  exact foundational_asymmetry.
Qed.

Theorem model_not_identical_to_modeled :
  forall (omega : Model),
    ~ (forall a : Aspect,
         aspect_of a (modeled omega) -> contains omega a).
Proof.
  intros omega Hall.
  destruct (foundational_asymmetry omega) as [a [Hin Hnot]].
  apply Hnot.
  apply Hall.
  exact Hin.
Qed.
