# Handover Document — GTAC Coq Formalization (Volume 1)

**For:** continuation of this work in a fresh conversation context
**Author of project:** M. M. Schlereth
**Status:** Volume 1 structurally complete. 17 modules compile cleanly, audit-transparent. ~38 main theorems audited via `Print Assumptions`. AGI corollary formalized in four complementary forms: structural-analytic (M8), capacity-level under existence-Pareto (M9), category-theoretic functorial (M10), and threshold-diagonalisation under Pareto-dominance (M11). Consistency witness file demonstrates joint satisfiability of all axioms in a concrete model. Three explicit falsification conditions documented in All.v as the philosophical reading of the audit trail.

> ⚠️ **CRITICAL OPEN POINT — M10 vacuously valid (must be repaired before public release).** External reviewer identified, and direct Coq experiment confirmed, that the Functor record in `FunctorialAsymmetry.v` lacks the functoriality axioms (identity preservation, composition preservation), and in particular admits a constant-Functor construction `const_functor (C D : Category) (d : obj D) : Functor C D := mkFunctor C D (fun _ => d) (fun _ _ _ => id_morph D d)`. Consequence: `exists H : Functor F1 F2, True` is trivially true for every pair of categories with non-empty codomain, so `FunctorialAsymmetry F1 F2` is *never* satisfied, `frame_jump_thesis` is unsatisfiable, and `AGI_impossible_functorial` is **vacuously valid** — it carries no inhabitable hypothesis. The Coq compiles; `make` reports zero errors; `Print Assumptions` shows no extra axioms. But the proof's hypothesis is empty, so the conclusion follows by `ex falso quodlibet` and the formal apparatus does not encode the philosophical claim it names. See **Open Item #7** for the repair plan. Until repaired, the four-pathway AGI-impossibility architecture has only three live pathways (M8, M9, M11); M10's philosophical claim stands as prose, but the Coq does not back it up.
**Location:** `/Users/schlerethderag.de/COQ/GTAC/`

---

## Quickstart

```bash
cd /Users/schlerethderag.de/COQ/GTAC
make                      # rebuilds all 17 modules + audit file in ~3 seconds
```

For interactive review, open any `.v` file in CoqIDE. For the full audit
in one buffer, open `All.v` and step to the end (`⌘+End`); messages panel
shows `Print Assumptions` for every main theorem.

---

## What Volume 1 is

A Kantian critique in the precise methodological sense: Volume 1 is *pars
destruens* — it draws the boundary of algorithmic cognition. It does
**not** propose a constructive alternative; that is reserved for Volume 2
(CSI, ICB IV §11 onward).

The framing for the result, condensed:

> A proof-assistant-checked dependency map showing that, once the model/
> manifestation asymmetry and the imported computability/information
> assumptions are accepted, the ICB-style conclusions follow coherently —
> including the central claim that autonomous algorithmic AGI is
> structurally impossible.

This is not a proof that the world must obey GTAC. It is a proof that
the framework is internally coherent and that, given its premises, the
impossibility result is a theorem.

---

## Module architecture

