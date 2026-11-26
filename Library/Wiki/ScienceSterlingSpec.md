# Sterling Definitions in `Finite-Science`

`Finite-Science` is the **Layer 4** application and verification suite sitting at the top of the 4-layer discrete stack (`FinSc-Box -> FinSc-Space -> FinSc-Lens -> Finite-Science`). It hosts the polymorphic `BlackBoxLab` interface comparing `FlatBlackBox (Space n)` against `HereditaryBlackBox` (`PureMultiset`), boundary probe fixtures (`protonMSet`, `neutronMSet`, `heavyMassMSet`), and Audits 1–9.

```idris
module Wiki.ScienceSterlingSpec

import FinScBox
import FinScSpace
import FinScLens
import FiniteScience.Lab
import FiniteScience.BoundaryAudits
import FiniteScience.LoadAudits
import FiniteScience.RelicAudits

%default total
```

## Sterling Definition Audit Table (`Finite-Science`)

Following *Rebuilding Pure Mathematics*, each named `data` or `record` type in `Finite-Science` is audited below against **Recognition** and **Equality**:

| Type | Module & Definition | Sterling? | Recognition, Equality & Rationale |
| :--- | :--- | :--- | :--- |
| `StepTel` | `FiniteScience.Lab` — `(stQuad : BoxInt, stWork : Nat, stBalOk : Bool)` | **Yes** | **Recognition:** `isValidStepTel` (`stQuad >= 0 && stBalOk`). **Equality:** `Eq StepTel` & `Show`. |
| `EndAudit k` | `FiniteScience.Lab` — `(eaState : EvolutionState k, eaQuad, eaAntiOk, eaSymOk, eaBalOk, eaNetSum)` | **Yes** | **Recognition:** `isValidEndAudit` (`isCanonicalEvolutionState`, `eaQuad == stateQuadrance eaState`, symmetry/balance/neutrality flags). **Equality:** `Eq (EndAudit k)`. |
| `LoadCoreMetrics` | `FiniteScience.LoadAudits` — aggregated `BoxInt`, `Nat`, `Bool`, and `FinSc-Lens` report bundle | **Yes** | Finite product of Sterling types; componentwise `Eq LoadCoreMetrics` & `Show`. |
| `ModeParityReport` | `FiniteScience.LoadAudits` — `(mpParityOk, mpFlagsOk, mpWorkA, mpWorkB)` | **Yes** | Finite product over `Bool` and `Nat`; structural `Eq ModeParityReport` & `Show`. |
| `ParitySuiteReport` | `FiniteScience.LoadAudits` — `(psSpr, psBal, psPac : ModeParityReport)` | **Yes** | Triple of Sterling `ModeParityReport`s; structural `Eq ParitySuiteReport` & `Show`. |
| `PacedWorkStats` | `FiniteScience.RelicAudits` — `(pwYields, pwSkips, pwNodes : Nat)` | **Yes** | Triple of `Nat` counters; structural `Eq PacedWorkStats` & `Show`. |
| `Emergent3DReport` | `FiniteScience.RelicAudits` — `(e3AxesCount, e3UnitCount, e3VacZ, e3TopZ, e3BotZ, e3Parity3D, e3FlagsOk)` | **Yes** | Finite product of `Nat`, `Bool`, and Sterling `ExcitationReport`s; componentwise `Eq Emergent3DReport` & `Show`. |
| `GohSpreadAuditReport` | `FiniteScience.RelicAudits` — 27-field summary of `Bool`, `Nat`, `BoxInt`, and `List (Nat, Nat, BoxInt)` traces | **Yes** | Finite product of Sterling primitive and list types; componentwise `Eq GohSpreadAuditReport` & `Show`. |
| `BlackBoxLab e box k` | `FiniteScience.Lab` — linear `App1` driver record `(labBasis, labBoot, labInject, labStepMode, labQuadrance, labStepTel, labEndAudit)` | **No (Lab Harness)** | Bundles effectful linear `App1` procedures over an opaque handle `box`; instantiated concretely by `flatLab` and `hereditaryLab minDim`. |

## Compile-Time `QTT 0` Sterling Verification

```idris
public export
0 prfScienceSterlingSuite :
  (let pOk   = MkProportion 1 2
       tel   = MkStepTel 400 4 True
       dp    = seedBoundDipole (spaceBasis {n = 2}) [0, 0] [0, 1] 10
       ea    = MkEndAudit dp 400 True True True 0
       er    = MkExcitationReport pOk pOk 0 10 10 10 0 1
       sr    = MkSelfTrapReport 10 10 10 pOk 0 1
       tb    = MkTwoBodyReport pOk pOk pOk 0 0 0 0 10 10 10 0
       lc    = MkCausalLightConeReport True pOk pOk 0 pOk pOk pOk 0
       as    = MkAnisotropicStressReport 0 0 pOk pOk 0 pOk pOk 0 True 0
       lcm   = MkLoadCoreMetrics 1 0 True True True sr sr er er er tb lc as
       mp    = MkModeParityReport True True 10 20
       psr   = MkParitySuiteReport mp mp mp
       pws   = MkPacedWorkStats 5 3 2
       e3r   = MkEmergent3DReport 3 6 er er er True True
   in (tel == tel) &&
      isValidStepTel tel &&
      (ea == ea) &&
      (lcm == lcm) &&
      (psr == psr) &&
      (pws == pws) &&
      (e3r == e3r)) = True
prfScienceSterlingSuite = Refl

public export
0 prfScienceProbeTheorems :
  ( FiniteScience.BoundaryAudits.prfStreamWorkMonotonic = Refl
  , FiniteScience.BoundaryAudits.prfFastPeelMatchesProton = Refl
  , FiniteScience.BoundaryAudits.prfAllSettingsParityAndDecode = Refl
  )
prfScienceProbeTheorems = (Refl, Refl, Refl)
```
