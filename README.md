---
title: Finite-Science-Wiki README
---

# Finite-Science-Wiki

**Top-of-stack architecture overview, Sterling facade verification, and per-library test index for [`Finite-Science`](../Finite-Science).**

## Pages

- [`ScienceSterlingSpec.md`](Library/Wiki/ScienceSterlingSpec.md) — Facade status and `QTT 0` composition check over `FinSc-Box`, `FinSc-SpaceTime`, `FinSc-Lens`, and `FinSc-Physics`.
- [`ScienceAuditSpec.md`](Library/Wiki/ScienceAuditSpec.md) — Per-library verification ownership map (`FinSc-Box-Wiki`, `FinSc-SpaceTime-Wiki`, `FinSc-Lens-Wiki`, `FinSc-Physics-Wiki`, and optional `FinSc-Action-Dynamics-Wiki`) and cross-layer facade smoke check.

## Building & Running

```bash
cd Finite-Science-Wiki
idris2 --build finite-science-wiki.ipkg
./build/exec/finite-science-wiki
```

## License

Released under the MIT License.
