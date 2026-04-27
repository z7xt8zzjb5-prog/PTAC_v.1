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
- **Implementable-guarded** Rice, Chaitin, and Church-Turing imports — honest bookkeeping about the algorithmic-vs-classical-mathematical-functions distinction in Coq.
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

## Companion papers

- ICB I — III: prose presentation of the framework
- ICB IV: the algorithmic boundary and the CSI architecture (Volume 2 source)
- Rosetta 1.3: cross-framework attribution and three-levels methodology

The Coq files are designed to be standalone — they do not require the companion papers to verify; the audit-trail annotations make every substantive commitment visible at the source level.
