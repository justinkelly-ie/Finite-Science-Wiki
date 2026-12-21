# Top-of-Stack Architecture & Per-Library Verification Index (`Finite-Science`)

`Finite-Science` serves as the clean top-of-stack application facade (`import FiniteScience`) reserved for an eventual user/application interface. Rather than concentrating all tests in one top-level monolithic binary, every experiment and proof now lives in the companion `*-Wiki` of the **lowest library layer that defines its types**—so adding new layers above `FinSc-Physics` never requires rerunning tests for untouched lower libraries.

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
| **Layer 2: `FinSc-SpaceTime`** | `FinSc-SpaceTime-Wiki` (`finsc-spacetime-wiki`) | `Time.{Horizon, Stream}` horizons/pacing, Universal `QTT 0` Triple Quad, Spread, Cross & Triple Spread laws, `GohSpread` (`spreadZ`, `gohPsiFactor`), Chromogeometry, Minkowski Twin Paradox, non-commuting Blue/Red `rotorMatrixOn` / `rotatePlanarVector` laws, `classifyPlaneOn` (`CausalLorentzType`), general $\mathbb{Z}_2$ bipartite grading & Caret laws, Regge curvature, and blind local dynamics + zero-tag 5-shape root codec. |
| **Layer 3: `FinSc-Lens`** | `FinSc-Lens-Wiki` (`finsc-lens-wiki` / `--quick`) | `HorizonSpec` / `Dec` boundary guards (`InvalidMultisetTextError`, `UnbalancedVacuumSplitError`, `InvalidHorizonSpecError`), `RetroTime` freeze-out, non-interfering `ExternalLens` / `PureObservation`, causal `1`-hop interaction load self-trapping, 2-body deflection, `c = 1` light cone, anisotropic stress, 5-component `Universe` & bound-matter residue, Goh spread streams & `SupportResidue` attractors, emergent 3D load, string breaking, benchmark falsifications, and live 3D frame-covariant observation. |
| **Layer 4: `FinSc-Physics`** | `FinSc-Physics-Wiki` (`finsc-physics-wiki`) | Variational mechanics, symplectic leapfrog integration, sparse wave stencils, alternating-spinor nested-`Box` gauge holonomy, and flux-balance conservation laws. |
| **Layer 5 (Optional): `FinSc-Action-Dynamics`** | `FinSc-Action-Dynamics-Wiki` (`finsc-action-dynamics-wiki`) | Catalog of 90 physical laws and 10 exact rational CODATA/PDG/Fermilab/Planck empirical benchmark intervals. |
| **Shell: `Finite-Science`** | `Finite-Science-Wiki` (`finite-science-wiki`) | Facade composition smoke test verifying `import FiniteScience` exposes Layers 1–4 cleanly for the eventual interface. |

---

## 2. Facade Integration Smoke Check

```idris
public export
checkScienceFacadeSuite : Bool
checkScienceFacadeSuite =
  let dp  = seedBoundDipole [4, 5] [4, 6] 10
      ea  = (dp, MkBoxInt 0, True, MkBoxInt 0)
      (st1, _) = stepDynamics 2 dp
  in isValidEndAudit ea &&
     isJust (toSubsetBy isValidEndAudit ea) &&
     (stateQuadrance dp == 400) &&
     (stateNetSum st1 == 0) &&
     (totalMassRecBox (packEvolutionStateToRoot emptyRecBox dp) == 0) &&
     (fieldCoreQuadranceShare [3, 4] [5, 7] dp == MkProportion 1 1)
```
