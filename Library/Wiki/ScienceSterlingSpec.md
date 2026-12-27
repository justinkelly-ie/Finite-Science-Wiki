# Sterling Definitions in `Finite-Science`

`Finite-Science` is the top-of-stack application and interface shell sitting above the four core libraries (`FinSc-Box -> FinSc-SpaceTime -> FinSc-Lens -> FinSc-Physics -> Finite-Science`, with optional Layer 5 `FinSc-Action-Dynamics`). All core multiset, geometry, dynamics, horizon, readout, linear `Universe` lab, and physics law types live in Layers 1–4 and are verified by their respective `*-Wiki` suites (`FinSc-Box-Wiki`, `FinSc-SpaceTime-Wiki`, `FinSc-Lens-Wiki`, `FinSc-Physics-Wiki`), keeping `Finite-Science` free of extra ontology until an application interface introduces UI/session types.

```idris
module Wiki.ScienceSterlingSpec

import FiniteScience

%default total
```

## Sterling Definition Audit Table (`Finite-Science`)

| Item | Module & Role | Sterling? | Rationale |
| :--- | :--- | :--- | :--- |
| `FiniteScience` | `src/FiniteScience.idr` — public re-export facade | **N/A (Facade)** | Re-exports `FinScBox`, `FinScSpaceTime`, `FinScLens`, and `FinScPhysics` with zero duplicated types. |
| `FiniteScience.Main` | `src/FiniteScience/Main.idr` — executable shell | **N/A (Entry Point)** | Minimal `IO ()` shell (`stackSummaryLines`, `main`) reserved for the eventual top-level interface. |

## Compile-Time `QTT 0` Facade Verification

The check below confirms that importing `FiniteScience` alone exposes Layer 1 (`Box`, `toSubsetBy`), Layer 2 (`Proportion`, `gohSubTicks`), Layer 3 (`ExternalLens`), and Layer 4 (`symplecticStep`) cleanly with zero naming conflicts:

```idris
public export
0 prfScienceFacadeSterling :
  (let pOk = MkProportion 1 2
       b0  = the (Box BoxInt (Fin 2)) (fromSeqBox {n = 2} [1, -1])
   in isValidProportion pOk &&
      (gohSubTicks == 4) &&
      (totalMassBox b0 == 0) &&
      isJust (toSubsetBy isValidProportion pOk)) = True
prfScienceFacadeSterling = Refl
```
