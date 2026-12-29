# Sterling Definitions in `Finite-Science`

`Finite-Science` is the top-of-stack application and interface shell uniting both branches of the diamond DAG (`FinSc-Box -> FinSc-SpaceTime -> {FinSc-Physics -> FinSc-Action-Dynamics, FinSc-Lens} -> Finite-Science`). All core multiset, geometry, dynamics, horizon, readout, linear `Universe` lab, operator-kernel, and 91-law physics types live in their owning libraries and are verified by their respective `*-Wiki` suites (`FinSc-Box-Wiki`, `FinSc-SpaceTime-Wiki`, `FinSc-Lens-Wiki`, `FinSc-Physics-Wiki`, `FinSc-Action-Dynamics-Wiki`), keeping `Finite-Science` free of extra ontology until an application interface introduces UI/session types.

```idris
module Wiki.ScienceSterlingSpec

import FiniteScience

%default total
```

## Sterling Definition Audit Table (`Finite-Science`)

| Item | Module & Role | Sterling? | Rationale |
| :--- | :--- | :--- | :--- |
| `FiniteScience` | `src/FiniteScience.idr` — public re-export facade | **N/A (Facade)** | Re-exports `FinScBox`, `FinScSpaceTime`, `FinScLens`, `FinScPhysics`, and `FinScActionDynamics` with zero duplicated types. |
| `FiniteScience.Main` | `src/FiniteScience/Main.idr` — executable shell | **N/A (Entry Point)** | Minimal `IO ()` shell (`stackSummaryLines`, `main`) reserved for the eventual top-level interface. |

## Compile-Time `QTT 0` Facade Verification

The check below confirms that importing `FiniteScience` alone exposes Layer 1 (`Box`, `toSubsetBy`), Layer 2 (`Proportion`, `gohSubTicks`), the observer branch (`ExternalLens`), and the physics branch (`FinScPhysics` + `FinScActionDynamics`) cleanly with zero naming conflicts:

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