```
Module 1   FoundationalAsymmetry          theorem: foundational_asymmetry
                                           — derived from has_outside
                                             constructor obligation;
                                             pseudo-models with no
                                             outside are syntactically
                                             not constructible

Module 2   AlgorithmicSpecialization      axiom: frame_asymmetry
                                           — the ICB-specific
                                             ontological commitment;
                                             theorem: icb_baseline
                                           — derives error-set existence
                                             from frame_asymmetry

           OntologicalOrthogonality       theorem: ontological_orthogonality
                                           corollary: scaling_does_not_help
                                           — kills the "scaling will fix it"
                                             rebuttal at the structural level

Module 3   ComputabilityPath              theorem: frame_adequacy_undecidable
                                           — Rice-style undecidability,
                                             Implementable-guarded

Module 4   InformationPath                theorems: entropy_diverges_at_boundary,
                                           capacity_breaks_before_boundary,
                                           every_model_has_failure_regime
                                           — H = 1/(α-1) and the Shannon
                                             failure regime

Module 5   ComplexityPath                 theorems: every_model_has_missing_aspect,
                                           every_model_has_high_complexity_aspect,
                                           complexity_path_main
                                           — Kolmogorov + Chaitin,
                                             Implementable-guarded

Helpers:   ShannonPareto                  Pareto entropy closed form,
                                           algebraic decomposition
           InferenceTrilemma              three exits, conservation, General
                                           Cognitive Equation, parametric
                                           exhaustiveness, plus halting
                                           sharpening (δ + ε = 1 under halt)
           RiceQuestion                   ICB IV §5.3 — composes M3 +
                                           Trilemma into the Rice Question
                                           Theorem
           Convergence                    Module 6 — algorithmic-side
                                           capstone, three "1"s

Module 7   AlgorithmicClosure             theorems: algorithmic_closure,
                                           implementable_halting_is_pay_at_input,
                                           random_generator_not_complementary
                                           — ICB IV §7: ε = 0 is constitutive
                                             of "algorithm"; Church–Turing as
                                             imported axiom; §7.3 rebuttal

Module 8   AGICorollary                   theorems: algorithmic_sacrifices_openness,
                                           AGI_impossible (headline),
                                           no_uniform_adequacy_decider,
                                           algorithmic_has_failure_regime
                                           — STRUCTURAL impossibility:
                                             δ=0 ∧ ε=0 cannot coexist for
                                             implementable halting systems

Module 9   AGI_general                    theorems: AGI_general_impossible,
                                           AGI_general_requires_non_pareto_world
                                           — CAPACITY-level claim: no
                                             finite-capacity Model (algorithmic
                                             or otherwise) satisfies universal
                                             human-relevant coverage under
                                             the Pareto-μ thesis. Pareto-μ
                                             carried as named hypothesis
                                             (Level-3, NOT axiom). The strict
                                             algorithmic specification
                                             (implementable, halting, ε=0)
                                             is NOT formalised here; it
                                             lives in M8. M9 strengthens
                                             along a different axis: every
                                             finite-capacity Model, not just
                                             the algorithmic ones.

Module 10  FunctorialAsymmetry            theorems: algorithmic_inaccessibility,
                                           AGI_impossible_functorial,
                                           AGI_requires_no_frame_jumps
                                           — CATEGORY-THEORETIC bridge:
                                             ICB II §8 / ICB III Def 4
                                             functorial asymmetry as the
                                             structural signature of frame
                                             transcendence; Newton -> Einstein
                                             as canonical existence witness;
                                             frame-jump thesis as named
                                             hypothesis (Level-3, NOT axiom);
                                             class-based AGI definition that
                                             dissolves the strawman attack
                                             on quantitative coverage

Module 11  ConsequentialThreshold         theorems: AGI_threshold_requires_
                                           distribution,
                                           AGI_majority_impossible_under_pareto_
                                           dominance,
                                           AGI_majority_requires_non_dominance
                                           — THRESHOLD-DIAGONALISATION:
                                             AGI-theta possibility translates
                                             to a constraint on the world's
                                             consequentiality distribution
                                             (failure regime <= 1 - theta).
                                             Under the Pareto-dominance
                                             thesis (ICB II §9.2/9.3, named
                                             hypothesis), no Model achieves
                                             AGI at threshold theta >= 1/2.
                                             One opaque parameter
                                             (consequential_share) plus one
                                             operational axiom (failure_solved_
                                             partition); no Lebesgue measure.

           Consistency.v                  parallel concrete instantiation of
                                           every parameter and axiom; proves
                                           joint satisfiability + Implementable
                                           inhabitation. Closes the "joint
                                           consistency?" and "vacuously trivial
                                           Implementable-guards?" objections.

           All.v                          audit-master, Print Assumptions
                                           for every main theorem and every
                                           Consistency witness lemma
```

---

## The framework's substantive commitments

**Eight named axioms**, every one load-bearing in at least one main
theorem, every one categorized in source by its epistemic status.

| Category | Axioms |
|---|---|
| **Definitional** | `loss_zero_iff_equal` |
| **Imported textbook (computability)** | `rice_theorem`, `chaitin_self_blindness`, `church_turing_identification` |
| **Framework operationalisation** | `algorithmic_epsilon_closure` |
| **Imported textbook (information theory)** | `h_pareto_closed_form` |
| **Trivial side condition** | `shannon_capacity_pos`, `kolmogorov_complexity_unbounded` |

Note: the substantive ontological commitment of the framework — that
no model captures all of what it models, and no algorithmic frame
captures all aspects of any cognitive domain — does NOT live in any
axiom. After the M1 and M2 reparations, it lives entirely in
constructor obligations of the Record types:

- `Model.has_outside` (M1): every Model is constructed with a witness
  aspect of the modeled domain that the model does not contain. The
  Spencer-Brown distinction (inside/outside) is built into the type.
  Pseudo-models like `mkModel m (fun _ => True)` are syntactically
  not constructible.

- `AlgDomain.alg_asymmetry` (M2): every AlgDomain is constructed with
  a Frame-and-tolerance-relative witness — for any Frame and tolerance,
  some aspect of the modeled domain manifests in some datum where the
  Frame's loss exceeds the tolerance. The ICB-specific form of the
  asymmetry is built into the type. Pseudo-domains like
  `mkAlgDomain m gt (fun _ _ => False)` are syntactically not
  constructible.

`foundational_asymmetry` (M1) and `frame_asymmetry` (M2) are both
Theorems, obtained by unpacking the respective constructor obligations.
The Spencer-Brown discipline is propagated from M1 to M2 by parallel
constructor patterns rather than by Coq subtyping. The remaining
seven axioms are all imported textbook results or trivial side
conditions; the framework's distinctive ontological commitment is
fully encoded in the type system.

Plus the standard Reals stdlib classical axioms (`Classical_Prop.classic`,
`ClassicalDedekindReals.sig_*`, `FunctionalExtensionality.functional_extensionality_dep`)
that come in via `Coq.Reals.Reals`.

