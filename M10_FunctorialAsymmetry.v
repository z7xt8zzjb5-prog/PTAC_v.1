(* ================================================================== *)
(* MODULE 10: Functorial Asymmetry                                     *)
(*                                                                     *)
(* Prolegomena to a Theory of Algorithmic Cognition I                             *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* Category-theoretic formulation of frame transcendence — ICB I §2.1, *)
(* ICB II §8, ICB III §4 (Semantic Innovation via Functorial           *)
(* Asymmetry).                                                          *)
(*                                                                     *)
(* TWO-FRAME ASYMMETRY (the abstract pattern). Two frames F1 and F2   *)
(* stand in functorial asymmetry iff there exists a faithful functor  *)
(* G : F2 → F1 (F2 lets itself be expressed in F1's language as a    *)
(* faithful sub-structure) but no faithful functor H : F1 → F2 (F1   *)
(* contains distinctions that cannot be expressed in F2's language    *)
(* without distinction-collapse). The asymmetry is a property of the *)
(* pair F1/F2 considered as categorical objects; it does not commit  *)
(* to any prior reading about which frames belong to humans, machines,*)
(* theories, or empirical domains. The substantive placement of      *)
(* concrete frames into the operating-frame and required-target-frame *)
(* roles is a separate empirical step, taken in the frame_jump_thesis *)
(* below and defended in the ICB volumes.                              *)
(*                                                                     *)
(* HISTORICAL INSTANCE — Newton ↪ Einstein. The Galilean frame is    *)
(* a faithful sub-structure of the Lorentzian frame: every Galilean   *)
(* distinction has a faithful image in the Lorentzian frame (the      *)
(* low-velocity inclusion). The reverse functor fails: Lorentz-boost  *)
(* morphisms cannot be faithfully reduced to the Galilean frame, since*)
(* they would have to collapse onto the Galilean identity, violating  *)
(* faithfulness. This is one historical witness for the abstract      *)
(* pattern, not the definition of the pattern. The framework's        *)
(* substantive use of the pattern (frame_jump_thesis) does not depend *)
(* on the historical instance — it depends on the existence of a     *)
(* required target-frame which cannot be internally realised within   *)
(* the operating frame.                                                  *)
(*                                                                     *)
(* INTERNAL READING. A faithful functor F_target → F_alg is           *)
(* equivalent to F_target embedded as a faithful sub-category of      *)
(* F_alg. What the Coq formalises as an external functor between two *)
(* categories manifests conceptually as an internal morphism within   *)
(* F_alg activating the corresponding sub-region. AGI in the          *)
(* structural sense is the claim that for every required target-frame *)
(* such an internal realisation exists — the operating frame F_alg   *)
(* contains every required F_target as an internalised sub-structure. *)
(* Functorial asymmetry says: at least one required target-frame      *)
(* fails this internal realisation, regardless of how F_alg's          *)
(* operations are recombined.                                            *)
(*                                                                     *)
(* M10's contribution to the impossibility argument is structural,    *)
(* not quantitative. The earlier modules give entropy-based arguments *)
(* about what fraction of problems an algorithmic frame can cover;    *)
(* M10 reframes the demand: it is not coverage at all but categorical *)
(* accessibility. A single required target-frame that cannot be       *)
(* internally realised falsifies the AGI claim regardless of how the *)
(* percentage is drawn.                                                  *)
(*                                                                     *)
(* This blocks the standard strawman attack („you demand perfect     *)
(* AGI”). The framework does not demand quantitative coverage. It     *)
(* asks whether structure-preserving internal realisation exists for  *)
(* every required target-frame; one non-realisable target is enough.   *)
(*                                                                     *)
(* The asymmetry between the existing direction (F2 → F1, faithful    *)
(* inclusion of the poorer in the richer) and the failing direction   *)
(* (F1 → F2, faithful reduction of the richer to the poorer, which    *)
(* fails) is the formal signature of frame transcendence — the        *)
(* category-theoretic analogue of Tarski's metalanguage theorem.       *)
(*                                                                     *)
(* The category-theoretic apparatus carries the standard laws:        *)
(* Records for Category and Functor with the full set of obligations  *)
(* (identity laws, associativity, identity preservation, composition  *)
(* preservation, faithfulness). The asymmetry-defining proposition    *)
(* depends only on the existence (not the structure) of the functors, *)
(* but the underlying notion of functor is the standard category-     *)
(* theoretic one rather than a relaxed graph-homomorphism with        *)
(* faithfulness. The witness in Witness_Consistency.v Sec VI discharges all   *)
(* obligations on a concrete pair of small categories: C_terminal    *)
(* (one morphism, the Galilean-side instance) and C_swap (two         *)
(* morphisms, the Lorentzian-side instance). Sec VIII.a places these *)
(* into the operating-frame / required-frame roles. *)
(* ================================================================== *)

Require Import Coq.Reals.Reals.
Open Scope R_scope.

(* ------------------------------------------------------------------ *)
(* Minimal category-theoretic apparatus                                *)
(* ------------------------------------------------------------------ *)

(* A category is given by a type of objects, a type of morphisms      *)
(* between any two objects, identity and composition, plus the         *)
(* standard category laws: identity is left and right neutral for     *)
(* composition, and composition is associative. *)
Record Category : Type := mkCategory {
  obj      : Type;
  hom      : obj -> obj -> Type;
  id_morph : forall a : obj, hom a a;
  comp     : forall {a b c : obj}, hom b c -> hom a b -> hom a c;
  id_left  : forall {a b : obj} (f : hom a b),
               comp (id_morph b) f = f;
  id_right : forall {a b : obj} (f : hom a b),
               comp f (id_morph a) = f;
  assoc    : forall {a b c d : obj}
                    (f : hom a b) (g : hom b c) (h : hom c d),
               comp h (comp g f) = comp (comp h g) f
}.

(* A functor F : C -> D is a structure-preserving mapping that takes *)
(* objects of C to objects of D and morphisms of C to morphisms of D, *)
(* preserving identities and composition. The faithfulness obligation *)
(* hom_faithful additionally ensures that distinct C-morphisms are    *)
(* not collapsed to the same D-morphism — the categorical signature   *)
(* of structure preservation in this framework: a functor that        *)
(* collapses distinct C-morphisms to the same D-morphism is not       *)
(* preserving the C-side distinctions and therefore not capturing     *)
(* the structural meaning of frame transcendence. Without             *)
(* faithfulness, the constant-functor construction                     *)
(*   const_functor (C D : Category) (d : obj D) :=                    *)
(*     mkFunctor (fun _ => d) (fun _ _ _ => id_morph D d)             *)
(* would inhabit Functor F1 F2 for any pair with non-empty codomain   *)
(* (when the C-side has trivial id_pres / comp_pres obligations),     *)
(* making M10_FunctorialAsymmetry potentially trivially unsatisfiable.    *)
(* The faithfulness obligation kills const_functor whenever the       *)
(* source category has at least one hom-set with two or more distinct *)
(* morphisms — which the framework's witness pair (Witness_Consistency.v) is  *)
(* required to satisfy.                                                 *)
Record Functor (C D : Category) : Type := mkFunctor {
  obj_map  : obj C -> obj D;
  hom_map  : forall a b : obj C, hom C a b -> hom D (obj_map a) (obj_map b);
  hom_faithful : forall (a b : obj C) (m1 m2 : hom C a b),
                   hom_map a b m1 = hom_map a b m2 -> m1 = m2;
  id_pres  : forall a : obj C,
               hom_map a a (id_morph C a) = id_morph D (obj_map a);
  comp_pres : forall (a b c : obj C)
                     (g : hom C b c) (f : hom C a b),
                hom_map a c (comp C g f) =
                comp D (hom_map b c g) (hom_map a b f)
}.

(* ------------------------------------------------------------------ *)
(* Functorial Asymmetry — the structural definition of                  *)
(* genuine frame transcendence                                         *)
(* ------------------------------------------------------------------ *)

(* DEFINITION CLASS — Schlereth ICB II §8.1 / ICB III Def 4:           *)
(* the pair (F1, F2) stands in functorial asymmetry iff a faithful    *)
(* functor F2 → F1 exists (F2 expressible as faithful sub-structure   *)
(* of F1) but no faithful functor F1 → F2 exists (F1 cannot be        *)
(* faithfully reduced to F2: at least one F1-distinction would have   *)
(* to collapse). The asymmetry is between the two frames as           *)
(* categorical objects; F1 plays the role of the structurally         *)
(* fuller frame, F2 the structurally specialised frame.                *)
Definition M10_FunctorialAsymmetry (F1 F2 : Category) : Prop :=
  (exists G : Functor F2 F1, True) /\
  (~ exists H : Functor F1 F2, True).

(* A genuine frame transcendence is exactly the situation in which   *)
(* one frame categorically extends another. Reading the existing     *)
(* direction (F2 → F1): F2 lets itself be expressed in F1's language *)
(* — F2 is a special case in F1. Reading the failing direction       *)
(* (F1 → F2): F1 cannot be expressed in F2's language without losing *)
(* distinctions — F1 contains structure that F2 cannot internally    *)
(* realise, no matter how F2's symbols are recombined. *)
Definition genuine_frame_transcendence (F1 F2 : Category) : Prop :=
  M10_FunctorialAsymmetry F1 F2.

(* ------------------------------------------------------------------ *)
(* Algorithmic inaccessibility — the headline structural claim         *)
(* ------------------------------------------------------------------ *)

(* THEOREM CLASS: direct unpacking of M10_FunctorialAsymmetry. Generic    *)
(* over the role assignment: from M10_FunctorialAsymmetry A B (with A in *)
(* the F1-position and B in the F2-position) it follows that no       *)
(* faithful functor A → B exists. The naming algorithmic_             *)
(* inaccessibility refers to the framework's downstream usage in      *)
(* AGI_impossible_functorial, where the non-existent direction is     *)
(* exactly the one AGI's internal-realisation demand requires. The   *)
(* lemma itself is a one-line projection of the asymmetry definition.*)
Lemma algorithmic_inaccessibility :
  forall (F_alg F_target : Category),
    M10_FunctorialAsymmetry F_alg F_target ->
    ~ exists (lift : Functor F_alg F_target), True.
Proof.
  intros F_alg F_target [_ Hno_lift] Hexists.
  apply Hno_lift. exact Hexists.
Qed.

(* ------------------------------------------------------------------ *)
(* Empirical bridge — the Frame-Jump Thesis                            *)
(* ------------------------------------------------------------------ *)

(* PARAMETER CLASS: opaque predicate — the class of frames in which an *)
(* algorithm operates (its operating-frame-of-access, in M0 vocabulary). *)
(* Filters the abstract Coq categories down to those that play the     *)
(* role of an algorithm's representational base. The placement of      *)
(* concrete frames into this class is empirical (defended in the ICB   *)
(* volumes); the formal apparatus does not commit to it. *)
Parameter operating_frame : Category -> Prop.

(* PARAMETER CLASS: opaque predicate — the class of frames whose       *)
(* internal realisation a system would have to achieve in order to    *)
(* count as general. Parallel to is_human_relevant in M9 but at the   *)
(* categorical level: a target-frame is a frame-class the system must *)
(* contain as a faithful sub-structure. *)
Parameter required_frame : Category -> Prop.

(* HYPOTHESIS (Level-3, empirical) — Frame-Jump Thesis. For every     *)
(* operating frame F_alg there exist required target-frames           *)
(* (at least one) that stand in functorial asymmetry to F_alg —       *)
(* i.e. that cannot be faithfully internalised within F_alg.           *)
(*                                                                    *)
(* ARROW DIRECTION. M10_FunctorialAsymmetry F_target F_alg means: a       *)
(* faithful functor F_alg → F_target exists (F_alg can be expressed   *)
(* as sub-structure of F_target) but no faithful functor F_target →   *)
(* F_alg exists (F_target cannot be internally realised within F_alg  *)
(* without distinction-loss). The non-existent direction is exactly   *)
(* the one AGI would need.                                             *)
(*                                                                    *)
(* QUANTIFIER ORDER NOTE. The thesis is in ∀∃-form (for every         *)
(* F_alg, there exist F_target), not ∃∀-form (there exists a single  *)
(* F_target asymmetric to all F_alg). The ∀∃-form is logically       *)
(* weaker but sufficient for the AGI-impossibility result: AGI       *)
(* demands internal realisation of all required target-frames,        *)
(* and a single asymmetric target-frame per F_alg falsifies it.       *)
(* The ∃∀-form would assert a universal killer-class — one F_target  *)
(* asymmetric to every operating frame — which is stronger than       *)
(* the framework needs and harder to defend. The historical           *)
(* witnesses (Newton ↪ Einstein, Einstein ↪ Quantum, Quantum ↪       *)
(* hypothesised quantum gravity) supply exactly the ∀∃-form: it is    *)
(* not the same F_target that breaks every operating frame, but for  *)
(* each operating frame there exists some F_target that breaks it.    *)
(*                                                                    *)
(* The thesis is carried as an explicit Prop hypothesis, not as an   *)
(* axiom — every theorem that consumes it carries it explicitly.    *)
(* This is the same audit-trail discipline as pareto_mu_thesis in   *)
(* M9: empirical content is named, not promoted to a formal axiom.  *)
Definition frame_jump_thesis : Prop :=
  forall (F_alg : Category),
    operating_frame F_alg ->
    exists (F_target : Category),
      required_frame F_target /\
      M10_FunctorialAsymmetry F_target F_alg.

(* ------------------------------------------------------------------ *)
(* AGI as class-based coverage                                         *)
(* ------------------------------------------------------------------ *)

(* DEFINITION CLASS: AGI in the structural sense. An operating frame *)
(* F_alg counts as AGI iff every required target-frame F_target       *)
(* admits a faithful functor F_target → F_alg — i.e. F_target is     *)
(* internally realisable as a faithful sub-structure of F_alg. In    *)
(* the internal-morphism reading, this is the demand that F_alg      *)
(* contains every required target-frame as an activatable sub-region. *)
(*                                                                    *)
(* ARROW DIRECTION. The functor goes F_target → F_alg, not the other *)
(* way. The AGI claim is not „F_alg projects onto every F_target”   *)
(* (which would be the forgetful direction) but „F_alg is rich       *)
(* enough to contain every F_target as a faithful sub-structure”    *)
(* (which is the internalisation direction). The historical          *)
(* analogue: AGI for a Galilean operating frame would require that   *)
(* the Lorentzian frame embeds faithfully into Galilean — which it   *)
(* does not (Lorentz-boost morphisms collapse to Galilean identity). *)
(*                                                                    *)
(* Crucial: this is class-based realisation, not quantitative         *)
(* coverage. The question is not what fraction of problems F_alg     *)
(* solves, but whether all required target-frames are internally     *)
(* realisable in F_alg. A single non-realisable target-frame          *)
(* falsifies AGI — regardless of how many problems within the other  *)
(* classes the system solves. *)
Definition AGI_class_based (F_alg : Category) : Prop :=
  forall (F_target : Category),
    required_frame F_target ->
    exists (lift : Functor F_target F_alg), True.

(* ------------------------------------------------------------------ *)
(* The headline AGI-impossibility result, functorial form              *)
(* ------------------------------------------------------------------ *)

(* THEOREM: under the Frame-Jump Thesis, no operating frame is AGI.   *)
(* The proof is direct: the thesis supplies a required target-frame  *)
(* whose functor F_target → F_alg does not exist; the AGI definition *)
(* demands exactly such a functor; the two are inconsistent on the    *)
(* witnessed target-frame. *)
Theorem AGI_impossible_functorial :
  frame_jump_thesis ->
  forall (F_alg : Category),
    operating_frame F_alg ->
    ~ AGI_class_based F_alg.
Proof.
  intros Hthesis F_alg Halg HAGI.
  pose proof (Hthesis F_alg Halg) as [F_target [Hreq Hasym]].
  pose proof (HAGI F_target Hreq) as Hlift.
  destruct Hasym as [_ Hno_lift].
  apply Hno_lift. exact Hlift.
Qed.

(* ------------------------------------------------------------------ *)
(* Contrapositive form — what the world would have to look like for   *)
(* AGI to be possible                                                  *)
(* ------------------------------------------------------------------ *)

(* If some algorithmic frame is AGI, then there are no required      *)
(* frame-classes in functorial asymmetry to it — equivalently, the    *)
(* Frame-Jump Thesis is false. This is the rhetorically stronger     *)
(* packaging: instead of asserting AGI-impossibility under the       *)
(* thesis, ask what the world would have to be for AGI to be         *)
(* possible. The answer: a world in which no relevant categorical    *)
(* frame-jump has occurred or could occur. Whether the world IS such *)
(* is then the empirical question — defended in commentary by the    *)
(* documented history of frame-jumps in physics (Newton -> Einstein, *)
(* Einstein -> Quantum, etc.), not buried in a Coq axiom. *)
Theorem AGI_requires_no_frame_jumps :
  forall (F_alg : Category),
    operating_frame F_alg ->
    AGI_class_based F_alg ->
    ~ frame_jump_thesis.
Proof.
  intros F_alg Halg HAGI Hthesis.
  apply (AGI_impossible_functorial Hthesis F_alg Halg HAGI).
Qed.

(* ------------------------------------------------------------------ *)
(* Reading                                                              *)
(* ------------------------------------------------------------------ *)

(* This module provides the third — and structurally tightest —       *)
(* AGI-impossibility result in the framework:                          *)
(*                                                                     *)
(*   (1) AGI_impossible (M8): structural-analytic via                  *)
(*       discrete + conserved + rho_eps-closure + openness.           *)
(*   (2) AGI_general_impossible (M9): empirical via Pareto-µ.          *)
(*   (3) AGI_impossible_functorial (M10, here): category-theoretic    *)
(*       via functorial asymmetry + frame-jump history.               *)
(*                                                                     *)
(* The three are not redundant. They differ in modal status and       *)
(* attack-surface:                                                     *)
(*                                                                     *)
(*   - (1) is analytic — depends on the framework's structural        *)
(*     premises (discreteness, conservation) and the church-turing-   *)
(*     rho_eps-closure operationalisation;                             *)
(*   - (2) is empirical — depends on the heavy-tail distribution of   *)
(*     consequentiality in human domains;                              *)
(*   - (3) is structural-with-existence-witness — depends on the     *)
(*     category-theoretic asymmetry signature plus the existence of   *)
(*     at least one historically documented frame-jump.               *)
(*                                                                     *)
(* The three share the same conclusion through different premise      *)
(* sets. Rejecting one route does not collapse the others. This is    *)
(* the construction's robustness: the impossibility is not load-      *)
(* bearing on a single line of attack.                                 *)
(*                                                                     *)
(* The module also reframes the AGI definition itself. Where M9      *)
(* operationalises generality through coverage-of-human-relevant-    *)
(* problems (a quantitative threshold), this module operationalises  *)
(* generality through coverage-of-required-frame-classes (a          *)
(* qualitative, categorical condition). The latter formulation is    *)
(* immune to the strawman attack "you demand 100% problem coverage": *)
(* the demand is not quantitative coverage but categorical           *)
(* accessibility, which a single inaccessible frame-class falsifies. *)
(*                                                                     *)
(* Companion result: ICB II §8 contains the Newton -> Einstein        *)
(* category-theoretic argument as the canonical existence witness    *)
(* for the Frame-Jump Thesis. The Coq formalisation here is the      *)
(* general structural result; the historical witness is documented   *)
(* in the prose. *)
