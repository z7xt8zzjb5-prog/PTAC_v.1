# PTAC — Logical Flow of the Argument

*Volume 1 (pars destruens) · M. M. Schlereth, 2026*

```mermaid
flowchart TD
    classDef found fill:#fef3c7,stroke:#ca8a04,stroke-width:3px,color:#000
    classDef path fill:#dbeafe,stroke:#1e40af,stroke-width:2px,color:#000
    classDef converge fill:#fce7f3,stroke:#be185d,stroke-width:3px,color:#000
    classDef impos fill:#fee2e2,stroke:#b91c1c,stroke-width:2px,color:#000
    classDef concl fill:#111827,stroke:#000,stroke-width:4px,color:#fff
    classDef fals fill:#fef9c3,stroke:#a16207,stroke-width:1px,stroke-dasharray:4,color:#000

    M0["M0 — ONTOLOGICAL MANIFOLD<br/>Model ≠ Modeled<br/><i>(Wittgenstein · Spencer-Brown)</i><br/>underlying ontological setting<br/>(constructor obligation)"]:::found
    M1["M1 — FOUNDATIONAL ASYMMETRY<br/><i>derived from M0</i>"]:::found
    M2["M2 — ALGORITHMIC SPECIALIZATION<br/>Frame ⊊ Real Domain<br/><i>for any tolerance ε &gt; 0</i>"]:::found

    M0 --> M1
    M0 --> M2
    M1 --> M2

    M3["M3 — COMPUTABILITY PATH<br/>━━━━━━━━━━━━<br/><b>RICE 1953</b><br/>Frame-adequacy is undecidable<br/>from inside the system"]:::path
    M4["M4 — INFORMATION PATH<br/>━━━━━━━━━━━━<br/><b>SHANNON · PARETO</b><br/>H = 1/(α−1) diverges at α = 1<br/>reliable inference forbidden"]:::path
    M5["M5 — COMPLEXITY PATH<br/>━━━━━━━━━━━━<br/><b>KOLMOGOROV · CHAITIN</b><br/>aspect-complexity unbounded<br/>against finite frame-capacity"]:::path

    M2 --> M3
    M2 --> M4
    M2 --> M5

    TRIANG["⊕ TRIANGULATION AT α = 1<br/>━━━━━━━━━━━━━━━━━━━━━━━<br/>The three vocabularies converge<br/>on one structural fact:<br/><i>the Empirical Gödel Boundary</i>"]:::converge

    M3 --> TRIANG
    M4 --> TRIANG
    M5 --> TRIANG

    TRI_CLOS["⊕ INFERENCE TRILEMMA + ALGORITHMIC CLOSURE (M7)<br/>━━━━━━━━━━━━━━━━━━━━━━━<br/>The Halting Bit must be paid somewhere:<br/>PayAtInput · PayAtOutput · RefuseToPay<br/><br/>And: ε = 0 is what algorithm <i>means</i><br/><i>(Church-Turing operationalised)</i>"]:::converge

    TRIANG --> TRI_CLOS

    M8["M8 — STRUCTURAL<br/>━━━━━━━━━<br/><b>AGI_impossible</b><br/>analytic core<br/>(no empirical premise;<br/>consumes CT + ρε-closure)"]:::impos
    M9["M9 — CAPACITY-LEVEL<br/>━━━━━━━━━<br/><b>AGI_general_impossible</b>"]:::impos
    M10["M10 — CATEGORICAL<br/>━━━━━━━━━<br/><b>AGI_impossible_functorial</b><br/>(Newton → Einstein)"]:::impos
    M11["M11 — THRESHOLD<br/>━━━━━━━━━<br/><b>AGI_majority_impossible</b><br/>(θ ≥ ½)"]:::impos

    H9["H9 — Pareto-µ thesis<br/><i>(empirical Prop, Level 3)</i>"]:::fals
    H10["H10 — Frame-Jump thesis<br/><i>(empirical Prop, Level 3)</i>"]:::fals
    H11["H11 — Pareto-dominance<br/><i>(empirical Prop, Level 3)</i>"]:::fals

    TRI_CLOS ==> M8
    TRI_CLOS -.context.-> M9
    TRI_CLOS -.context.-> M10
    TRI_CLOS -.context.-> M11
    H9 ==> M9
    H10 ==> M10
    H11 ==> M11

    CONCL["AUTONOMOUS ALGORITHMIC AGI<br/>IS STRUCTURALLY IMPOSSIBLE<br/>━━━━━━━━━━━━━━━━━━━━━━<br/><i>Volume 1 — pars destruens</i>"]:::concl

    M8 ==> CONCL
    M9 ==> CONCL
    M10 ==> CONCL
    M11 ==> CONCL

    F0["F0<br/>model and modelled coincide<br/>(some frame is lossless)"]:::fals
    F1["F1<br/>imported math fails<br/>(Rice / Shannon / Turing)"]:::fals
    F2["F2<br/>AGI-relevant domains<br/>uniformly light-tailed"]:::fals
    F3["F3<br/>autonomous frame<br/>transcendence documented"]:::fals

    CONCL -.falsified if.-> F0
    CONCL -.falsified if.-> F1
    CONCL -.falsified if.-> F2
    CONCL -.falsified if.-> F3
```

## Reading the diagram as a story

1. **Setup** (M0 → M1, M2). The framework starts from M0, the underlying ontological setting in the spirit of Spencer-Brown: the model is not the modelled — the manifold of valid aspects is non-finite, encoded as a constructor obligation in the type system rather than as a stipulated axiom. M1 (foundational asymmetry) is derived from M0 as a theorem; M2 (algorithmic specialisation) is the algorithmic counterpart, asserting that no frame can exhaust a real-world consequential domain at any tolerance.

2. **Three vocabularies branch out** (M3, M4, M5). The same structural fact gets re-stated in three classical mathematical languages — **Rice** (computability), **Shannon-Pareto** (information), **Kolmogorov-Chaitin** (complexity).

3. **The three vocabularies converge at α = 1**. This is the *triangulation*: each path independently identifies the same boundary. Rice gives undecidability, Shannon gives entropy divergence, Kolmogorov gives unbounded complexity — but all three pin α = 1 as the structural wall.

4. **The wall gets sharpened by the Inference Trilemma + Algorithmic Closure**. Frame-adequacy is a 1-bit decision; the bit must be paid somewhere (the Trilemma); and to be an algorithm at all means ε = 0 (Church-Turing). Together these identify exactly where in the (δ, ε) parameter space algorithmic systems must sit.

5. **Four impossibility theorems fall out — but along different routes.** M8 is the analytic core: it consumes Church-Turing + ρε-closure from TRI_CLOS and needs no empirical input. M9, M10, M11 add a single named empirical hypothesis each (Pareto-µ, Frame-Jump, Pareto-dominance respectively), carried explicitly as Level-3 `Prop`s; they take the triangulation as context and add the load-bearing premise themselves. The diagram reflects this: solid arrow into M8 (direct derivation), dashed `context` arrows into M9/M10/M11 (background dependency), solid arrows from H9/H10/H11 (the actual load-bearing premise each consumes).

6. **All four converge on the conclusion**: autonomous algorithmic AGI is structurally impossible.

7. **Four falsification routes exit the conclusion**. The argument is Popperian: F0 (the model–modelled distinction collapses; some finite frame is lossless against its modelled domain), F1 (the imported math is wrong), F2 (the empirical Pareto-µ is wrong), F3 (a documented case of autonomous frame transcendence). Anyone defending AGI-possibility must travel one of these four exits.