**Opaque parameters**, also categorized in source:
- Primitive types: `Modeled`, `Aspect`, `Data`, `Answer`, `Intermediate`
- Primitive relation: `aspect_of`
- Opaque functions: `loss`, `shannon_capacity`, `K`, `capacity`, `h_pareto`
- Opaque predicates: `Implementable` (×2 — M3 and M5), `ImplementableSystem` (M7), `is_human_relevant` (M9)
- Opaque witness: `sample_frame`

---

## The AGI corollary in four stages

Volume 1 packages the AGI impossibility in four complementary forms:

**Stage 1 — Structural-analytic (`AGI_impossible` in M8).**
No (δ, ε) satisfies discreteness ∧ conservation ∧ implementable ∧
halting ∧ openness. Pure structural argument; depends on
`church_turing_identification` and `algorithmic_epsilon_closure` only.
Rules out: a single autonomous halting algorithm that simultaneously
claims Openness and Formal Decidability.

**Stage 2 — Capacity-level via heavy-tails (`AGI_general_impossible`
in M9).** Under the Pareto-μ thesis, no finite-capacity Model — and
this means *any* Model in the M1 sense, not only the algorithmic
ones — can satisfy the consolidated AGI definition (Schlereth ICB I
§2.3, compatible with OpenAI / DeepMind / IBM / Legg-Hutter /
Goertzel / Anthropic working definitions). The thesis is carried as
an explicit `Prop` hypothesis, not an axiom. Both direct and
contrapositive forms are proved. M9 abstracts from the strict
algorithmic specification (implementable, halting, ε=0) which lives
in M8, and proves the broader capacity-level claim instead.

**Stage 3 — Category-theoretic via functorial asymmetry
(`AGI_impossible_functorial` in M10).**
Under the Frame-Jump Thesis, no algorithmic frame is class-based AGI:
there exists at least one required frame-class in functorial
asymmetry to every algorithmic frame. The thesis is carried as an
explicit `Prop` hypothesis, with Newton → Einstein as the canonical
historical existence witness. The class-based AGI definition
(coverage of required frame-classes, not coverage of human-relevant
problems) dissolves the strawman attack on quantitative coverage:
the demand is categorical accessibility, falsified by a single
inaccessible class.

**Stage 4 — Threshold-diagonalisation under Pareto-dominance
(`AGI_majority_impossible_under_pareto_dominance` in M11).**
Under the Pareto-dominance thesis (the failure regime carries more
than half of human-relevant consequential weight at every realistic
capacity), no Model achieves AGI at any threshold θ ≥ 1/2. The proof
is a diagonalisation: AGI-θ-possibility translates directly into a
constraint on the world's consequentiality distribution (the failure
regime must carry at most 1 − θ of human-relevant consequential
weight). The dominance thesis empirically rejects this constraint
for θ ≥ 1/2. One opaque parameter (`consequential_share`) plus one
operational axiom (`failure_solved_partition`); no full
measure-theoretic apparatus. Contrapositive form: AGI at threshold
θ ≥ 1/2 requires a non-heavy-tail world.

The four stages share the same conclusion through four different
premise sets and four different modalities. A reviewer rejecting one
route still has to engage the others.

---

## Critical fix history (chronological)

1. **Original `rice_theorem` was unsound** combined with stdlib
   `Classical_Prop.classic` and `sig_not_dec`. Fixed by introducing an
   opaque `Implementable` predicate.

2. **`chaitin_self_blindness` had the same unsoundness.** Fixed in
   parallel with its own `Implementable` predicate in M5.

3. **Module 4 had a load-bearing bridge axiom
   `missing_aspect_alpha_equals_one`** that was the most contestable
   piece. Removed; replaced by `capacity_breaks_before_boundary` and
   `every_model_has_failure_regime`, using only the trivial
   `shannon_capacity_pos`.

4. **`alg_nontrivial` was a content-free passthrough hypothesis**
   in `icb_baseline`, `apply_frame_inadequate`, `adequate_is_nontrivial`,
   `frame_adequacy_undecidable`. Dropped.

5. **Convergence.v had a misleading `convergence_identity` theorem**
   plus the second curve, phi machinery, and Rosetta-attribution markers.
   Trimmed to the impossibility-side capstone.

6. **`OntologicalOrthogonality.v` added** as a new module formalizing
   ICB III §5 + ICB II §7.1.4.

7. **Module 5 unified with M1.** Old hybrid axiom split into
   `foundational_asymmetry` + pure pigeonhole side condition
   `kolmogorov_complexity_unbounded`.

8. **Trilemma exhaustiveness as a derived theorem.** Added
   `exits_exhaustive_param` and `exitmode_satisfies_premises`.

9. **Three dead axioms dropped** (audit pass, this round): `model_coherence`,
   `manifestation_coherence`, `loss_nonneg`. None of them were referenced
   by any theorem in the audit. The framework's claim now follows from 7
   axioms, not 10.

10. **Sharpened conservation law** added to InferenceTrilemma:
    `halting_implies_pays_param` — under halting, δ + ε = 1 strictly.
    Plus `halting_exits_pay`. ICB IV §6.2.

11. **RiceQuestion.v added** as a composition module. Lifts the
    M3 ↔ Trilemma connection from commentary to a theorem.
    `rice_question_two_resolutions`. ICB IV §5.3.

