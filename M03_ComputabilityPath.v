(* ================================================================== *)
(* MODULE 3: The Computability Path                                    *)
(*                                                                     *)
(* Prolegomena to a Theory of Algorithmic Cognition I                             *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* Frame-adequacy as a semantic property of computable functions is   *)
(* nontrivial. By Rice's theorem it is undecidable: the algorithmic   *)
(* system cannot algorithmically decide whether its own               *)
(* representation of the domain is up to the task.                    *)
(*                                                                     *)
(* This is the specialization of the Module 1 axiom to the             *)
(* computability path of the triangulation.                            *)
(* ================================================================== *)

Require Import M01_FoundationalAsymmetry.
Require Import M02_AlgorithmicSpecialization.
Require Import Coq.Reals.Reals.
Require Import Coq.micromega.Lra.
Open Scope R_scope.

(* PARAMETER CLASS: Opaque witness — at least one Frame must exist, else      *)
(* the theory is empty. Used only as a concrete inadequate witness for        *)
(* nontriviality in adequate_is_nontrivial.                                   *)
Parameter sample_frame : Frame.

(* ------------------------------------------------------------------ *)
(* Definitions                                                          *)
(* ------------------------------------------------------------------ *)

(* Adequacy as a property of a function Data -> Answer. Note: this    *)
(* is a property of the input-output relation, not of the syntactic  *)
(* representation.                                                       *)
Definition adequate_fn (f : Data -> Answer) (D : AlgDomain) (eps : R)
  : Prop :=
  forall d : Data, loss (f d) (ground_truth D d) <= eps.

(* A property P of functions is semantic if it depends only on the    *)
(* input-output behavior, not on the implementation.                   *)
Definition semantic_property (P : (Data -> Answer) -> Prop) : Prop :=
  forall f g : Data -> Answer,
    (forall d, f d = g d) -> (P f <-> P g).

(* A property is nontrivial if neither all functions have it nor all  *)
(* fail to have it.                                                     *)
Definition nontrivial_property (P : (Data -> Answer) -> Prop) : Prop :=
  (exists f, P f) /\ (exists f, ~ P f).

(* ------------------------------------------------------------------ *)
(* Adequacy is semantic                                                 *)
(* ------------------------------------------------------------------ *)

Lemma adequate_is_semantic :
  forall (D : AlgDomain) (eps : R),
    semantic_property (fun f => adequate_fn f D eps).
Proof.
  intros D eps. unfold semantic_property, adequate_fn.
  intros f g Hext. split; intros H d.
  - rewrite <- Hext. apply H.
  - rewrite Hext. apply H.
Qed.

(* ------------------------------------------------------------------ *)
(* Adequacy is nontrivial                                               *)
(* ------------------------------------------------------------------ *)

(* The ground_truth itself is trivially adequate. *)
Lemma ground_truth_adequate :
  forall (D : AlgDomain) (eps : R),
    eps >= 0 ->
    adequate_fn (ground_truth D) D eps.
Proof.
  intros D eps Heps. unfold adequate_fn. intros d.
  assert (Hzero : loss (ground_truth D d) (ground_truth D d) = 0).
  { apply loss_zero_iff_equal. reflexivity. }
  rewrite Hzero. lra.
Qed.

(* A concrete Frame is not adequate - this is the ICB-Baseline from   *)
(* Module 2 contraposed against the definition of adequacy. *)
Lemma apply_frame_inadequate :
  forall (D : AlgDomain) (eps : R),
    ~ adequate_fn (apply_frame sample_frame) D eps.
Proof.
  intros D eps Hadeq.
  destruct (icb_baseline sample_frame D eps) as [d Hd].
  unfold error_set in Hd.
  unfold adequate_fn in Hadeq.
  specialize (Hadeq d).
  lra.
Qed.

(* Adequacy is non-trivial: the ground truth is trivially adequate,  *)
(* and the sample frame is not. Both witnesses are derived from the *)
(* algorithmic setup; no separate richness hypothesis is required. *)
Lemma adequate_is_nontrivial :
  forall (D : AlgDomain) (eps : R),
    eps >= 0 ->
    nontrivial_property (fun f => adequate_fn f D eps).
Proof.
  intros D eps Heps. unfold nontrivial_property. split.
  - exists (ground_truth D). apply ground_truth_adequate. exact Heps.
  - exists (apply_frame sample_frame). apply apply_frame_inadequate.
Qed.

(* ------------------------------------------------------------------ *)
(* Rice's Theorem as imported result                                    *)
(* ------------------------------------------------------------------ *)

(* Rice (1953): every nontrivial semantic property of computable      *)
(* functions is undecidable.                                            *)
(*                                                                     *)
(* The Implementable guard. Coq with classical logic lives in the     *)
(* broader world of mathematical functions, of which the algorithmic  *)
(* (Turing-realisable) functions are a strict subset. The classical   *)
(* axioms                                                              *)
(*                                                                     *)
(*   - Classical_Prop.classic    : forall P, P \/ ~ P                  *)
(*   - sig_not_dec               : forall P, {~~P} + {~P}              *)
(*                                                                     *)
(* let us construct Coq functions that decide arbitrary propositions  *)
(* — but these classical-logic deciders are not Turing-realisable.    *)
(* Rice's theorem is a statement about the algorithmic class only;    *)
(* an unrestricted Coq axiom would falsely deny the existence of the  *)
(* mathematically-existing classical-logic deciders.                   *)
(*                                                                     *)
(* The Implementable predicate filters Coq functions down to the      *)
(* algorithmic class. Rice then reads correctly: no decider that is   *)
(* both Implementable and extensionally agrees with P exists. This    *)
(* matches the original Rice statement (about Turing-machine          *)
(* deciders) precisely; the broader Coq function space is irrelevant *)
(* to it. *)

(* PARAMETER CLASS: Opaque predicate — defines the class of algorithmically  *)
(* realizable deciders (Turing-machine-implementable). Required so that      *)
(* rice_theorem does not contradict classical logic + Reals stdlib.          *)
Parameter Implementable : ((Data -> Answer) -> bool) -> Prop.

(* AXIOM CLASS: Imported textbook (computability) — Rice (1953),             *)
(* Implementable-guarded specialization. Reference: H. G. Rice, Classes of    *)
(* Recursively Enumerable Sets and Their Decision Problems, Trans. AMS 74.    *)
Axiom rice_theorem :
  forall (P : (Data -> Answer) -> Prop),
    semantic_property P ->
    nontrivial_property P ->
    ~ exists (decider : (Data -> Answer) -> bool),
      Implementable decider /\
      (forall f, decider f = true <-> P f).

(* ------------------------------------------------------------------ *)
(* Main result: frame-adequacy is undecidable                          *)
(* ------------------------------------------------------------------ *)

(* No implementable decider exists for frame-adequacy. The classical *)
(* logic axioms permit constructing a Coq function that mathematically*)
(* matches frame-adequacy on every input, but no such function is     *)
(* Implementable -- equivalently, no algorithmic system can decide    *)
(* its own frame-adequacy from within. *)
Theorem frame_adequacy_undecidable :
  forall (D : AlgDomain) (eps : R),
    eps >= 0 ->
    ~ exists (decider : (Data -> Answer) -> bool),
      Implementable decider /\
      (forall f, decider f = true <-> adequate_fn f D eps).
Proof.
  intros D eps Heps.
  apply rice_theorem.
  - apply adequate_is_semantic.
  - apply adequate_is_nontrivial. exact Heps.
Qed.

(* Remark on self-diagnosis: this result immediately implies that no  *)
(* algorithmic mechanism can tell the system whether its own           *)
(* apply_frame is adequate. A stronger formulation of this             *)
(* self-reference aspect belongs in Module 6 (M06_Convergence), where the *)
(* structural identity with Chaitin's self-reference is made visible. *)

(* ------------------------------------------------------------------ *)
(* AGI-impossibility via the Computability Path (direct M0 reading)   *)
(* ------------------------------------------------------------------ *)

(* AGI in the Computability sense (the prose argument): a halting     *)
(* algorithmic system is finitely described and must halt with a       *)
(* clear result for every input. Coverage is the demand that for      *)
(* every aspect of the modeled, the system contains it — that is,    *)
(* every aspect is something the system's frame formulates. The       *)
(* moment the modeled has more valid aspects than the finite frame    *)
(* can ever exhaust (M0's valid_unbounded), this coverage demand is   *)
(* structurally unfulfillable.                                          *)
(*                                                                     *)
(* This is the route that does NOT go through Rice's theorem or any  *)
(* axiomatic textbook import. It uses only M0's commitment            *)
(* (unbounded valid manifold) lifted by M1's Model record (every      *)
(* Model has a finite access frame) into a direct contradiction with *)
(* the coverage demand. The argument in prose: a finite algorithm     *)
(* halting on every input cannot produce correct results across an   *)
(* unbounded aspect manifold — there are always aspects beyond the   *)
(* frame's reach.                                                       *)
Definition AGI_computability (omega : Model) : Prop :=
  forall (a : Aspect), aspect_of a (modeled omega) -> contains omega a.

(* HEADLINE THEOREM (Computability route, direct from M0).            *)
(* No Model satisfies AGI_computability. The proof is a four-line     *)
(* unpacking of foundational_asymmetry: M1 supplies an aspect a of    *)
(* the modeled domain that is not in contains; AGI_computability     *)
(* would demand it. The contradiction is direct, with no Rice axiom  *)
(* and no Implementable predicate consumed. The audit-trail consumes *)
(* exactly M0 (valid_aspect, Thing, AspectCandidate) plus the         *)
(* implicit classical-stdlib bridges that M1 inherits from the Real  *)
(* number imports of downstream modules — but no textbook import of  *)
(* Rice, Shannon, or Kolmogorov.                                       *)
(*                                                                     *)
(* This sits parallel to AGI_impossible (M8), which is a parametric   *)
(* (delta, rho_eps)-route through Trilemma + Algorithmic Closure. M8 *)
(* is in fact M0-free in its Coq audit; the present theorem closes   *)
(* that gap by providing a Computability-route AGI-impossibility that *)
(* IS directly M0-fundamental, alongside the Shannon-route in M4 and *)
(* the Kolmogorov-route in M5. *)
Theorem AGI_impossible_via_computability :
  forall (omega : Model), ~ AGI_computability omega.
Proof.
  intros omega HAGI.
  destruct (foundational_asymmetry omega) as [a [Hin Hnotin]].
  apply Hnotin. apply HAGI. exact Hin.
Qed.

(* ------------------------------------------------------------------ *)
(* AGI-impossibility via Rice (the Rice-axiomatic route)               *)
(* ------------------------------------------------------------------ *)

(* AGI in the Rice-internal-decider sense: for every algorithmic       *)
(* domain D and tolerance eps, the system exhibits an implementable    *)
(* decider for the adequacy of arbitrary Data -> Answer functions on  *)
(* D at tolerance eps. This is the strongest internal-decision         *)
(* claim a system could make: it could verify, from inside, whether    *)
(* any candidate function adequately solves any given algorithmic     *)
(* domain at any tolerance.                                              *)
(*                                                                     *)
(* This is parallel to AGI_computability above, but where              *)
(* AGI_computability used M0/M1 directly (every aspect contained),    *)
(* AGI_rice consumes the Rice axiom rice_theorem in M3 to derive the  *)
(* impossibility. The two theorems are formally independent — they    *)
(* share no proof step, and dropping rice_theorem leaves               *)
(* AGI_impossible_via_computability untouched while collapsing         *)
(* AGI_impossible_via_rice. *)
Definition AGI_rice (D : AlgDomain) : Prop :=
  forall (eps : R), eps >= 0 ->
    exists (decider : (Data -> Answer) -> bool),
      Implementable decider /\
      (forall f, decider f = true <-> adequate_fn f D eps).

(* HEADLINE THEOREM (Rice route). For every algorithmic domain D, no  *)
(* such system exists. The proof is a one-line reduction to            *)
(* frame_adequacy_undecidable: AGI_rice at eps = 0 demands exactly    *)
(* the implementable decider that Rice forbids. *)
Theorem AGI_impossible_via_rice :
  forall (D : AlgDomain), ~ AGI_rice D.
Proof.
  intros D HAGI.
  assert (Hge : 0 >= 0) by lra.
  pose proof (HAGI 0 Hge) as Hexists.
  pose proof (frame_adequacy_undecidable D 0 Hge) as Hno.
  apply Hno. exact Hexists.
Qed.

