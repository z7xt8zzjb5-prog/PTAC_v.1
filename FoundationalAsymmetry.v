(* ================================================================== *)
(* MODULE 1: The Foundational Asymmetry                                *)
(*                                                                     *)
(* General Theory of Algorithmic Cognition                             *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* Transcendental commitment:                                          *)
(*   A model is less rich than what it models.                         *)
(*                                                                     *)
(* A model as rich as the modeled would not be a model but the         *)
(* modeled itself. Being a model is selection, and selection leaves   *)
(* something out — that is the whole content of the asymmetry.         *)
(*                                                                     *)
(* The asymmetry is built into the Model record itself. To construct  *)
(* a Coq term of type Model, the user must supply an outside-witness: *)
(* a concrete aspect of the modeled domain that the model does not    *)
(* contain. This is Spencer-Brown in the constructor — a model is     *)
(* what draws the inside/outside distinction, and a construct that    *)
(* draws no distinction (such as `fun _ => True`) is not a Model in   *)
(* this framework. It cannot be typed as Model at all; the type       *)
(* system enforces what the philosophy asserts.                        *)
(*                                                                     *)
(* foundational_asymmetry is therefore a Theorem rather than an       *)
(* Axiom — an unpacking of the constructor obligation. The            *)
(* substantive setting wanders one layer up: it now sits in the       *)
(* construction of any concrete Model. See frame_asymmetry in Module  *)
(* 2 for the algorithmic case.                                         *)
(* ================================================================== *)

(* PARAMETER CLASS: Primitive type — instantiated by the user of the framework. *)
Parameter Modeled : Type.

(* PARAMETER CLASS: Primitive type — instantiated by the user of the framework. *)
Parameter Aspect  : Type.

(* PARAMETER CLASS: Primitive relation — encodes "a is an aspect of M". *)
Parameter aspect_of : Aspect -> Modeled -> Prop.

(* The Model record carries the asymmetry as a constructor obligation. *)
(* Anyone constructing a Model must supply has_outside: a witness        *)
(* aspect of the modeled domain that the model does not contain.         *)
(* Constructions like mkModel m (fun _ => True) are syntactically not   *)
(* expressible — there is no proof term for the obligation in such a    *)
(* case. The Inside region (those aspects with contains a = True) may   *)
(* be empty; the Outside region must be inhabited. The asymmetry of     *)
(* the obligation reflects the philosophical asymmetry of the           *)
(* model/modeled relation. *)
Record Model : Type := mkModel {
  modeled    : Modeled;
  contains   : Aspect -> Prop;
  has_outside : exists a, aspect_of a modeled /\ ~ contains a
}.

(* THEOREM CLASS: ontological consequence of the Model record's          *)
(* constructor obligation. Every Model is strictly less rich than what  *)
(* it models — at least one aspect of the modeled is not contained.     *)
(* Previously stated as an axiom; now derived directly from the         *)
(* has_outside field. The substantive ontological commitment lives in  *)
(* the Model record itself, not as a separate axiom.                    *)
Theorem foundational_asymmetry :
  forall (omega : Model),
    exists (a : Aspect),
      aspect_of a (modeled omega) /\ ~ contains omega a.
Proof.
  intros omega. exact (has_outside omega).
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
