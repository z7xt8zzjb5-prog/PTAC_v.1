(* ================================================================== *)
(* MODULE 0: Ontological Manifold (Ontologische Mannigfaltigkeit)      *)
(*                                                                     *)
(* Prolegomena to a Theory of Algorithmic Cognition I                             *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* The framework's single substantive ontological commitment lives here. *)
(* Every other constructor obligation in the framework (M1             *)
(* foundational_asymmetry, M2 alg_asymmetry) becomes a derived         *)
(* consequence of this one fact about the relationship between Things  *)
(* and the aspect-candidates by which finite frames address them:      *)
(*                                                                     *)
(*   For any Thing, the space of valid aspects is non-finite.          *)
(*                                                                     *)
(* This is the Kantian Mannigfaltigkeit der Anschauung,                 *)
(* operationalised as a Coq commitment: a Thing is an entity over      *)
(* which an unbounded space of valid aspects is structured, and any    *)
(* finite frame of access can formulate only finitely many             *)
(* aspect-candidates at a time. The tension between these two          *)
(* (unbounded valid space, finite frame reach) is the foundational     *)
(* asymmetry of the framework, and from it everything else follows.    *)
(*                                                                     *)
(* The structure has three readings, each captured by a separate       *)
(* obligation, definition, or theorem:                                  *)
(*                                                                     *)
(*   (i)  REALIST READING — valid_unbounded: the Thing genuinely       *)
(*        bears infinitely many valid aspects. This is THE substantive *)
(*        axiom-level commitment of the framework.                     *)
(*                                                                     *)
(*   (ii) RESISTANCE READING — invalid_unbounded: not every            *)
(*        formulable aspect-candidate is valid; reality resists pure   *)
(*        construction. Technical well-formedness obligation: it       *)
(*        states that valid_aspect is non-trivial.                     *)
(*                                                                     *)
(*  (iii) CONSTRUCTIVIST READING — frame_nonclosure (theorem):         *)
(*        every finite frame of access leaves valid aspects outside    *)
(*        itself. Derived: it follows from valid_unbounded plus the    *)
(*        finiteness of the frame (is_finite_frame predicate).         *)
(*                                                                     *)
(* The substantive Coq commitment is therefore exactly one             *)
(* constructor obligation: AspectSpace.valid_unbounded.                 *)
(* invalid_unbounded is well-formedness, is_finite_frame is a          *)
(* technical side condition (frames are bounded by definition of       *)
(* what a frame is), and frame_nonclosure is the theorem composing     *)
(* them.                                                                 *)
(*                                                                     *)
(* This module replaces the parallel pair has_outside (M1) +           *)
(* alg_asymmetry (M2) of the previous V1 architecture. Both of those   *)
(* are now theorems derived from this single root commitment, plus     *)
(* the PTAC-specific bridges (Frame as a concrete FrameOfAccess,       *)
(* contains/contains_aspect as concrete formulates).                   *)
(*                                                                     *)
(* The philosophical bridge made explicit:                             *)
(*                                                                     *)
(*   A model is not incomplete because it is badly made; it is         *)
(*   incomplete because modeling is frame-bound access to an unclosed  *)
(*   ontological manifold of valid distinctions.                       *)
(*                                                                     *)
(* This is the Nida-Ruemelin realist reading and the von Foerster /    *)
(* Maturana / Varela constructivist reading at the same point: the     *)
(* manifold is real (realism), the access is frame-bound               *)
(* (constructivism), and the asymmetry between them is the structural  *)
(* fact the framework runs on.                                         *)
(* ================================================================== *)

Require Import Coq.Lists.List.
Import ListNotations.

(* ------------------------------------------------------------------ *)
(* Primitive types                                                      *)
(* ------------------------------------------------------------------ *)

(* PARAMETER CLASS: Primitive type — a Thing is the entity that bears *)
(* aspects. Replaces the previous V1 Modeled type at the foundational  *)
(* layer; M1 reintroduces Modeled as a synonym for Thing for backward  *)
(* compatibility with the M3-M14 theorem signatures. *)
Parameter Thing : Type.

(* PARAMETER CLASS: Primitive type — an AspectCandidate is something   *)
(* that could be predicated of a Thing. Whether a given candidate is   *)
(* actually valid for a given Thing is a separate question, captured  *)
(* by valid_aspect. *)
Parameter AspectCandidate : Type.

(* PARAMETER CLASS: Primitive relation — encodes whether a given       *)
(* candidate genuinely holds of a Thing. This is the realist anchor:  *)
(* not every candidate the system formulates is valid; reality         *)
(* resists. *)
Parameter valid_aspect : Thing -> AspectCandidate -> Prop.

(* ------------------------------------------------------------------ *)
(* FrameOfAccess: the access structure                                  *)
(* ------------------------------------------------------------------ *)

(* The FrameOfAccess record carries the formulates relation: which    *)
(* aspect-candidates a given frame can address for a given Thing. The *)
(* finiteness of frames (which is what makes them frames at all) is   *)
(* captured separately as the is_finite_frame predicate, not as a     *)
(* Record obligation. This keeps the FrameOfAccess type itself empty  *)
(* of substantive commitments and lets concrete instantiations decide *)
(* whether to discharge the finiteness side condition. *)
Record FrameOfAccess : Type := mkFrameOfAccess {
  formulates : Thing -> AspectCandidate -> Prop
}.

(* TECHNICAL PREDICATE: a frame is finite if for every Thing it       *)
(* formulates only finitely many aspect-candidates. Side condition,   *)
(* not substantive — it is the definition of what makes a frame a    *)
(* frame at all (frames are bounded resources). *)
Definition is_finite_frame (F : FrameOfAccess) : Prop :=
  forall x : Thing,
    exists L : list AspectCandidate,
      forall a : AspectCandidate, formulates F x a -> In a L.

(* ------------------------------------------------------------------ *)
(* AspectSpace: the substantive ontological commitment                 *)
(* ------------------------------------------------------------------ *)

(* The AspectSpace record carries the framework's single substantive  *)
(* axiom-level commitment: valid_unbounded. The other field            *)
(* (invalid_unbounded) is well-formedness — it asserts that            *)
(* valid_aspect is not trivially total over candidates, i.e. reality   *)
(* genuinely resists pure construction. Both obligations are about     *)
(* the structure of the manifold itself, not about any particular     *)
(* frame.                                                                *)
Record AspectSpace (x : Thing) : Type := mkAspectSpace {
  (* SUBSTANTIVE: the manifold of valid aspects is non-finite.        *)
  (* This is the framework's single substantive ontological commitment.*)
  valid_unbounded :
    forall L : list AspectCandidate,
      exists a : AspectCandidate,
        valid_aspect x a /\ ~ In a L;

  (* WELL-FORMEDNESS: valid_aspect is not trivially total — reality   *)
  (* resists pure construction; not every formulable candidate holds.*)
  invalid_unbounded :
    forall L : list AspectCandidate,
      exists a : AspectCandidate,
        ~ valid_aspect x a /\ ~ In a L
}.

(* ------------------------------------------------------------------ *)
(* frame_nonclosure: the load-bearing theorem                          *)
(* ------------------------------------------------------------------ *)

(* THEOREM CLASS: this is the framework foundational fact in its       *)
(* usable form. Every finite frame of access leaves at least one       *)
(* valid aspect of every Thing outside its formulated set. Derived    *)
(* from valid_unbounded (the manifold is non-finite) and               *)
(* is_finite_frame (any frame is finite). No new commitment.          *)
(*                                                                     *)
(* This is the theorem that M1 foundational_asymmetry and M2           *)
(* alg_asymmetry both ride on. In the previous V1 architecture both    *)
(* of those were constructor obligations (parallel substantive         *)
(* commitments at two levels). Here they become derived consequences   *)
(* of the single M0 commitment. *)
Theorem frame_nonclosure :
  forall (x : Thing) (S : AspectSpace x) (F : FrameOfAccess),
    is_finite_frame F ->
    exists a : AspectCandidate,
      valid_aspect x a /\ ~ formulates F x a.
Proof.
  intros x S F Hfin.
  destruct (Hfin x) as [L HL].
  destruct (valid_unbounded x S L) as [a [Hvalid Hnotin]].
  exists a. split.
  - exact Hvalid.
  - intro Hform.
    apply Hnotin.
    apply HL.
    exact Hform.
Qed.

(* ------------------------------------------------------------------ *)
(* Reading                                                              *)
(* ------------------------------------------------------------------ *)

(* M0 is the framework's single root. Everything substantive in the   *)
(* impossibility argument flows from one asymmetry: an unbounded       *)
(* valid aspect space (Thing has more valid distinctions than any     *)
(* finite resource can ever exhaust) versus a finite frame of access  *)
(* (any system implementing pattern-matching is, by being             *)
(* implementable, a bounded resource).                                  *)
(*                                                                     *)
(* TRIANGULATION OUT OF M0 — three independent translations of the    *)
(* same asymmetry into three mathematical languages, each measuring   *)
(* the gap between Thing and Model with a different yardstick:        *)
(*                                                                     *)
(*   Computability (M3, Rice): the gap is epistemic. The system       *)
(*     cannot algorithmically decide its own frame-adequacy from      *)
(*     within. The unbounded manifold contains aspects whose           *)
(*     adequate-or-not status no internal decider settles.             *)
(*                                                                     *)
(*   Information (M4, Shannon-Pareto): the gap is quantitative.       *)
(*     Cognitive entropy H = 1/(alpha-1) diverges at alpha = 1, the   *)
(*     pole at which the model meets its own limit. For any finite   *)
(*     Shannon capacity C, the failure regime (1, 1+1/C) is a non-   *)
(*     empty input interval in which reliable inference is            *)
(*     mathematically forbidden. alpha = 1 is the Goedel asymptote:   *)
(*     not a point on the inside of the model, but the boundary at   *)
(*     which the model meets the modeled. Beyond it lies not "nothing"*)
(*     — beyond it lies the modeled itself, which no model can         *)
(*     internally realise.                                             *)
(*                                                                     *)
(*   Complexity (M5, Kolmogorov-Chaitin): the gap is structural.     *)
(*     Aspect-complexity K is unbounded; for any finite model         *)
(*     capacity, there exist aspects with K above the capacity bound. *)
(*     The model's shortest description of these aspects is the      *)
(*     aspect itself — no compression, the gap shows up as            *)
(*     irreducible bit-budget.                                          *)
(*                                                                     *)
(* The three are not three pieces of one composite proof — they are   *)
(* three independent measurement instruments pointed at the same gap. *)
(* Each one alone falsifies AGI on its own terms; the conjunction is  *)
(* triangulation in the geodetic sense, not in the deductive-funnel   *)
(* sense.                                                                *)
(*                                                                     *)
(* DOWNSTREAM PATHWAYS — how the framework's V1 modules consume M0:    *)
(*                                                                     *)
(*   M8  (structural-analytic):     openness + halting + closure       *)
(*                                  contradicts the asymmetry at       *)
(*                                  parametric level.                   *)
(*   M9  (capacity-empirical):      Pareto-mu thesis says the          *)
(*                                  unbounded manifold concentrates   *)
(*                                  consequentially in the failure    *)
(*                                  regime.                             *)
(*   M10 (functorial):              frame-jump thesis is the           *)
(*                                  category-theoretic shadow of the   *)
(*                                  asymmetry.                          *)
(*   M11 (threshold-diagonal):      Pareto-dominance thesis is the    *)
(*                                  measure-theoretic specialisation. *)
(*                                                                     *)
(* And, looking ahead, the same single asymmetry grounds the V2 / CSI *)
(* construction: compositional architectures extend the formulates    *)
(* relation across multiple frames, increasing coverage of the         *)
(* manifold without ever exhausting it (asymptotic at phi). V1         *)
(* (pars destruens) and V2 (pars construens) are two consequences of   *)
(* the same M0 commitment. *)
