# Top-of-Stack Architecture & Per-Library Verification Index (`Finite-Science`)

`Finite-Science` serves as the clean top-of-stack application facade (`import FiniteScience`) uniting the intrinsic physics branch (`FinSc-Physics -> FinSc-Action-Dynamics`) and the external observer branch (`FinSc-Lens`) over `FinSc-Box -> FinSc-SpaceTime`. Every experiment and proof lives in the companion `*-Wiki` of the **lowest library package that defines its types**—so modifying one branch never forces rebuilding or re-testing unrelated branches.

```idris
module Wiki.ScienceAuditSpec

import FiniteScience

%default total
```

---

## 1. Per-Library Verification Ownership Map

| Library | Companion Wiki | Owned Proofs & Experiments |
| :--- | :--- | :--- |
| **Layer 1: `FinSc-Box`** | `FinSc-Box-Wiki` (`finsc-box-wiki`) | Nested `Box`/`RecBox` & `hyperOp` Sterling & `Dec`/`Subset` combinators (`recognizeBy`, `toSubsetBy`), `PolyNumber` & Goh spread divisor factorization (`spreadZ`, `gohPsiFactor`), `QuadraticTriple`, structural shift invertibility, codec round-trips, streaming peel-work monotonicity, and QuickCheck property tests. |
| **Layer 2: `FinSc-SpaceTime`** | `FinSc-SpaceTime-Wiki` (`finsc-spacetime-wiki`) | `Time.{Horizon, Stream}` horizons/pacing, Universal `QTT 0` Triple Quad, Spread, Cross & Triple Spread laws, Chromogeometry, Minkowski Twin Paradox, non-commuting Blue/Red `rotorMatrixOn` / `rotatePlanarVector` laws, `classifyPlaneOn` (`CausalLorentzType`), general $\mathbb{Z}_2$ bipartite grading & Caret laws, Regge curvature, and blind local 4-channel dynamics + zero-tag 5-shape root codec. |
| **Observer Branch: `FinSc-Lens`** | `FinSc-Lens-Wiki` (`finsc-lens-wiki` / `--quick`) | `HorizonSpec` / `Dec` boundary guards (`InvalidMultisetTextError`, `UnbalancedVacuumSplitError`, `InvalidHorizonSpecError`), `RetroTime` freeze-out, non-interfering `ExternalLens` (`homogPolyLens`) / `PureObservation`, causal `1`-hop interaction load self-trapping, 2-body deflection, `c = 1` light cone, anisotropic stress, 5-component `Universe` & bound-matter residue, Goh spread streams & `SupportResidue` attractors, emergent 3D load, string breaking, benchmark falsifications, and live 3D frame-covariant observation. |
| **Operator Kernel: `FinSc-Physics`** | `FinSc-Physics-Wiki` (`finsc-physics-wiki`) | Observer-independent variational mechanics, symplectic leapfrog integration, sparse wave stencils, coordinate-free planar/quaternion/grade-flip spinor holonomy, flux-balance conservation laws, and the `FirstFiveTicks` `0D -> 3+1D` `App1` emergence trace. |
| **Law Catalog: `FinSc-Action-Dynamics`** | `FinSc-Action-Dynamics-Wiki` (`finsc-action-dynamics-wiki`) | Observer-independent catalog of 91 constructive physical laws and 10 exact rational CODATA/PDG/Fermilab/Planck empirical benchmark intervals. |
| **Top Shell: `Finite-Science`** | `Finite-Science-Wiki` (`finite-science-wiki`) | Diamond-DAG composition smoke test verifying `import FiniteScience` exposes both `FinSc-Lens` and `FinSc-Physics -> FinSc-Action-Dynamics` cleanly for the eventual interface. |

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
     law01StationaryActionOk &&
     (stateQuadrance dp == 400) &&
     (stateNetSum st1 == 0) &&
     (totalMassRecBox (packEvolutionStateToRoot emptyRecBox dp) == 0) &&
     (fieldCoreQuadranceShare [3, 4] [5, 7] dp == MkProportion 1 1)
```
