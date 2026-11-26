# Finite-Science-Wiki

**Literate Idris 2 specifications and `QTT 0` proofs for [`Finite-Science`](../Finite-Science).**

## Pages

- [`ScienceSterlingSpec.md`](Library/Wiki/ScienceSterlingSpec.md) — Overview of `Finite-Science` and full Sterling Definition Audit across all 9 top-of-stack telemetry, parity, and audit records.
- [`ScienceAuditSpec.md`](Library/Wiki/ScienceAuditSpec.md) — Literate walkthrough and `QTT 0 Refl` + runtime verification of Audits 1–9 (`Space n == PureMultiset` parity, `Proportion` discrete deflection symmetry, `TopologicalRelic` attractors, and Chromogeometry / Special Relativity).

## Building & Running

```bash
cd Finite-Science-Wiki
idris2 --build Finite-Science-Wiki.ipkg
./build/exec/finite-science-wiki
```

## License

Released under the MIT License.
