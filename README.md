# Prolegomena to a Theory of Algorithmic Cognition · I

### *Pars destruens: The Infinite Choice Barrier in Full Coq*

Coq formalisation of the impossibility argument for autonomous algorithmic AGI.

**Author:** M. M. Schlereth
**Status:** Volume 1 (*pars destruens*) — **v1.0 release-ready** (rc17 deposit-ready).
**Coq version:** 8.18

---

## What this is

A proof-assistant-checked dependency map showing that, once the model/manifestation asymmetry and the imported computability/information assumptions are accepted, the central claim follows coherently:

> Autonomous algorithmic general intelligence is structurally impossible.

This is **not** a proof that the world must obey PTAC. It is a proof that the framework is internally coherent and that, given its premises, the impossibility result is a theorem with an explicit, auditable dependency tree.

The constructive sequel — Compositional Superior Intelligence (CSI) — is reserved for Volume 2 (*pars construens*) and is not included here.

---

## Quick start

```bash
git clone <this-repo>
cd PTAC
make
```

Builds all 22 main modules (M0–M16 plus the named sub-modules OntologicalOrthogonality, ShannonPareto, InferenceTrilemma, RiceQuestion) plus Witness_Consistency + `All.v`, and runs the audit pass (96 `Print Assumptions` invocations covering every main theorem and every Consistency-witness lemma) in approximately 30 seconds on a clean build. Output shows the named-axiom dependency of every headline result.

For interactive review, open any `.v` file in CoqIDE. For the full audit in one buffer, open `All.v` and step to the end.

---

## Headline results

**Stage 1 — Six AGI-impossibility theorems with disjoint axiom-footprints:**

- [`AGI_impossible_via_computability`](M03_ComputabilityPath.v) (only M0)
- [`AGI_impossible_via_rice`](M03_ComputabilityPath.v) (M0 + Rice axiom)
- [`AGI_impossible_via_shannon`](M04_InformationPath.v) (M0 + Shannon)
- [`AGI_impossible_via_kolmogorov`](M05_ComplexityPath.v) (M0 + Kolmogorov)
- [`AGI_impossible`](M08_AGICorollary.v) (parametric, M0-free, via Trilemma + Closure)
- [`AGI_impossible_functorial`](M10_FunctorialAsymmetry.v) (categorical bracket)

**Triangulation convergence (M16, new in rc16):** [`godel_asymptote`](M16_GodelAsymptote.v) and [`icb_simultaneous_failure`](M16_GodelAsymptote.v) express the convergence at α=1 as Coq theorems — Shannon-divergence, Kolmogorov-pigeonhole, Chaitin-self-blindness, and Rice-undecidability are simultaneously active at every model. [`icb_full`](M16_GodelAsymptote.v) is the PDF-II Theorem 10.1 corollary under Pareto-dominance.

**Stage 2 — Empirical bridge** to real-world AGI definitions (OpenAI, DeepMind, IBM, Legg-Hutter, Goertzel, Anthropic) is in [`M09_AGI_general`](M09_AGI_general.v), [`M11_ConsequentialThreshold`](M11_ConsequentialThreshold.v), and [`M10_FunctorialAsymmetry`](M10_FunctorialAsymmetry.v) via three explicitly-named Prop-hypotheses (carried as hypotheses, not axioms): `pareto_mu_thesis`, `pareto_dominance_thesis`, `frame_jump_thesis`.

---

## What makes this a serious artifact

The audit trail is integral, not paratextual: every axiom and parameter carries an in-source `(* AXIOM CLASS: ... *)` or `(* PARAMETER CLASS: ... *)` header, and `Print Assumptions` is run on every main theorem. The framework's underlying ontological setting (M0, with M2 as its algorithmic specialisation) is encoded as a constructor obligation in the type system rather than as an `Axiom` declaration — following Spencer-Brown's *Laws of Form*: the distinction (model / modelled) is not stipulated as a postulate but built into the form in which the system constitutes itself. Pseudo-models that collapse the model/modelled distinction are syntactically not constructible. The Rice, Chaitin, and Church-Turing imports are `Implementable`-guarded for precise bookkeeping about the algorithmic-vs-classical-mathematical-functions distinction. A [`Witness_Consistency.v`](Witness_Consistency.v) witness establishes joint axiom satisfiability and `Implementable` inhabitation in a concrete model, closing the "vacuously trivial" objection on negative theorems.

See [`COMPANION_PAPER.md`](COMPANION_PAPER.md) §3.2 for the full audit-class taxonomy of the eleven named axioms (plus the underlying ontological setting at M0).

---

## Citation

DOI: *to be assigned upon Volume 1 release.*

Provisional citation:

```
Schlereth, M. M. (2026). Prolegomena to a Theory of Algorithmic Cognition I —
Pars destruens: The Infinite Choice Barrier in Full Coq. [DOI to be assigned]
```

---

## License

Coq source code (`.v` files, build scripts, configuration) — **MIT License** (see [`LICENSE`](LICENSE)).

Prose (`README.md`, `COMPANION_PAPER.md`, `argument-flow.md`, and other Markdown / PDF documents) — **CC-BY 4.0** (see [`LICENSE-PROSE`](LICENSE-PROSE)).

Both licenses permit commercial use; both require attribution.

---

## Acknowledgements

The conceptual framework, theorems, structural arguments, the DIaPR-Diagonalisation in M11 that converts AGI-θ-possibility into a constraint on the world's consequentiality distribution, the falsification conditions, and the constructor-obligation discipline are the author's contributions. The Coq encoding was carried out interactively with Anthropic Claude (via Claude Code) as implementation assistant; multiple revisions were red-teamed against OpenAI GPT and Google Gemini in their roles as adversarial reviewers. Each reviewer point was evaluated and either incorporated, deferred to Volume 2, or rejected, on the author's judgment.

The structural limitations exhibited by AI systems during the dialectical and review process were consistent with the patterns the framework describes; this is recorded as observation, not as formal evidence — a theory is not confirmed by observations that fit it, only falsified by observations that do not. The evidential burden lives in the F0 / F1 / F2 / F3 falsification conditions, not in the review process.

All final structural decisions remain the sole responsibility of the author. See [`COMPANION_PAPER.md`](COMPANION_PAPER.md) §Acknowledgements for the full role-distinction.

---

## Companion papers

- ICB I — III: prose presentation of the framework
- ICB IV: the algorithmic boundary and the CSI architecture (Volume 2 source)

The Coq files are designed to be standalone — they do not require the companion papers to verify; the audit-trail annotations make every commitment visible at the source level.
