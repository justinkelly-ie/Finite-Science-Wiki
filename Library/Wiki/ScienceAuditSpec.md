# Architecture & Walkthrough of Audits 1–9 in `Finite-Science`

`Finite-Science` executes nine end-to-end audits comparing two independent realizations of the same local dynamics over strict `App1` linear isolation:
1. **Model A (`FlatBlackBox (Space n)`)**: coordinate-indexed `Maxel` state over `Space n`.
2. **Model B (`HereditaryBlackBox`)**: a single tag-free `PureMultiset` root holding five disjoint structural shapes (`isSiteKey`, `mkEdgeKey`, `mkLoadKey`, `mkThrottleKey`, `mkLocalizedKey`) and discovering new spatial dimensions automatically when injected.

```idris
module Wiki.ScienceAuditSpec

import FinScBox
import FinScSpace
import FinScLens
import FiniteScience.Lab
import FiniteScience.BoundaryAudits
import FiniteScience.LoadAudits
import FiniteScience.RelicAudits
import FiniteScience.GeometryAudits

%default total
```

---

## 1. Overview of the Nine Audits

- **Audit 1 — 0D Root Conservation & Boundary Exception Guard:** Confirms `[+w, -w] -> []` collapse and verifies `Dec` syntax rejection (`InvalidMultisetTextError`) and non-zero residual rejection (`UnbalancedVacuumSplitError`) outside `App1`.
- **Audit 2 — Streaming Peel-Work Time & Probe Parity:** Verifies `protonMSet`, `neutronMSet`, and `heavyMassMSet` codec parity, strict peel-work ordering, and invertible `zoomSpace`/`zoomTime`.
- **Audit 3 — Observer Horizons & Non-Interfering Lenses:** Confirms `RetroTime 0` vs `RetroTime 2` freeze bounds and bit-for-bit identical closed trajectories with vs. without external `zoomedPureLens` observation.
- **Audits 4 & 5 — Causal `c = 1` Load, Exact `Proportion` Symmetries & Parity:** Proves bound-dipole self-trapping (`propGe coreShare (MkProportion 85 100)`), equal-quadrance 2-body deflection (`addProportion bot top == MkProportion 1 1`), exact spacelike light-cone zero-perturbation (`bandsEqualInBox`), anisotropic stress quadrupole signs, and `FlatBlackBox (Space 2) == HereditaryBlackBox` parity across `(1, 4)`, `(2, 2)`, and `(4, 1)`.
- **Audits 6, 7 & 8 — Goh Polynumbers, `TopologicalRelic` Attractors & Benchmark Falsification:** Certifies `spreadZHMSet n == prod Psi_d`, convergent 5-cycle `TopologicalRelic` attractors, emergent 3D parity (`hereditaryLab 2` discovering axis 3), separation string-breaking (`d = 1` vs `d = 6`), CP-like skew baths, and equal-quadrance plaquette collisions.
- **Audit 9 — Rational Chromogeometry, Metric Rotors & 3D Frame Covariance:** Verifies $A_{\text{Blue}} = -A_{\text{Red}} = -A_{\text{Green}}$, the Minkowski Twin Paradox ($Q = (16, 16, 100), A_{\text{Red}} = -3600$), `QuadraticTriple` boosts ($\beta = 3/5$), 5-way `CausalLorentzType` classification, Wigner–Thomas precession, $\mathbb{D}\otimes\mathbb{D}$ `AntisymForm` quaternions, and frame-covariant `observeRotatedMoment3D` parity across `Space 3` and `PureMultiset`.

---

## 2. Compile-Time `QTT 0` & Runtime Audit Sanity Checks

```idris
public export
0 prfScienceChromoQuick :
  (let (chromoOk, twinOk, aB, aR, aG, aTw) = check9AChromo
   in chromoOk && twinOk &&
      (aB == 484) && (aR == (-484)) && (aG == (-484)) && (aTw == (-3600))) = True
prfScienceChromoQuick = Refl

public export
checkScienceAuditSuite : Bool
checkScienceAuditSuite =
  let (boostOk, _) = check9BRed
      dpA = seedBoundDipole (spaceBasis {n = 2}) [4, 5] [4, 6] 10
      dpB = seedBoundDipole (pureMSetBasis 2)     [4, 5] [4, 6] 10
      eaA = MkEndAudit dpA 400 True True True 0
      (stA1, _) = stepDynamicsWith (spaceBasis {n = 2}) (canonDynamicsParams ModeLinear) dpA
  in check9BBlue &&
     boostOk &&
     isValidEndAudit eaA &&
     isJust (toSubsetBy isValidEndAudit eaA) &&
     spreadLawHolds blueMetric (vec2Box 3 1) (vec2Box 1 4) &&
     (stateQuadrance dpA == 400) &&
     (statePolarityNet stA1 + stateFluxNet stA1 == 0) &&
     checkTagFreePackUnpackRoundTrip &&
     (sumHMSet (packEvolutionStateToRoot BoxLeaf dpB) == 0)
```
