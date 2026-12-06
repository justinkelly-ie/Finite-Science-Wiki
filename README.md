---
title: Finite-Science-Wiki README
---

# Finite-Science-Wiki

**Layer 4 architecture overview, Sterling facade verification, and per-library test index for [`Finite-Science`](../Finite-Science).**

## Pages

- [`ScienceSterlingSpec.md`](Library/Wiki/ScienceSterlingSpec.md) — Layer 4 facade status and `QTT 0` composition check over `FinSc-Box`, `FinSc-Space`, and `FinSc-Lens`.
- [`ScienceAuditSpec.md`](Library/Wiki/ScienceAuditSpec.md) — Per-library verification ownership map (`FinSc-Box-Wiki`, `FinSc-Space-Wiki`, `FinSc-Lens-Wiki`) and cross-layer facade smoke check.

## Building & Running

```bash
cd Finite-Science-Wiki
idris2 --build finite-science-wiki.ipkg
./build/exec/finite-science-wiki
```

## License

Released under the MIT License.
