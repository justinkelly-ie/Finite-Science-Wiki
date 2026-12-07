# Layer 4 Architecture & Per-Library Verification Index (`Finite-Science`)

`Finite-Science` serves as the clean Layer 4 application facade (`import FiniteScience`) reserved for an eventual user/application interface. Rather than concentrating all tests in one top-level monolithic binary, every experiment and proof now lives in the companion `*-Wiki` of the **lowest library layer that defines its types**—so adding new layers above `FinSc-Lens` never requires rerunning tests for untouched lower libraries.

```idris
module Wiki.ScienceAuditSpec

import FiniteScience

%default total
```

---

## 1. Per-Library Verification Ownership Map

| Library | Companion Wiki | Owned Proofs & Experiments |
| :--- | :--- | :--- |
| **Layer 1: `FinSc-Box`** | `FinSc-Box-Wiki` (`finsc-box-wiki`) | Nested `Box`/`RecBox` & `hyperOp` Sterling & `Dec`/`Subset` combinators (`recognizeBy`, `toSubsetBy`), `PolyNumber`, `QuadraticTriple`, structural shift invertibility, codec round-trips, streaming peel-work monotonicity, and QuickCheck property tests. |
| **Layer 2: `FinSc-SpaceTime`** | `FinSc-SpaceTime-Wiki` (`finsc-spacetime-wiki`) | `Time.{Horizon, Stream}` horizons/pacing, Universal `QTT 0` Triple Quad, Spread, Cross & Triple Spread laws, `GohSpread` (`spreadZ`, `gohPsiFactor`), Chromogeometry, Minkowski Twin Paradox, non-commuting Blue/Red `frameActionBox` laws, `classifyPlaneOn` (`CausalLorentzType`), general $\mathbb{Z}_2$ bipartite grading & Caret laws, Regge curvature, and blind local dynamics + zero-tag 5-shape root codec. |
| **Layer 3: `FinSc-Lens`** | `FinSc-Lens-Wiki` (`finsc-lens-wiki` / `--quick`) | `HorizonSpec` / `Dec` boundary guards (`InvalidMultisetTextError`, `UnbalancedVacuumSplitError`, `InvalidHorizonSpecError`), `RetroTime` freeze-out, non-interfering `ExternalLens` / `PureObservation`, causal `1`-hop interaction load self-trapping, 2-body deflection, `c = 1` light cone, anisotropic stress, `ClosedBox` Model A == Model B parity, Goh spread streams & `TopologicalRelic` attractors, emergent 3D parity, string breaking, benchmark falsifications, and live 3D frame-covariant observation. |
| **Layer 4: `Finite-Science`** | `Finite-Science-Wiki` (`finite-science-wiki`) | Facade composition smoke test verifying `import FiniteScience` exposes Layers 1–3 cleanly for the eventual interface. |

---

## 2. Facade Integration Smoke Check

```idris
public export
checkScienceFacadeSuite : Bool
checkScienceFacadeSuite =
  let dpA = seedBoundDipole (spaceBasis {n = 2}) [4, 5] [4, 6] 10
      dpB = seedBoundDipole (recBoxBasis 2)     [4, 5] [4, 6] 10
      eaA = MkEndAudit dpA 400 True True True 0
      (stA1, _) = stepDynamicsWith (spaceBasis {n = 2}) (canonDynamicsParams ModeLinear) dpA
  in isValidEndAudit eaA &&
     isJust (toSubsetBy isValidEndAudit eaA) &&
     (stateQuadrance dpA == 400) &&
     (stateNetSum stA1 == 0) &&
     (totalMassRecBox (packEvolutionStateToRoot emptyRecBox dpB) == 0) &&
     (fieldCoreQuadranceShare (spaceBasis {n = 2}) [3, 4] [5, 7] dpA == MkProportion 1 1)
```
