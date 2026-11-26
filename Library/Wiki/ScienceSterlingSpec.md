# Sterling Definitions in `Finite-Science`

`Finite-Science` is the **Layer 4** top-of-stack application and interface shell sitting above the three foundational libraries (`FinSc-Box -> FinSc-Space -> FinSc-Lens -> Finite-Science`). All core multiset, geometry, dynamics, horizon, readout, and `BlackBoxLab` types live in Layers 1–3 and are verified by their respective `*-Wiki` suites (`FinSc-Box-Wiki`, `FinSc-Space-Wiki`, `FinSc-Lens-Wiki`), keeping `Finite-Science` free of extra ontology until an application interface introduces UI/session types.

```idris
module Wiki.ScienceSterlingSpec

import FiniteScience

%default total
```

## Sterling Definition Audit Table (`Finite-Science`)

| Item | Module & Role | Sterling? | Rationale |
| :--- | :--- | :--- | :--- |
| `FiniteScience` | `src/FiniteScience.idr` — public re-export facade | **N/A (Facade)** | Re-exports `FinScBox`, `FinScSpace`, and `FinScLens` (including `FinScLens.Lab`) with zero duplicated types. |
| `FiniteScience.Main` | `src/FiniteScience/Main.idr` — executable shell | **N/A (Entry Point)** | Minimal `IO ()` shell (`stackSummaryLines`, `main`) reserved for the eventual top-level interface. |

## Compile-Time `QTT 0` Facade Verification

The check below confirms that importing `FiniteScience` alone exposes Layer 1 (`Box`, `toSubsetBy`), Layer 2 (`Proportion`, `DynamicsParams`), and Layer 3 (`HorizonSpec`, `StepTel`) cleanly with zero naming conflicts:

```idris
public export
0 prfScienceFacadeSterling :
  (let pOk   = MkProportion 1 2
       hSpec = MkHorizonSpec (BoundedTime 2) 0 2
       tel   = MkStepTel 400 4 True
   in isValidProportion pOk &&
      isValidDynamicsParams (canonDynamicsParams ModeLinear) &&
      isValidHorizonSpec hSpec &&
      isValidStepTel tel &&
      isJust (toSubsetBy isValidHorizonSpec hSpec)) = True
prfScienceFacadeSterling = Refl
```
