# GTAC — General Theory of Algorithmic Cognition

Coq formalization of the impossibility argument for autonomous algorithmic AGI.

**Author:** M. M. Schlereth
**Status:** Volume 1 (*pars destruens*) structurally complete. Under review.
**Coq version:** 8.18

---

## What this is

A proof-assistant-checked dependency map showing that, once the model/manifestation asymmetry and the imported computability/information assumptions are accepted, the central claim follows coherently:

> Autonomous algorithmic general intelligence is structurally impossible.

This is **not** a proof that the world must obey GTAC. It is a proof that the framework is internally coherent and that, given its premises, the impossibility result is a theorem with an explicit, auditable dependency tree.

The constructive sequel — Compositional Superior Intelligence (CSI) — is reserved for Volume 2 (*pars construens*) and is not included here.

---

## Quick start

```bash
git clone <this-repo>
cd gtac
make
```

Builds all 15 modules and runs the audit pass (`Print Assumptions` for every main theorem) in approximately 3 seconds. Output shows the named-axiom dependency of every headline result.

For interactive review, open any `.v` file in CoqIDE. For the full audit in one buffer, open `All.v` and step to the end.

---

## Headline result

[`AGI_impossible`](AGICorollary.v) — no implementable halting system in the discrete-conserved regime simultaneously satisfies Openness. Five-line proof composing Modules 7 (Algorithmic Closure), the Inference Trilemma, and the framework's Openness operationalisation.

The empirical bridge to real-world AGI definitions (OpenAI, DeepMind, IBM, Legg-Hutter, Goertzel, Anthropic) is in [`AGI_general`](AGI_general.v) via the explicitly-named Pareto-μ thesis (carried as a hypothesis, not an axiom).

---

## What makes this a serious artifact

- **Eight named axioms**, every one classified by epistemic status (definitional, imported textbook, framework operationalisation, trivial side condition).
- **Constructor-obligation discipline** (Spencer-Brown): the substantive ontological commitments live in the type system, not in axioms. Pseudo-models that collapse the model/modeled distinction are syntactically not constructible.
- **Audit trail integral**, not paratextual: every axiom and parameter carries an in-source `(* AXIOM CLASS: ... *)` or `(* PARAMETER CLASS: ... *)` header.
- **Implementable-guarded** Rice, Chaitin, and Church-Turing imports — precise bookkeeping about the algorithmic-vs-classical-mathematical-functions distinction in Coq.
- **Consistency witness** ([`Consistency.v`](Consistency.v)) demonstrates joint axiom satisfiability and Implementable inhabitation in a concrete model. Closes the "vacuously trivial" objection on negative theorems.

See [`HANDOVER.md`](HANDOVER.md) for the full architecture, axiom inventory, and fix history.

---

## Citation

DOI: *to be assigned upon Volume 1 release.*

Provisional citation:

```
Schlereth, M. M. (2026). GTAC — General Theory of Algorithmic Cognition,
Coq formalization (Volume 1). [DOI to be assigned]
```

---

## License

*To be selected before public release. Provisional plan: MIT for the Coq source, CC-BY 4.0 for the accompanying ICB/CSI prose.*

---

## Acknowledgements

This Coq formalization was developed in collaboration with AI systems, in clearly distinguished roles.

**Concepts, theory, and architecture.** All original conceptual frameworks, theorems, and structural arguments are the sole intellectual responsibility of the author. The Infinite Choice Barrier, the Functorial Asymmetry treatment of frame transcendence, the Schlereth diagonalisation that converts AGI-θ-possibility into a constraint on the world's consequentiality distribution, the four-stage AGI-impossibility architecture, the falsification conditions, and the methodological discipline of constructor obligations and four converging vocabularies of one structural fact are the author's contributions.

**Coq implementation.** The formal Coq encoding was carried out interactively with Anthropic Claude (via Claude Code) as implementation assistant. Theorem statements, definitions, and proof strategies were authored by the human researcher; the assistant translated them into Coq syntax, suggested proof tactics, identified compile-time issues, and drafted commentary blocks following the author's directions and thinking, under the author's editorial control and direction throughout.

**Adversarial review.** Multiple revisions of the formalization were red-teamed against OpenAI GPT and Google Gemini in their roles as critical reviewers. Their feedback identified terminological traps (e.g., the „subexponential" pitfall), name–body mismatches (e.g., the renaming from `no_autonomous_self_diagnosis` to `no_uniform_adequacy_decider`), scope ambiguities (e.g., the `AlgDomain` scope note), and quantifier-discipline gaps (which led to the threshold-diagonalisation module M11). Each reviewer point was evaluated and either incorporated, deferred to Volume 2, or rejected, on the author's judgment.

**Performative evidence.** As noted in Schlereth (2025) ICB III, Appendix C, the structural limitations exhibited by these AI systems during the dialectical and review process themselves provide performative evidence of the Infinite Choice Barrier the formalization aims to make precise.

All final structural decisions, conceptual commitments, and the integrity of the impossibility argument remain the sole responsibility of the author.

---

## Companion papers

- ICB I — III: prose presentation of the framework
- ICB IV: the algorithmic boundary and the CSI architecture (Volume 2 source)
- Rosetta 1.3: cross-framework attribution and three-levels methodology

The Coq files are designed to be standalone — they do not require the companion papers to verify; the audit-trail annotations make every substantive commitment visible at the source level.