12. **Module 7 (AlgorithmicClosure) added.** ICB IV §7: ε = 0 is
    constitutive of "algorithm". One new axiom (`church_turing`,
    classified as imported textbook). One new parameter
    (`ImplementableSystem`). Three theorems including the §7.3
    random-generator rebuttal.

13. **Module 8 (AGICorollary) added.** The headline `AGI_impossible`
    plus two strengthening theorems linking back to M3 (Rice) and M4
    (Shannon).

14. **Module 9 (AGI_general) added.** The empirical bridge with the
    Pareto-μ thesis as named hypothesis. Schlereth ICB I §2.3 AGI
    definition; OpenAI/DeepMind/IBM/Legg-Hutter/Goertzel/Anthropic
    documented as specializations.

15. **Annotation pass (this round).** Every axiom and parameter across
    all modules now carries a `(* AXIOM CLASS: ... *)` or
    `(* PARAMETER CLASS: ... *)` header in source, so the audit trail is
    integral, not paratextual.

16. **German-to-English translation pass (this round).** All comments
    that were in German (M1 header, M3 comments) translated. The codebase
    is now consistent in English.

17. **M1 reparation: pseudo-model closure (post-review fix).** Reviewer
    pointed out that the pre-reparation `Model` record was too permissive
    — it allowed constructions like `mkModel m (fun _ => True)`, which
    semantically collapse the model/modeled distinction (the "model"
    claims to contain everything, including its own incompleteness). User
    diagnosis: such constructs are not models at all in the Spencer-Brown
    sense — they fail to draw the inside/outside distinction that
    constitutes modeling. Repair: the asymmetry moved into the Model
    record itself as a constructor obligation `has_outside`. Consequence:
    `mkModel m (fun _ => True)` no longer typechecks (no proof term for
    the obligation exists), so pseudo-models are syntactically excluded.
    `foundational_asymmetry` becomes a Theorem (unpacking the
    constructor); the substantive ICB commitment moves to the axiom
    `frame_asymmetry` on the M2 level, which gives `frame_as_model` its
    outside-witness on construction.

18. **M2 reparation: parallel pseudo-domain closure (post-review fix).**
    User asked whether the inheritance gap closed at M1 was repeated
    elsewhere. Systematic audit revealed that AlgDomain was the
    parallel case: a record with no asymmetry obligation, allowing
    `mkAlgDomain m gt (fun _ _ => False)` — a "domain" where nothing
    manifests. Such a domain made `frame_asymmetry` (then an axiom)
    mathematically false in its instance, leading to inconsistency.
    The repair is symmetric to M1: `alg_asymmetry` moved into the
    AlgDomain record as a constructor obligation. Pseudo-domains are
    now syntactically not constructible. `frame_asymmetry` becomes a
    Theorem, derived by specialising the constructor obligation to
    the contains_aspect form. Net axiom count drops from 8 to 7. The
    framework's substantive ontological commitment now lives entirely
    in constructor obligations (M1 has_outside and M2 alg_asymmetry),
    with no remaining axiom carrying it. The Spencer-Brown discipline
    is propagated from M1 to M2 by parallel constructor patterns.

19. **Final polish pass (post-review): three small refinements.**
    External reviewer flagged three further pressure points after the
    M2 reparation. All three addressed in this pass:
    (a) `algorithmic_closure_axiom` previously bundled two epistemic
        claims (Church-Turing import + framework operationalisation).
        Split into two separate axioms `church_turing_identification`
        and `algorithmic_epsilon_closure`, with the composed claim
        derived as a theorem. Audit-trail granularity improved at the
        cost of one extra named axiom (8 instead of 7). The substantive
        attack surface — the framework operationalisation that ties
        Turing-realisability to epsilon = 0 — is now exposed
        separately from the textbook import.
    (b) `three_unities_at_algorithmic_form` renamed to
        `algorithmic_form_unit_identities`. The earlier name suggested
        structural identity; the body proves only the algebraic
        surface (three quantities each equal 1 at the deformation
        point). The structural-identity claim awaits Volume 2.
    (c) Orphan compiled artifacts cleaned up (AGI_OpenAI.vo from a
        deleted module; InconsistencyTest.vo and CriticTestPostRepair
        from one-shot stress tests).

20. **Consistency witness added (Consistency.v).** Closes the two
    remaining structural objections: joint axiom consistency and
    non-vacuous Implementable-guards. Concrete instantiations:
    `Modeled_C, Aspect_C, Data_C, Answer_C := nat`,
    `Intermediate_C := unit` (forces every Frame to be constant),
    unbounded `loss_C` (drives the alg_asymmetry witness datum at any
    tolerance). All eight axiom-shaped statements proved as lemmas
    over the concrete instantiations. Three Implementable predicates
    explicitly inhabited by the constant-true decider / constant-true
    aspect-decider / (1, 0) signature. Master observation in Section V
    of Consistency.v. `Print Assumptions` over the witness lemmas
    shows only Coq-stdlib classical real-axioms (or `Closed under the
    global context` for purely constructive ones), confirming non-
    circularity: the witnesses do not consume the framework's own
    axioms. Open Item #3 (Witness model construction) thereby closed.

