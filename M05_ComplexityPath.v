(* ================================================================== *)
(* MODULE 5: The Complexity Path                                       *)
(*                                                                     *)
(* Prolegomena to a Theory of Algorithmic Cognition I                             *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* Three structurally distinct results, all rooted in Module 1:       *)
(*                                                                     *)
(*   (Asymmetry)    Every model has a missing aspect. This is M1's    *)
(*                  foundational_asymmetry, restated here for         *)
(*                  composability.                                     *)
(*                                                                     *)
(*   (Kolmogorov)   Algorithmic complexity is unbounded on Aspect.    *)
(*                  This is the Kolmogorov pigeonhole side condition: *)
(*                  there are not enough short descriptions to cover  *)
(*                  all aspects, so for any bound n some aspect has   *)
(*                  K > n. Combined with the (definitionally finite)  *)
(*                  capacity of any model, every model has aspects   *)
(*                  whose complexity exceeds its capacity.            *)
(*                                                                     *)
(*   (Chaitin)      No model has an internal decider for the property *)
(*                  "K(a) > capacity omega". This is the              *)
(*                  Implementable-guarded specialization of           *)
(*                  Chaitin (1971/1974). Compare rice_theorem in M3:  *)
(*                  Rice limits decision of semantic adequacy;        *)
(*                  Chaitin limits decision of complexity boundary.   *)
(*                                                                     *)
(* This module mirrors the unification pattern of Module 4: an old   *)
(* hybrid axiom that bundled foundational_asymmetry-style existence  *)
(* with Kolmogorov-richness has been split into (a) M1's existence   *)
(* claim and (b) a pure pigeonhole side condition. The framework's   *)
(* substantive complexity-side commitment is now exactly Kolmogorov's*)
(* pigeonhole, isolated and named. The earlier bridge claim that     *)
(* missing aspects have unbounded complexity has been removed; the   *)
(* impossibility argument does not need it. Missing aspects exist    *)
(* (M1); high-complexity aspects exist (Kolmogorov); the system      *)
(* cannot decide its own complexity boundary (Chaitin). The           *)
(* conjunction of these three is the complexity-path content of the   *)
(* foundational asymmetry. *)
(* ================================================================== *)

Require Import M01_FoundationalAsymmetry.
Require Import Arith.
Require Import Lia.
Require Import Coq.Reals.Reals.
Require Import Coq.micromega.Lra.
Open Scope R_scope.

(* ------------------------------------------------------------------ *)
(* Kolmogorov complexity and representational capacity                 *)
(* ------------------------------------------------------------------ *)

(* BIT-COHERENCE NOTE. K and capacity are R-valued (in bits) so that  *)
(* the complexity-side magnitudes share the Shannon scale of M4       *)
(* (H_required, shannon_capacity). This makes the Goedel-asymptote   *)
(* convergence — K diverging synchronously with H at alpha = 1 —      *)
(* expressible as a single Coq theorem (see M16_GodelAsymptote.v). The    *)
(* asymptotic identification E[K(X)] = H(X) + O(log H(X)) is Brudno   *)
(* (1983); it is brought in as an axiom in M16_GodelAsymptote.v, not as  *)
(* a derivation here.                                                  *)

(* PARAMETER CLASS: Opaque function — Kolmogorov complexity of an aspect    *)
(* in bits (length of the shortest program that produces it on a fixed UTM). *)
(* K is itself uncomputable (Chaitin), so it is introduced as a parameter   *)
(* rather than a definable function. Codomain R, not nat, to share the      *)
(* Shannon bit scale.                                                         *)
Parameter K : Aspect -> R.

(* AXIOM CLASS: Trivial side condition — Kolmogorov complexity is non-negative *)
(* (a program length cannot be negative).                                       *)
Axiom K_nonneg : forall a : Aspect, K a >= 0.

(* PARAMETER CLASS: Opaque function — representational capacity of a model    *)
(* in bits (the largest complexity the model can describe internally), bounded *)
(* by the model's own size. R-valued for bit-scale coherence with M4.          *)
Parameter capacity : Model -> R.

(* AXIOM CLASS: Trivial side condition — capacity is non-negative. *)
Axiom capacity_nonneg : forall omega : Model, capacity omega >= 0.

(* ------------------------------------------------------------------ *)
(* Kolmogorov pigeonhole side condition                                *)
(* ------------------------------------------------------------------ *)

(* Pure pigeonhole: K is unbounded on Aspect. For any bound n there *)
(* exists an aspect of complexity exceeding n. This is the           *)
(* Kolmogorov-1965 side condition in its minimal form: it does not  *)
(* refer to models, missingness, or capacity. The reason it holds   *)
(* is the cardinality argument behind Kolmogorov's incompressibility*)
(* theorem -- there are at most 2^(n+1) descriptions of length <= n *)
(* and far more aspects than that.                                   *)
(*                                                                     *)
(* Compare the earlier draft, which used a hybrid axiom of the form *)
(*   forall omega n, exists a, aspect_of a (modeled omega)           *)
(*                              /\ ~ contains omega a                *)
(*                              /\ K a > n.                            *)
(* That axiom bundled three things at once: an existence claim       *)
(* (a missing aspect for each n), a missingness claim (the aspect   *)
(* is not in omega), and a complexity claim (K a > n). Splitting    *)
(* into the pure pigeonhole side condition and the separate         *)
(* foundational_asymmetry restatement makes each piece auditable    *)
(* in isolation and removes the most contestable bridge. *)
(* AXIOM CLASS: Trivial side condition — Kolmogorov pigeonhole. There are at *)
(* most 2^(n+1) descriptions of length <= n, hence K is unbounded on Aspect. *)
(* Reference: Kolmogorov (1965), Three approaches to the quantitative        *)
(* definition of information, Problems of Information Transmission 1.        *)
(*                                                                            *)
(* Side condition note: this axiom requires Aspect to be infinite (or at     *)
(* least unbounded in cardinality). Instantiating Aspect as a finite type    *)
(* (e.g. Aspect := bool) would make K : Aspect -> nat bounded by             *)
(* max_a (K a), violating the axiom. The framework's intended use assumes   *)
(* Aspect is at least countably infinite, reflecting the unboundedness of   *)
(* cognitive aspect-space; finite-Aspect instantiations are out of scope.   *)
Axiom kolmogorov_complexity_unbounded :
  forall (B : R),
    exists (a : Aspect), K a > B.

(* Direct corollary: every model has aspects whose complexity        *)
(* exceeds its capacity. This is purely a consequence of capacity   *)
(* being finite (R-valued) and K being unbounded. Note: this        *)
(* does NOT claim the high-complexity aspects are missing from the  *)
(* model. That would require the dropped bridge axiom. *)
Theorem every_model_has_high_complexity_aspect :
  forall (omega : Model),
    exists (a : Aspect), K a > capacity omega.
Proof.
  intros omega.
  apply kolmogorov_complexity_unbounded.
Qed.

(* ------------------------------------------------------------------ *)
(* Foundational asymmetry restated for composability                   *)
(* ------------------------------------------------------------------ *)

(* M1's foundational_asymmetry restated in this module's namespace. *)
(* Every model has a missing aspect of its modeled domain. *)
Theorem every_model_has_missing_aspect :
  forall (omega : Model),
    exists (a : Aspect),
      aspect_of a (modeled omega) /\ ~ contains omega a.
Proof.
  exact foundational_asymmetry.
Qed.

(* ------------------------------------------------------------------ *)
(* Chaitin: self-blindness at the complexity boundary                  *)
(* ------------------------------------------------------------------ *)

(* Chaitin (1971/1974): a formal system F cannot prove K(s) > n for *)
(* any n above a constant L_F. The axiom below states the           *)
(* corresponding decider-form: no implementable decider settles the *)
(* property K(a) > capacity omega.                                    *)
(*                                                                     *)
(* The decider-form is a logical CONSEQUENCE of Chaitin's            *)
(* provability statement, not a separate specialisation. The         *)
(* reasoning: algorithmic decidability is a strict subset of         *)
(* provability — if a decider terminates with "true", its execution *)
(* trace is itself a finite proof. By contraposition, if no proof   *)
(* of K(s) > n exists in F (Chaitin), then no decider for the same  *)
(* property exists either. We axiomatise the weaker decider-form    *)
(* because it is what the framework consumes; the stronger          *)
(* provability-form sits behind it.                                   *)
(*                                                                     *)
(* Compare rice_theorem in Module 3, applied to adequate_fn:         *)
(*                                                                     *)
(*   Rice    : the system cannot decide its own semantic adequacy.   *)
(*   Chaitin : the system cannot decide its own complexity boundary. *)
(*                                                                     *)
(* Both are statements of the form: a bounded system cannot          *)
(* algorithmically determine a property whose answer would tell it   *)
(* something about its own representational sufficiency. The         *)
(* structural identity of these two assertions is what Module 6     *)
(* (M06_Convergence) makes explicit.                                      *)
(*                                                                     *)
(* Implementability guard: the axiom restricts the class of decider  *)
(* it negates to those that are Implementable — i.e. realisable as a *)
(* Turing machine. The reason is structural, not technical. Coq      *)
(* with classical logic lives in the broader world of mathematical   *)
(* functions (which strictly contains the algorithmic functions).    *)
(* Classical constructions like sig_not_dec yield Coq functions      *)
(* deciding any proposition — but these are not Turing-realisable,   *)
(* and an unrestricted axiom claiming "no Coq function decides P"    *)
(* would falsely deny their existence. The Implementable predicate   *)
(* filters down to the algorithmic class, which is the class Chaitin *)
(* is actually about. *)

(* PARAMETER CLASS: Opaque predicate — defines the class of algorithmically  *)
(* realizable deciders for Aspect-properties (parallel to M3's Implementable). *)
(* Required so that chaitin_self_blindness does not contradict classical      *)
(* logic + Reals stdlib.                                                       *)
Parameter Implementable : (Aspect -> bool) -> Prop.

(* AXIOM CLASS: Imported textbook (computability) — Chaitin (1971/1974),     *)
(* Implementable-guarded specialization. A formal system cannot decide its   *)
(* own complexity boundary. Reference: G. J. Chaitin, Information-theoretic  *)
(* limitations of formal systems.                                             *)
Axiom chaitin_self_blindness :
  forall (omega : Model),
    ~ exists (decider : Aspect -> bool),
      Implementable decider /\
      (forall (a : Aspect),
        decider a = true <-> K a > capacity omega).

(* ------------------------------------------------------------------ *)
(* Combined statement: the three complexity-path facts                 *)
(* ------------------------------------------------------------------ *)

(* The complexity-side content of the foundational asymmetry:       *)
(*   (a) missing aspects exist (foundational_asymmetry, M1),         *)
(*   (b) high-complexity aspects exist                               *)
(*       (kolmogorov_complexity_unbounded + finite capacity),         *)
(*   (c) the system has no implementable decider for the property   *)
(*       "K > capacity" (chaitin_self_blindness).                    *)
(*                                                                     *)
(* The earlier draft of this module asserted the stronger conjunction*)
(* that missing aspects have high complexity via a single hybrid     *)
(* axiom. That bridge has been dropped; the framework's claim here  *)
(* is the weaker conjunction of three structurally separate facts.   *)
Theorem complexity_path_main :
  forall (omega : Model),
    (exists (a : Aspect),
       aspect_of a (modeled omega) /\ ~ contains omega a) /\
    (exists (a : Aspect), K a > capacity omega) /\
    (~ exists (decider : Aspect -> bool),
       Implementable decider /\
       (forall (a : Aspect),
         decider a = true <-> K a > capacity omega)).
Proof.
  intros omega. split; [|split].
  - apply every_model_has_missing_aspect.
  - apply every_model_has_high_complexity_aspect.
  - apply chaitin_self_blindness.
Qed.

(* ------------------------------------------------------------------ *)
(* AGI-impossibility via the Complexity Path (the Kolmogorov route)   *)
(* ------------------------------------------------------------------ *)

(* AGI in the complexity-coverage sense: the model's representational *)
(* capacity is sufficient to describe every aspect of its modeled    *)
(* domain — i.e. for every aspect a, K a is at most the capacity of  *)
(* the model. This is the structural counterpart of M9's Shannon-     *)
(* coverage and M8's parametric AGI_claim, but measured by Kolmogorov *)
(* complexity rather than Shannon capacity or (delta, rho_eps).       *)
(*                                                                     *)
(* The choice of inequality is the strict complexity-coverage demand: *)
(* the model can compress every aspect to within its own capacity     *)
(* budget. If even one aspect has K above capacity, the model has     *)
(* aspects it cannot internally describe. *)
Definition AGI_kolmogorov (omega : Model) : Prop :=
  forall (a : Aspect), K a <= capacity omega.

(* HEADLINE THEOREM (Kolmogorov route). No model satisfies            *)
(* AGI_kolmogorov. The proof is a one-liner: kolmogorov_complexity_   *)
(* unbounded supplies an aspect with K above any finite bound, in    *)
(* particular above the model's capacity; AGI_kolmogorov demands the *)
(* opposite on the same aspect. The composition with M0 is direct —  *)
(* unbounded valid manifold + finite frame capacity = aspects beyond *)
(* the frame, measured in Kolmogorov bits.                             *)
(*                                                                     *)
(* This theorem establishes the AGI-impossibility argument purely     *)
(* through the Complexity Path, without recourse to Rice (M3),        *)
(* Shannon (M4), or the (delta, rho_eps)-parametrisation (M7/M8).    *)
(* Together with the Rice-route (M8 AGI_impossible) and the Shannon-  *)
(* route (every_model_has_failure_regime in M4 plus parametric        *)
(* coverage), the triangulation is symmetrically inhabited: each of   *)
(* the three independent strands carries its own headline AGI-        *)
(* impossibility result through a different mathematical language. *)
Theorem AGI_impossible_via_kolmogorov :
  forall (omega : Model), ~ AGI_kolmogorov omega.
Proof.
  intros omega HAGI.
  destruct (every_model_has_high_complexity_aspect omega) as [a Hgt].
  pose proof (HAGI a) as Hle.
  lra.
Qed.