21. **Module 10 (FunctorialAsymmetry) added.** Category-theoretic
    formulation of frame transcendence per ICB II §8 / ICB III Def 4.
    Minimal Records-based category-theoretic apparatus (Category,
    Functor) plus the asymmetry-defining proposition. Headline
    theorem `AGI_impossible_functorial`: under the Frame-Jump Thesis,
    no algorithmic frame is class-based AGI. The class-based AGI
    definition (`AGI_class_based`) dissolves the strawman attack on
    quantitative coverage: AGI requires categorical accessibility of
    all required frame-classes, falsified by a single inaccessible
    class. Newton → Einstein as canonical historical existence
    witness for the Frame-Jump Thesis. The thesis is carried as
    explicit `Prop` hypothesis, not axiom — same audit-trail
    discipline as pareto_mu_thesis in M9. `Print Assumptions` over
    `AGI_impossible_functorial` shows only the two opaque parameters
    (`algorithmic_frame`, `required_for_human_domain`); no framework
    axioms consumed.

22. **Three falsification conditions documented in All.v.** Following
    Popper, the philosophical reading of the audit trail is made
    explicit at the end of All.v: (F1) mathematics falsification —
    the imported textbook results (Rice, Chaitin, Shannon-Fano,
    Kolmogorov, Cantor, Church-Turing) are false or inapplicable to
    algorithmic systems; (F2) empirical falsification — the world is
    gaussian, not heavy-tailed, in consequentiality distribution; (F3)
    existence-witness falsification — a documented case of an
    algorithmic system that has autonomously transcended its frame.
    The three conditions are conjunctively falsifying: any one
    suffices to bring down the theory. This makes the framework
    scientifically falsifiable in the Popperian sense, with three
    independent test routes on different epistemic terrain.

23. **Quantifier-order correction in Frame-Jump Thesis (M10).** The
    `frame_jump_thesis` was changed from ∃∀ (there exists a single
    F_target asymmetric to all F_alg) to ∀∃ (for every F_alg there
    exists a relevant F_target asymmetric to it). Logically weaker
    but sufficient for AGI-impossibility. The
    historical witnesses (Newton -> Einstein -> Quantum) supply
    exactly the ∀∃-form: not the same target for every frame, but
    for each frame some target.

24. **Frame-relational alpha and statistics-information identity
    documented in M4 (InformationPath).** Extended commentary makes
    explicit that alpha(F,D) is a function of frame and data, not a
    property of the world. The inequality alpha <= 1 is the formal
    identity of frame-inadequacy; heavy tails are its statistical
    signature, not an additional empirical assumption. Plus: Taleb's
    data-volume scaling N ~ 1/epsilon^(alpha/(alpha-1)) and Shannon's
    entropy H = 1/(alpha-1) are the same quantity in two vocabularies
    (observation count vs. bit budget). Identity, not analogy.

25. **Two-stage architecture documented as header block in All.v.**
    Stage 1 (analytic, four converging vocabularies) and Stage 2
    (empirical, named hypotheses with historical witnesses) made
    explicit at the top of All.v. Reviewer rejecting one stage still
    has to engage the other; the two stages are independent
    argumentative routes to the same conclusion.

26. **Two-route-inside-Stage-1 documented as separate block in All.v
    (post-review fix).** Following an external reviewer pointing out
    that Stage 1 itself decomposes into two structurally distinct
    closure mechanisms — Route A (open-world asymmetry, M2) and
    Route B (reflexive formal closure, M3 and M5) — the two routes
    are now exposed explicitly. Route A breaks closure from outside
    (world exceeds frame), Route B breaks closure from inside (self-
    reference exceeds system). Independence ensures that no system
    relevant for AGI escapes both routes: if a system is in the
    real world it falls under Route A, if it is sufficiently
    expressive for self-reference it falls under Route B, and AGI
    candidates are by construction both.

27. **Scope note added to M2 (post-review fix).** External reviewer
    flagged that the name `AlgDomain` invites a misreading as
    "arbitrary computational task". The constructor obligation
    `alg_asymmetry` is then read as too strong (chess as alleged
    counterexample). Repair: an explicit SCOPE NOTE in
    AlgorithmicSpecialization.v clarifies that AlgDomain denotes
    real-world embedded consequential domains, not closed task
    specifications. Closed tasks (pure chess as rule system,
    benchmark classification, database lookup) are obtained by
    bracketing away the open real-world embedding — they are
    abstractions, not counterexamples. The framework's intended
    object is the unbracketed real-world situation an autonomous
    system would actually face.

28. **Theorem rename: no_autonomous_self_diagnosis →
    no_uniform_adequacy_decider (post-review fix).** External
    reviewer pointed out a name-body mismatch: the theorem name
    promised an introspective self-diagnosis result, while the body
    proves uniform Rice-undecidability over arbitrary `Data ->
    Answer` functions. The fully explicit self-diagnosis result
    requires a program-code layer (Open Item #5) that V1 does not
    contain. Repair: the theorem is renamed to reflect what its body
    actually proves; the self-diagnosis reading is preserved as the
    intended philosophical interpretation, with a scope comment that
    points to the V2 program-code formalisation. Body,
    proof, and audit trail are unchanged. Same audit-discipline
    move as the earlier renaming of `three_unities_at_algorithmic_
    form` to `algorithmic_form_unit_identities`: name aligned with
    body, intended stronger reading deferred and named as such.

29. **M9 commentary repaired (post-review fix).** External reviewer
    flagged a similar name-body mismatch in the header commentary of
    `AGI_general.v`: the comment claimed that the four AGI criteria
    "algorithmic + autonomous + comprehensive + competent" were
    encoded in `omega : Model`, but the `Model` record contains only
    `modeled`, `contains`, and `has_outside`. The strict algorithmic
    specifications (implementable, halting, epsilon = 0, no oracle
    access) live in M8 via `ImplementableSystem`, not in M9. Repair:
    the header commentary is reframed to acknowledge that M9 proves
    a broader capacity-level claim — no finite-capacity Model,
    algorithmic or otherwise, can satisfy universal human-relevant
    coverage under Pareto-mu. The strict algorithmic-AGI claim is
    explicitly attributed to M8. M9's particular contribution is the
    capacity-level statement: it strengthens the framework along a
    different axis than M8 (every finite-capacity Model, not just the
    algorithmic ones), and it is the route through which the
    empirical Pareto-mu thesis enters the framework most directly.
    Definition `AGI_general`, theorem `AGI_general_impossible`,
    proof, and audit trail are unchanged.

30. **Module 11 (ConsequentialThreshold) added (post-review fix).**
    External reviewer flagged a quantifier-discipline issue in the
    M9 commentary: the existence-form `pareto_mu_thesis` is
    sufficient against universal coverage but does not by itself
    defeat aggregate or majority readings of AGI. A single failure-
    regime alpha proves "not all" but not "less than half".
    Repair via the Schlereth-diagonalisation: AGI-θ possibility is
    converted into a constraint on the world's consequentiality
    distribution. M11 introduces one opaque parameter
    (`consequential_share`) and one operational axiom
    (`failure_solved_partition`) to support the diagonalisation
    theorem `AGI_threshold_requires_distribution` (AGI-θ implies
    failure regime carries at most 1−θ of human-relevant
    consequential weight). The dominance-form
    `pareto_dominance_thesis` (ICB II §9.2/9.3 as named hypothesis,
    not axiom) defeats AGI-θ for θ ≥ 1/2. Contrapositive form:
    AGI at threshold θ ≥ 1/2 requires a non-heavy-tail world.
    M9 commentary updated to reference M11 for the threshold reading;
    the two modules cover complementary readings (universal vs.
    threshold). Full measure-theoretic apparatus deliberately not
    introduced; would belong to V2 / CSI_Architecture.

31. **Terminology and contrapositive emphasis (post-review fix).**
    External reviewer flagged a terminological trap: the phrase
    "subexponential" in our commentary, which in probability theory
    denotes a HEAVY-TAIL class (class S in the Embrechts-Goldie-
    Veraverbeke sense — Pareto, log-normal, Weibull with shape below
    1) — the OPPOSITE of what the anti-AGI world requires. Repair:
    every occurrence of "subexponential" replaced by "light-tailed",
    "exponentially bounded", or the geometric phrasing "uniformly
    bounded away from the Pareto boundary alpha = 1". A terminological
    note added to M11 and to F2 in All.v explains the deliberate
    avoidance. The F2 falsification condition itself was reformulated:
    instead of "the world is gaussian", the precise locus is "the
    AGI-relevant consequential domains are uniformly light-tailed";
    a reviewer pointing to gaussian regimes elsewhere in the world
    does not falsify F2. Plus a CONTRAPOSITIVE / DIAGONAL READING
    block was added to M11 making the diagonalisation move explicit:
    GTAC does not dogmatically claim AGI is impossible no matter
    what; it claims that for AGI to be possible, the AGI-relevant
    domains would have to take a very specific structural form
    (light-tailed, uniformly bounded away from alpha = 1), and the
    empirical claim is that the real world's AGI-relevant domains
    do not have this form. The argument turns from proclamation
    into diagnostic test.

---

## Open items (in priority order)

### Volume 2 / CSI (deferred per the Kantian split)

1. **`CSI_Architecture.v`** — the constructive sequel.
   Second curve α(H−1) = 1, intersection at φ, three independent
   stability arguments, CSI definition. ICB IV §9–§11.

2. **Strengthened `algorithmic_form_unit_identities`** — formalize
   ICB IV §3.5's normal-form derivation that generates both curves
   from K=1 with the conservation law. Lives in CSI_Architecture.v.

### Volume 1 robustness (optional)

3. **Shannon-Pareto formal limit.** Currently the algebraic identity
   is in Coq; the limit `lim (α-1)·h(α) = 1` is in commentary. Formal
   proof would require Coquelicot. Optional.

4. **Module-Type / Functor refactor.** Currently the consistency
   witness is a parallel concrete development (Consistency.v with
   `_C`-suffixed mirrors of every parameter and record). A full
   Module-Type refactor would let the witness be applied as a literal
   instantiation of the framework itself. Strictly more rigorous, but
   the current parallel demonstration carries the same epistemic
   value. Deferred to V2 / publish-time.

5. **Explicit program-code layer for Route B (reflexive formal
   closure).** Currently Rice (M3) and Chaitin (M5) are stated over
   Coq function spaces with the Implementable predicate as guard.
   This carries the self-reference content correctly via the imported
   theorems but does not make the encoding of frame-as-program
   syntactically explicit. A reviewer-friendlier form would introduce
   a separate `Program` type plus a `denotes : Program -> Data ->
   Answer` interpretation function and a `code_of_frame : Frame ->
   Program` encoding, then state Rice over program codes directly.
   This would make "strong enough to make statements about itself"
   visible at the source level. Deferred to V2 / CSI_Architecture
   because Volume 2 introduces compositional architectures where the
   program-code layer becomes load-bearing; in Volume 1 the
   Implementable-guard plus audit trail carries the argument.

6. **Author's commentary pass.** All commentary blocks in the Coq
   modules were drafted by the AI implementation assistant following
   the author's directions and thinking, under editorial control and
   direction. A separate pass through every commentary block — to
   confirm that the author's voice and intended emphasis are present
   throughout, and to correct any places where the drafted text
   diverges from the author's intent — is reserved for the
   pre-publication phase. The structural content (definitions,
   theorems, proofs, audit trail) is final; the commentary is
   editorially open until the author's voice-pass is complete.

### CRITICAL — must be repaired before public release

7. **M10 Functor record is too weak; FunctorialAsymmetry vacuously
   unsatisfiable.** External reviewer (round 8, 2026-04-29) identified
   that the Functor record in `FunctorialAsymmetry.v` admits a
   constant-Functor construction:

   ```coq
   Definition const_functor (C D : Category) (d : obj D) : Functor C D :=
     mkFunctor C D (fun _ => d) (fun _ _ _ => id_morph D d).
   ```

   Direct Coq experiment confirms: this term type-checks, and the
   theorem `forall (F1 F2 : Category) (d : obj F2), ~ FunctorialAsymmetry
   F1 F2` is provable with the const_functor witness. Consequence:
   `frame_jump_thesis` is unsatisfiable for non-empty target frames,
   and `AGI_impossible_functorial` is vacuously valid (the proof
   carries because its hypothesis is unsatisfiable, by ex falso
   quodlibet). The Coq compiles cleanly; `Print Assumptions` shows no
   extra axioms; the formal apparatus does not encode the philosophical
   claim of frame transcendence.

   **Repair plan (recommended approach: 1 + 3 combined):**

   (a) **Strengthen the Functor record** by adding faithfulness as a
   constructor obligation:

   ```coq
   Record Functor (C D : Category) : Type := mkFunctor {
     obj_map : obj C -> obj D;
     hom_map : forall a b : obj C, hom C a b -> hom D (obj_map a) (obj_map b);
     hom_faithful : forall a b (m1 m2 : hom C a b),
                      hom_map a b m1 = hom_map a b m2 -> m1 = m2
   }.
   ```

   This blocks the const_functor (its hom_map collapses all morphisms
   to id_d, so distinct C-morphisms map to the same D-morphism, hence
   not faithful — provided the source has at least two distinct
   morphisms in some hom-set). May want to also add fullness or a
   non-degeneracy condition; faithful alone is trivially satisfied for
   single-object thin categories, so reviewer warned this still admits
   degenerate cases.

   (b) **Adjust the proofs of `algorithmic_inaccessibility` and
   `AGI_impossible_functorial`** to handle the new Faithful field.
   Should be minor — the proofs do not destruct functors, they just
   exist/eliminate them.

   (c) **Add a concrete asymmetric pair to `Consistency.v`** —
   construct two small categories C1, C2 with at least two distinct
   morphisms in C1 such that no faithful Functor C1 → C2 exists, and
   prove `FunctorialAsymmetry C1 C2`. This demonstrates that the
   strengthened definition is satisfiable and not merely shifted into
   a different vacuous regime.

   (d) **Update HANDOVER fix-history #32** to document the repair.

   **Estimated effort:** 1–2 hours of careful Coq work in a fresh
   session. The author voice-pass and the M11 architecture do not
   depend on this — they remain final. M8 (structural-analytic) and
   M9 (capacity-level) and M11 (threshold-diagonalisation) remain
   live AGI-impossibility pathways. Only M10's pathway is currently
   hollow.

   **Why a fresh session is recommended:** the current author session
   is very long (nine release-candidate iterations, extensive edits
   across many files). Coq proof adjustment requires precision; a
   fresh session reduces the risk of context-loss errors. The
   structural content of this open item is fully captured here so
   that the next session has the complete diagnostic plus repair
   plan.

   **Independent reviewer's caveat:** the reviewer noted that
   `algorithmic_frame` and `required_for_human_domain` are opaque
   predicates and could in principle carry implicit structural
   conditions that exclude the const_functor construction. Direct
   experiment shows they do not — the proof of
   `~ FunctorialAsymmetry F1 F2` goes through without invoking either
   predicate. The repair must come from the Functor record itself,
   not from constraints on the parameters.

### Out of scope for the formal artifact

5. **Empirical Pareto-μ thesis defense.** Lives in ICB I-III prose +
   heavy-tail statistics literature (Taleb 2020, Resnick 2007). The
   Coq carries it as a named `Prop` hypothesis, not an axiom — the
   defense is in the surrounding papers.

---

## Things to remember about the user

- **Max M. Schlereth** — researcher, ICB/CSI theory author
- Visual/geometric thinker, prefers concrete geometric pictures
- Critical, rejects sycophancy — wants direct pushback when warranted
- Working in German often, but explicitly requested **English for new
  content** in the Coq files; translation pass complete
- Wants clear plain-language explanations alongside the math
- Uses other AIs as critics in parallel — pushbacks come back; respond
  substantively, not defensively
- Has a measured politeness preference — neither cold nor effusive
- Currently using Coq 8.18 on macOS; CoqIDE for interactive review

---

## Things to remember about the framework

- **Volume 1 / Volume 2 split is Kantian.** *Pars destruens*
  (impossibility) and *pars construens* (CSI) are deliberately
  separated. The first Critique (Volume 1) does not need the
  constructive proposal to make its case. Bundling them would create
  the wrong dependency direction.

- **Three Levels architecture (per Rosetta 1.3):**
  - Level 1: tautological algebra — fully Coq-able
  - Level 2: theorem-given necessity (Rice, Shannon, Kolmogorov,
    Church-Turing + structural premises) — Coq-able with imported
    axioms
  - Level 3: empirical claims (Pareto-μ thesis, real-world α values)
    — NOT Coq-able as axioms, but stateable as named hypotheses
    that consuming theorems carry explicitly. Module 9 demonstrates
    the pattern.

- **The Implementable filter (M3, M5, M7) — what it actually does.**
  Coq with classical logic lives in the broader world of mathematical
  functions, of which the Turing-realisable (algorithmic) functions
  are a strict subset. Rice, Chaitin, and Church-Turing are all
  statements about the algorithmic class only. Naïvely axiomatising
  them over arbitrary Coq functions would be inconsistent — classical
  constructions like `sig_not_dec` yield Coq functions deciding any
  proposition, but these are not Turing-realisable. The Implementable
  predicate filters Coq functions down to the algorithmic class so
  that the imported theorems read correctly. It is not a defensive
  workaround for a Coq quirk; it is precise bookkeeping about which
  function class the imported theorems are about. Our Coq decider-
  form theorems (frame_adequacy_undecidable, chaitin_self_blindness)
  follow as the weaker decider-consequences of Rice's and Chaitin's
  provability statements via the inclusion *algorithmic decidability ⊆
  provability*.

- **Standalone requirement:** the Coq files stand on their own without
  needing the Rosetta or ICB papers in hand. The annotation pass made
  this explicit at the source level.

- **Ontological Orthogonality, not "P = 0".** Frame-transcendent events
  are not low-probability under the system's distribution; they lie
  outside the σ-algebra entirely. Per ICB III §5.

- **alpha = 1 + S/N (signal-to-noise)** is the operational
  identification that lets Shannon-Hartley apply.

- **The AGI corollary has two routes:** a structural one
  (`AGI_impossible`, M8) that depends on `church_turing` and the
  Trilemma, and an empirical one (`AGI_general_impossible`, M9) that
  depends on `shannon_capacity_pos` plus the Pareto-μ hypothesis.
  Both arrive at the same conclusion through different premise sets.

---

## Files in `~/COQ/GTAC/`

Files in dependency order (matches `_CoqProject`):

1. `FoundationalAsymmetry.v` — Module 1
2. `AlgorithmicSpecialization.v` — Module 2
3. `OntologicalOrthogonality.v` — helper
4. `ComputabilityPath.v` — Module 3
5. `InformationPath.v` — Module 4
6. `ComplexityPath.v` — Module 5
7. `ShannonPareto.v` — helper
8. `InferenceTrilemma.v` — helper (now includes ICB IV §6.2 sharpening)
9. `RiceQuestion.v` — helper (ICB IV §5.3)
10. `Convergence.v` — Module 6
11. `AlgorithmicClosure.v` — Module 7 (ICB IV §7)
12. `AGICorollary.v` — Module 8 (structural AGI impossibility)
13. `AGI_general.v` — Module 9 (capacity-level AGI impossibility, universal coverage)
14. `FunctorialAsymmetry.v` — Module 10 (category-theoretic AGI impossibility)
15. `ConsequentialThreshold.v` — Module 11 (threshold-diagonalisation under Pareto-dominance)
16. `Consistency.v` — consistency witness (joint axiom satisfiability + Implementable inhabitation)
17. `All.v` — audit master + three falsification conditions (philosophical reading)

Plus:
- `_CoqProject` — declares load path and file order
- `Makefile` — auto-generated via `coq_makefile -f _CoqProject -o Makefile`
- `HANDOVER.md` — this file

---

## Build state

- Coq 8.18 on macOS (Darwin 24.6.0)
- All 17 modules compile in ~3 seconds via `make`
- No errors, no warnings
- `coq_makefile -f _CoqProject -o Makefile` regenerates the Makefile
  if `_CoqProject` changes
