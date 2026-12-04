# Executable Relational and Quantum Physics from Hereditary Signed Multisets: Constructive Universe from the Power of Limits

**Author:** Justin Kelly  
**Architecture:** Four-Layer Idris 2 Stack (`FinSc-Box` $\to$ `FinSc-Space` $\to$ `FinSc-Lens` $\to$ `FinSc-Physics`)  
**Keywords:** Finitist Physics, Hereditary Multisets, Wildberger Chromogeometry, Goh Spread Polynomials, Quantitative Type Theory (QTT), Idris 2, Zero-Pruned AVL Algebra  

---

## Abstract
Foundational physics and formal mathematics remain divided by an assumption both treat as indispensable: the completed continuum. Real manifolds (ℝ³˒¹), complex Hilbert spaces (ℂ), and uncountable background sets introduce undecidable equality in logic, ultraviolet divergences in field theory, and floating-point drift in simulation. In this work, we demonstrate the power of deliberate mathematical limits by replacing continuum axioms with a strictly finitist, directly executable algebraic-physical calculus formalized in Idris 2 with Quantitative Type Theory (QTT).
Bootstrapped from a single reentrant container (`Box v k` — height-cached, zero-pruning AVL trees closed under arbitrary parent–child nesting `Box (Box v b) a`, and recursively `HereditaryMSet c = MkHMSet (Box c (HereditaryMSet c))`), our core ontology unifies two aspects in one minimal algebraic structure: (1) a hereditary multiset hierarchy governed by Wildberger’s `hyperOp` ladder (`hyperOp 0 = addHMSet` (+), `hyperOp 1 = mulHMSet` (*), `hyperOp 2 = caretHMSet` (^), and `hyperOp (S l) = convolveWith (hyperOp l)`), encoding coordinates, sparse polynumbers, light-cone bilinear pairings, and Goh / Cigler–Herbig spread polynomials (`spreadZHMSet`, `gohPsiFactor`); and (2) signed/polar multiplicity weights (`ZeroGroup v`, `MultisetLinear c v`, `MultisetWeight c`: `BoxInt` with exact annihilation `[] = +[] - []`, balanced ternary `SignedBit`, and unsigned $\mathbb{Z}_2$ `MultisetBit`), together with zero-overhead `DualChannelView` / `AntiBoxView` projections without complex numbers (ℂ). Because operators (`Box (Box v b) a`), outer products (`><` / `tensorNested`), and `hyperOp` composition inherit row–column and parent–child order directly from `Box` nesting—with `transposeNested`, `diagNested`, `offDiagNested`, `partitionDiagOffNested` ($M_{\text{diag}}$ vs. $M_{\text{off}}$), `composeNested`, and `kroneckerNested` derived cleanly as combinators—separate symmetry-wrapped matrix types are completely unnecessary.
Implemented across a strict four-layer Idris 2 stack—`FinSc-Box` (domain-free `Box v k`, `HereditaryMSet c`, `GohBound`, `BlackRedZoom`, `ExternalLens`/`PureObservation`, and Sterling `recognizeBy`/`toSubsetBy` `Dec` recognizers), `FinSc-Space` (rational `Geometry.{Affine, Projective}` including Chromogeometry, Spread/Cross/Triple-Spread Laws, Regge curvature, metric-parameterized `frameActionBox` frames, coordinate-free `classifyPlaneOn`, general $\mathbb{Z}_2$ bipartite grading, and blind clockless `ClosedBox` `App1` `QTT 1` dynamics over `EvolutionState`), `FinSc-Lens` (`%default total` external observer horizons bounded holistically by `GohBound` (`selfBoundOfHMSet`), freezing streams into `SolidifiedStream` / `FrozenAtHorizon` / `TopologicalRelic` states alongside `BlackBoxLab`), and `FinSc-Physics` (`Variational`, `GaugeSpin`, `Conservation`—while `Finite-Science` remains a lean top-of-stack application/UI shell)—the framework enforces compile-time invariants as physical laws while `QTT 0` erasure strips proof witnesses at runtime. Finally, we show how `2 x 2` spinor Dihedron operators (`FinScPhysics.GaugeSpin`: `dihedron`, `quatUnitI/J/K`) arise as concrete `Fin 2` specializations of general `Ord k` bipartite nested-`Box` grading (`filterNestedBox` collapsing to `partitionDiagOffNested` on two keys) and parent–child `HereditaryMSet` `hyperOp` (`+`, `*`, `^` with `scaleChildrenHMSet (-1)` and `caretNestedHMSet`), while Goh spread factorization (`Psi_d(x)`) plays the primary finite-observable role (with cyclotomic correspondence `Phi_n` noted briefly for comparison).

## 1. Introduction
Both pure mathematics and theoretical physics face a shared structural bottleneck: assuming completed continuum infinities (ℝ³˒¹, ℂ, uncountable sets) grants formal convenience at the cost of undecidable equality in algebra and ultraviolet divergences, background dependence, and floating-point unitarity drift in physics.
In this work, we replace the continuum with a self-contained, strictly finitist algebraic-physical calculus built solely from parent–child nested `Box v k` (`Box (Box v b) a` and `HereditaryMSet c`):
Reentrant Hereditary Structure (`HereditaryMSet c` & Nested `Box` — Coordinates, Polynumbers & Nesting Depth):
Generated recursively from the empty box (`emptyHMSet`, `[] = 0`, `[[]] = 1`, `[[], []] = 2`) backed by height-cached, zero-pruning AVL `Box v k` trees closed under parent–child nesting (`ZeroGroup` / `MultisetLinear`) and Wildberger’s `hyperOp` ladder: `hyperOp 0 = addHMSet` (+), `hyperOp 1 = mulHMSet` (*), `hyperOp 2 = caretHMSet` (^), and `hyperOp (S l) = convolveWith (hyperOp l)`. Restricting structural depth to finite nesting guarantees well-founded termination (`%default total`) and derives an intrinsic observer horizon bound (`selfBoundOfHMSet -> GohBound`) so finite observer queries (`HorizonSpec` in `FinSc-Lens`) terminate cleanly at `FrozenAtHorizon` / `TopologicalRelic` boundaries without attributing internal clocks to particles.
Signed & Polar Multiplicity Weights (`BoxInt`, `SignedBit`, `MultisetBit` — Annihilation & Amplitudes):
By parameterizing `Box v k` and `HereditaryMSet c` via `ZeroGroup v`, `MultisetLinear c v`, and `MultisetWeight c`, signed integer weights (`BoxInt`) realize exact particle–antiparticle annihilation (`[] = +[] - []` via automatic AVL zero-pruning and zero-overhead `DualChannelView` / `AntiBoxView`), `SignedBit` models balanced ternary polarity, and `MultisetBit` models unsigned $\mathbb{Z}_2$ support—supporting destructive interference, gauge cancellation, and exact rational `Proportion` / `evalHomogPolyHMSet` observables without invoking complex numbers (ℂ).

We evaluate our model across six formal predicates, each encoding a non-negotiable physical invariant:
1) Total Causal Predictability (Finite Local Work & Testable Observation):
Because bounded physical regions hold finite information capacity (the Bekenstein bound) and causal influences propagate at finite speed, a single local interaction cannot execute an infinite "supertask" (μ-recursion) before producing its successor—otherwise the next causal event could never occur. Likewise, every laboratory detector readout completes in finite time. Enforcing total termination guarantees that every local transition and finite-horizon measurement resolves in finitely many steps, eliminating unobservable infinite loops and Zeno divergences by construction.
2) Inductive Dimensionality (Scale-Covariant Composition Without External Containers):
Physical systems compose hierarchically across scales—from internal point phases (0D) to light-cone propagation (1+1D), spatial lattices (3+1D), multi-particle entanglement, and topological fusion trees—without requiring a different fundamental ontology at each level. A well-founded Inductive recursive constructor (Box in Box) ensures that composite physical degrees of freedom are built uniformly from elementary distinctions, avoiding ad-hoc continuum tensors or external background containers.
3) Disjoint Polarity ([] = +[] − [] Charge Annihilation & Wave Interference):
Physical reality is governed not by classical accumulation alone, but by exact cancellation: particle–antiparticle pairs annihilate into vacuum (`[] = +[] - []`), opposite charges neutralize, and opposing amplitudes cancel identically upon coordinate co-location (`addAtKeyBox` / `unionBox` zero-pruning). Enforcing zero-pruned signed cancellation builds exact additive inversion into the state ontology itself—whereas non-negative token models are trapped in classical counting.
4) Confluent Refl Gauge Uniqueness (Frame- & Path-Independent Physical Reality):
Objective physical observables cannot depend on arbitrary coordinate labels, summation orders, or intermediate gauge choices: two observers applying nested-`Box` frame transformations or summing converging causal histories must agree on the canonical state. Zero-pruned AVL ordering (`isCanonicalBox`, `isCanonicalHMSet`, `isCanonicalNestedBox`) guarantees that all equivalent descriptions collapse to one unique canonical representative (`Refl`), preventing gauge ambiguity and floating-point rotational drift.
5) Zero-Pruned Co-Location Locality (Background-Independent, Clockless Spacetime):
Following Leibniz and Mach, empty vacuum (`[]`) has no physical markers, clocks, or rulers of its own; space and time exist only through active inhabited events and their causal relations. Zero-pruning (`BoxLeaf` as the unique zero) eliminates unobservable empty manifolds, ultraviolet (`Δx → 0`) point singularities, and external Newtonian clocks—while requiring interactions to occur exclusively at shared coordinates enforces strict `c = 1` causal locality, forbidding instantaneous action across empty space.
6) Linear (1) Unitary Conservation (Charge Conservation, Unitarity & No-Cloning):
Fundamental physical evolution neither creates conserved charges out of nothing nor duplicates unknown quantum states (the Quantum No-Cloning Theorem), and projective measurement consumes the pre-measurement state to yield an outcome. Encoding state transitions with Quantitative Type Theory Linear (1) usage elevates conservation of norm and charge, unitarity, and no-cloning from external differential equations into unbreakable compile-time laws, while 0-quantity erasure strips all proof witnesses from the physical execution.

### 1.1 Comparison Across Formalisms

Across the comparative tables below, a clear inverse law emerges: formalisms that permit unrestricted continuum or Turing-complete freedom sacrifice decidable identity, certified termination, and static conservation, whereas existing discrete models sacrifice the signed polarity, reentrant hierarchy, or strict locality required for exact relativistic and quantum dynamics.

**Table 1: Comparison Across Formalisms**

| Formalism | Total | Inductive | Disjoint | Confluent | Zero-Pruned | Linear (`QTT 1`) | Verdict |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Our Model: Nested `Box` + `HereditaryMSet` + QTT** | ✅ Yes | ✅ Yes | ✅ Yes | ✅ Yes | ✅ Yes | ✅ Yes | **Survives All 6 Gates** |
| String Theory | ❌ No (Perturbative / Divergent) | ⚠️ Continuum (10D/11D Manifolds) | ✅ Yes (Over $\mathbb{C}$) | ❌ No ($\sim 10^{500}$ Vacua) | ❌ No (Background Target Space) | ⚠️ External (Worldsheet Anomaly) | Eliminated on Totality, Uniqueness & Background |
| Multivariate Gröbner Bases | ⚠️ Weak (2-EXPSPACE) | ❌ Flat | ✅ Yes | ✅ Yes | ✅ Yes | ❌ No | Eliminated on Complexity, Nesting & Linearity |
| General Group Rings | ❌ No | ❌ Flat | ✅ Yes | ❌ No (Word Problem) | ✅ Yes | ❌ No | Eliminated on Decidability & Linearity |
| Finite Abelian Group Rings | ✅ Yes | ❌ Flat | ✅ Yes | ✅ Yes | ✅ Yes | ❌ No | Eliminated on Reducibility ($x^n - 1$) & Linearity |
| Hereditarily Finite Sets | ✅ Yes | ✅ Yes | ❌ No (Idempotent) | ✅ Yes | ✅ Yes | ❌ No | Eliminated on Multiplicity, Polarity & Linearity |
| Combinatorial Species | ✅ Yes | ✅ Yes | ❌ No | ⚠️ Hard | ✅ Yes | ❌ No | Eliminated on Canonical Equality & Linearity |
| Tropical Semirings | ✅ Yes | ❌ Flat | ❌ No (No subtraction) | ✅ Yes | ⚠️ Dense | ❌ No | Eliminated on Polarity Cancellation & Linearity |
| Homotopy Type Theory (HoTT) | ✅ Yes | ✅ Yes | ✅ Yes | ❌ No (Path-relevant) | ⚠️ Partial | ❌ No (Cartesian) | Eliminated on Canonical Identity (`Refl`) & Linearity |

### 1.2 Key Architectural Trade-Offs

Table 1 highlights three decisive boundaries that distinguish our formulation from neighboring approaches:

- **Why Not Classical Continuum Models or Standard Numerical Simulation?**
  Classical mathematical physics captures smooth differential geometry and arbitrary continuous rotations ($SO(2)$, $SO(3)$), but pays for this continuum assumption with non-computable real numbers, short-distance ultraviolet divergences, an external global clock, and floating-point drift that gradually violates unitarity and charge conservation. By restricting states strictly to zero-pruned `HereditaryMSet` and nested `Box` support—where interactions occur exclusively via local co-location (`c = 1` `loadBox`/`throttleBox`) and closed evolution uses `App1` `QTT 1` linearity (`ClosedBox`)—our system eliminates empty background space (`BoxLeaf`), global clock overhead, and short-distance singularities while remaining compatible with finite detector resolution.
- **Why Not Alternative Algebraic Systems (Gröbner Bases or $\mathbb{Z}[C_n]$)?**
  While multivariate Gröbner bases decide ideal membership, Buchberger’s algorithm exhibits doubly-exponential worst-case complexity, making compile-time termination proofs (`%default total`) impractical. Conversely, cyclic group rings $\mathbb{Z}[\alpha]/(\alpha^n - 1)$ introduce zero-divisors and require polynomial ideal quotients. In our calculus, `Box v k` and `HereditaryMSet c` remain eagerly sorted and zero-pruned (`BoxLeaf` as unique zero), while Goh spread factorization (`spreadZHMSet`, `gohPsiFactor`, `evalHomogPolyHMSet`) provides exact rational harmonic decomposition without $\mathbb{Z}[\zeta_n]$ quotients.
- **Why Not Other Type-Theoretic or Discrete Foundations (HoTT, Petri Nets, ZFC-fin)?**
  Petri nets and hereditarily finite sets lack either signed cancellation (`[] = +[] - []`), strict spatial co-location, or multiplicity preservation, preventing them from representing destructive interference or ring arithmetic natively. Homotopy Type Theory (HoTT) models multisets via higher inductive path constructors, making equality proof-relevant rather than computationally canonical. By contrast, our AVL-sorted, zero-pruned `Box v k` (at any nesting depth) and `HereditaryMSet c` reduce algebraic identities directly to syntactic identity (`Refl`) in Idris 2, while `QTT 0` erasure strips all proof overhead at runtime.

## 2. Model Introduction
A deep structural parallel links the foundational crises of pure mathematics and theoretical physics. In classical mathematics (ZFC), assuming completed infinite sets and non-constructive existence principles yields vast expressive reach, yet destroys algorithmic decidability: equality between general computable real numbers is undecidable, arbitrary algebraic presentations suffer from unsolvable word problems, and formal definitions frequently lean on informal linguistic intuition rather than explicit symbolic rules. In theoretical physics, assuming an underlying continuous spacetime manifold (ℝ³˒¹), complex Hilbert spaces (ℂᵈ), and continuous Lie symmetries—structures that exceed any finite experimental resolution—produces short-distance ultraviolet divergences analytically and violates unitarity, gauge invariance, and exact conservation laws through floating-point drift computationally.
In this work, we exploit the power of deliberate mathematical limits to resolve both problems simultaneously. Formalized in Idris 2, a dependently typed language built on Quantitative Type Theory (QTT), our architecture realizes the six invariants established in Section 1 (`%default total`, Inductive `HereditaryMSet`, exact `[] = +[] - []` cancellation, Confluent AVL canonicalization, zero-pruned `BoxLeaf` sparsity, and `QTT 1` linearity via `ClosedBox` / `App1`) using two concrete algebraic foundations:
Exact Polarity Cancellation (`[] = +[] - []`, `BoxInt | SignedBit | MultisetBit`, `DualChannelView`):
Every `Box v k` (including nested `Box (Box v b) a`) and `HereditaryMSet c` automatically prunes `zeroWeight` entries (`BoxLeaf`), realizing particle–antiparticle annihilation, charge neutralization, and destructive wave interference directly at the term level, while `DualChannelView` (`splitChannels`, `splitBoxChannels`) and `AntiBoxView` expose `+`/`-` channels with zero storage overhead.
Wildberger `hyperOp` Ladder & Goh Spread Factorization (`spreadZHMSet`, `gohPsiFactor`, `Proportion`):
On `HereditaryMSet c`, `hyperOp 0 = addHMSet` (+), `hyperOp 1 = mulHMSet` (*), `hyperOp 2 = caretHMSet` (^), and `hyperOp (S l) = convolveWith (hyperOp l)`. Combined with parent–child nested `Box (Box v b) a` operators (`composeNested`, `partitionDiagOffNested`, `kroneckerNested`, `det`, `detOn`), `FinScSpace.Geometry.{Affine, Projective}` (Spread/Cross/Triple-Spread Laws, Regge `det` via `FinScBox.Box`, `frameActionBox`), and `FinScBox.HereditaryMSet` Goh spread polynumbers (`spreadZHMSet`, `gohPsiBoxUpTo`, `evalHomogPolyHMSet`, `derivePolyHMSet`), physical dynamics and rational observables execute in 100% exact integer and division-free `Proportion` arithmetic (with cyclotomic correspondence `Phi_n` noted briefly in Part II only as a comparative reference).

### 2.1 Operational Compatibility and Executable Reproducibility
Restricting states to finite zero-pruned `HereditaryMSet` and nested-`Box` algebra with rational `Proportion` and `Rotor` readouts preserves full compatibility with finite experimental observations. Rational quadratic triples (`QuadraticTriple`) and `Rotor` / `frameActionBox` compositions approximate continuous rotations and Lorentz boosts to arbitrary finite detector precision without `Double` or `Float`, while `evalHomogPolyHMSet` and `Proportion` (`[num : den]`) compute exact rational ratios without transcendental `exp()` or `sqrt()`.
Crucially, under the Curry–Howard correspondence, this framework is not merely a paper formalism whose consistency must be taken on trust—it is a machine-checked, directly executable artifact. Idris 2’s total checker certifies that every parser, normalizer, recognizer (`recognizeBy` / `toSubsetBy`), and `App1` state-evolution operator terminates on all inputs, and the complete four-layer stack (`FinSc-Box`, `FinSc-Space`, `FinSc-Lens`, `FinSc-Physics` + `*-Wiki` suites) is openly available to compile, inspect, and run.

### 2.2 "Power of Limits" Evaluation Matrix

**Table 2: "Power of Limits" Evaluation Matrix**

| Evaluation Axis | Deliberate Limitation | Mathematical & Computational Power Earned | Standard Classical Math / Continuum QM | Idris 2 QTT + Nested `Box` & `HereditaryMSet` |
| :--- | :--- | :--- | :--- | :--- |
| **1. Ontology, Space & Clock** | Refuses completed infinities ($\mathbb{R}, \mathbb{C}, \aleph_0$), empty background containers (`BoxLeaf` zero-pruning), and external clocks. | **Relational, Sparse & Clockless Geometry:** Space is strictly the active keys of `EvolutionState` / `HereditaryMSet`; interactions propagate locally at `c = 1` (`loadBox`/`throttleBox`); zero UV divergences ($\Delta x \to 0$). | ❌ Dense continuous manifolds ($\mathbb{R}^{3,1}$); uncomputable reals; external global clock & vacuum overhead. | ✅ Zero-Pruned Sparse Nested `Box` Support + Strict `c = 1` Locality. |
| **2. Identity & Equality** | Refuses non-constructive existence (LEM, Axiom of Choice) and uncomputable equivalence classes. | **Decidable Canonical Identity (`Refl`):** Every `Box v k` and `HereditaryMSet c` normalizes in finitely many steps to a unique sorted, zero-pruned AVL tree certified by `isCanonicalBox` / `isCanonicalHMSet` / `isCanonicalNestedBox` and `recognizeBy`. | ❌ Equality of general computable reals and arbitrary algebraic expressions is undecidable. | ✅ 100% Decidable (`Eq` + `Refl` on canonical AVL forms). |
| **3. Polarity & Interference** | Refuses raw unsigned sets and floating-point complex phases. | **Exact Algebraic Cancellation (`[] = +[] - []`):** `BoxInt`, `SignedBit`, and `MultisetBit` weights model exact annihilation, destructive interference, and `DualChannelView` without $\mathbb{C}$. | ⚠️ Relies on floating-point $\mathbb{C}$ approximations prone to numerical drift. | ✅ Exact Zero-Pruned Integer & Polarity Annihilation. |
| **4. Hierarchy & Structure** | Refuses flat two-level containers and separate wrapper matrix types. | **Parent–Child Nesting (`Box v k` & `HereditaryMSet c`):** Models natural numbers, polynumbers, `Space n`, emergent `AxisBasis`, bilinear operators (`Box (Box v b) a`), and non-commutative algebra (`composeNested`, `><`, `hyperOp`) from one container. | ⚠️ Requires separate bolted-on data structures for numbers, matrices, and trees. | ✅ Single Inductive AVL `Box` + `HereditaryMSet`. |
| **5. Symmetry, Causality & Scale** | Refuses continuous Lie groups ($SO(3)$, $\sin\theta$, $\cos\theta$) and floating-point divisions. | **Exact Chromogeometry, Nested Frames & Goh Spreads:** `blueMetric`/`redMetric`/`greenMetric` satisfy universal `QTT 0` Triple Quad, Spread, Cross & Triple-Spread Laws; `frameActionBox` unifies $SO(3; \mathbb{Q})$ and $SO(1,2; \mathbb{Q})$ frames over nested `Box` (while `FinScPhysics.GaugeSpin` specializes `Fin 2` `dihedron` spinors); `GohBound` / `BlackRedZoom` govern scale and horizon cutoffs. | ❌ Continuous rotations break exact grid closure and require trigonometric series. | ✅ Exact Rational `Proportion`, Nested Frames & Goh Spread Factorization. |
| **6. Resource & Quantum Physics** | Refuses unrestricted copying/deletion of closed state and arbitrary irrational phase angles. | **Compile-Time Resource & Conservation Discipline:** Enforces `QTT 1` linearity on `ClosedBox ctx s` (`App1`, `NoThrow`) and passive `PureObservation` (`ExternalLens`), supporting sparse 4×4 Clifford/Dirac nested-`Box` algebra (`diracGamma0/1/2/5`), chiral double-cover boosts (`chiralPairBox`), and non-Abelian Wilson loops (`FinScPhysics.GaugeSpin`). | ❌ No static protection against cloning states or violating conservation laws. | ✅ Compile-Time `QTT 1` `ClosedBox` + Exact Nested-`Box` Gauge-Spin. |
| **7. Computation & Proof** | Refuses non-terminating recursion and global meta-level unquoters (avoiding Gödelian paradoxes). | **Zero-Cost Verified Execution:** Idris 2’s `total` checker certifies termination; `QTT 0` erasure strips all `Refl` and `Subset` proof witnesses at runtime. | ❌ Turing-complete languages allow infinite loops (Halting Problem) and runtime proof bloat. | ✅ Certified `%default total` Execution + Zero-Overhead `QTT 0` Erasure. |

#### The Core Takeaway of the Table

Every row follows the same mathematical law: by giving up uncomputable continuum freedoms, we gain mechanical certainty.
- We give up $\mathbb{R}$ and $\mathbb{C}$ $\longrightarrow$ we gain exact `BoxInt` / `HereditaryMSet` / nested-`Box` algebra, division-free `Proportion` ratios, and decidable equality (`Refl`).
- We give up empty ambient space $\longrightarrow$ we gain zero-pruned sparsity (`BoxLeaf` = vacuum).
- We give up continuous Lie rotations $\longrightarrow$ we gain exact `QuadraticTriple`, nested-`Box` frames ($SO(3; \mathbb{Q})$ and $SO(1,2; \mathbb{Q})$), and Goh spread factorization (`spreadZHMSet`, `gohPsiFactor`).
- We give up unrestricted variable copying and infinite loops $\longrightarrow$ we gain compile-time `QTT 1` state linearity (`ClosedBox`, `PureObservation`), exact conservation laws (`FinScPhysics.Conservation`), and certified termination (`%default total`).

Two structural features of our Idris 2 engine directly mirror fundamental principles of relativistic physics:
- **Strict Locality via Zero-Pruned Co-Location:** Because `EvolutionState` and `HereditaryMSet` store only active non-zero entries, two components can interact, combine, or annihilate (`[] = +[] - []`) if and only if they occupy the exact same coordinate or 1-hop causal link. Polarity cancellation occurs exclusively at shared coordinates, while `loadBox`/`throttleBox` enforce finite-speed `c = 1` light-cone propagation (`bandsEqualInBox` in `FinScLens.Measurements`).
- **No External Background Clock:** Just as zero-pruned `BoxLeaf` eliminates empty background space, Idris 2’s `App1` `QTT 1` linearity (`ClosedBox ctx s` in `FinScSpace.Dynamics.ClosedUniverse`) eliminates any external Newtonian clock inside the closed universe. Temporal progression is defined internally by blind local transitions (`stepDynamicsWith`, `stepFlatStepsWith`, `stepHereditaryStepsWith`) while observer time cutoffs (`HorizonSpec`, `GohBound`, `RetroTime`, `BoundedTime`) live strictly outside in `FinSc-Lens`.

### 2.3 Implemented Algebraic & Quantum-Mechanical Structures (and Future Extensions)

Rather than claiming every continuum quantum-information protocol is already built, Table 3 distinguishes what is **implemented and verified today** across `FinSc-Box -> FinSc-Space -> FinSc-Lens -> FinSc-Physics` from **future algebraic extensions**:

**Table 3: Implemented Core vs. Future Extensions**

| Domain | Implemented Today in Active Stack | Future Extensions (Not Yet Built) |
| :--- | :--- | :--- |
| **1. Relativistic & Clifford/Dirac Spin** | `FinScSpace.Geometry.Projective` (`frameActionBox` for $SO(3; \mathbb{Q})$ and $SO(1,2; \mathbb{Q})$, `classifyPlaneOn`, general `filterNestedBox` $\mathbb{Z}_2$ grading collapsing on two keys to `partitionDiagOffNested`, `scaleChildrenHMSet` (`^ [[-1]]`)) and `FinScPhysics.GaugeSpin` (`unitMatJ`, `dihedron`, `adjugate`, `quatUnitI/J/K`, `diracGamma0/1/2/5` via `kroneckerNested`, `chiralPairBox`, `diracScalarPairing`). | Full 3+1D `Fin 8` / complexified `gamma2` lattice Dirac walks with explicit $2^t$ normalization tracking. |
| **2. Lattice Gauge & Topological Parity** | `FinScBox.Box.composePathNested` (non-Abelian holonomy & `wilsonSignedTraceBoxProp` gauge invariance) and `HereditaryMSet MultisetBit` ($\mathbb{Z}_2$ self-annihilation). | Multi-qubit surface/toric syndrome decoders and $SU(2)_k$ topological anyon braiding networks. |
| **3. Variational, Symplectic & Wave Dynamics** | `FinScPhysics.Variational` (`eulerLagrangeResidual`, `symplecticVerletSteps` over `PureMultiset`, `O(log n)` N-DOF `symplecticTransferBox`, sparse $N$D `evolveKleinGordon` wave stencil, `freezeTrajectoryAction`). | Multi-particle scattering and interactive UI visualizations in `Finite-Science`. |
| **4. Conservation, Networks & Thermal Proportions** | `FinScPhysics.Conservation` (Kirchhoff `[D_V, G]` -> antisymmetric `edgeCurrentBox`, doubly-stochastic `isMagicBoxOn` kernels, `ensembleGramBox` / `ensembleCoherenceDeficit`, `exp`-free homogenized Gibbs `partitionHomog` / `gibbsLevelShare` / `meanEnergyProp` directly over `PureMultiset`). | Universal Clifford+T ($n = 8$), QFT / MUBs, and Bell/CHSH ($2\sqrt{2}$) circuits over finite phase rings. |
| **5. No-Cloning & Non-Perturbing Observation** | `ClosedBox ctx s` (`App1` `QTT 1` handle in `FinScSpace.Dynamics.ClosedUniverse`) and `ExternalLens` / `PureObservation` (`observeLinearWith` with `QTT 0` `uOut = uIn` proof in `FinScBox.Lenses`). | — (Already enforced at compile time across Layers 1–4.) |

### 2.4 Compatibility with Experimental Observation
Is a strictly finitist, nested-`Box` multiset calculus compatible with empirical observations? Yes—with a sharp operational distinction between finite detector resolution and unobservable continuum precision:
Density of Rational Triples & Nested-`Box` Frames:
`QuadraticTriple` (`pythPowerTriple`) and nested-`Box` / `frameActionBox` compositions over `BoxInt` approximate continuous rotations and Lorentz boosts to arbitrary finite resolution with zero `Double`/`Float` drift.
Exact Rational Observables (`Proportion` & `evalHomogPolyHMSet`):
Rather than irrational probabilities or transcendental `exp()`/`sqrt()` weights, observables are expressed as division-free `Proportion`s (`[num : den]`) and homogenized Goh/Gibbs polynomials (`evalHomogPolyHMSet`, `gibbsLevelShare`), governing finite experimental frequency ratios exactly.

### 2.5 Divergence From Standard Textbook Physics
The system makes two sharp structural commitments that differ from continuum textbooks—and directly reflect the Power of Limits:
No Infinite-Precision Continuous Angles or Continuum Manifolds:
Only exact rational triples, nested-`Box` frames, and discrete `Space n` / `HereditaryMSet` coordinates exist fundamentally; continuous symmetries are finite-resolution limits.
Finite Observer Resolution (`GohBound` & `ExternalLens`):
Separating the blind closed system (`ClosedBox`, `App1` `NoThrow`) from the finite-horizon observer (`HorizonSpec`, `selfBoundOfHMSet`, `ExternalLens`, `BlackRedZoom`) ensures that measurement bounds and freeze-out relics (`FrozenAtHorizon`, `TopologicalRelic`) are explicit, total, and non-perturbing.

## 3. Propositions-as-Types, Proofs-as-Programs
The Curry–Howard correspondence (propositions-as-types and proofs-as-programs) establishes a direct structural bijection between constructive logic and typed functional programming: types correspond to logical propositions, terms (programs) inhabiting those types correspond to proofs, type-checking acts as mechanical proof verification, and program evaluation corresponds to proof normalization.

### 3.1 Core Logical-Computational Mappings in Idris 2

In our architecture, Idris 2 extends the classical Curry–Howard correspondence with dependent types, totality checking (`%default total`), and Quantitative Type Theory (QTT), turning physical and algebraic invariants into compile-time type guarantees:

- **Type / Proposition:** A formal specification or physical invariant (e.g., `1 u : ClosedBox ctx s` in `App1` specifies a closed, clockless linear state handle that cannot be cloned or silently dropped).
- **Program / Proof:** A concrete, terminating implementation that inhabits the type and mechanically justifies the proposition.
- **Function Type (`A -> B`):** Logical implication ($A \Rightarrow B$); transforms evidence of `A` into evidence of `B`.
- **Linear Function Type (`(1 x : A) -> B`):** Resource-sensitive linear implication ($A \multimap B$); enforces that state `x` is consumed exactly once—statically guaranteeing conservation laws, no-cloning, and linear state updates.
- **Product & Dependent Pair Types (`(A, B)` and `Subset a (\v => pred v = True)`):** Conjunction ($A \land B$) and constructive existential quantification ($\exists x \in A.\; P(x)$). Every Sterling-certified candidate packs a value together with an erased `QTT 0` witness `0 snd : pred fst = True`.
- **Sum Type (`Either A B`, `Dec P`):** Disjunction ($A \lor B$); holds a tagged witness (such as `Dec` `Yes`/`No` branches in `recognizeBy`, or `CloseOutcome` separating `CleanVacuumCollapse` from `FrozenAtHorizon`).
- **Identity Type (`x = y` / `Refl`):** Propositional equality; because `Box v k` (at any nesting depth) and `HereditaryMSet c` maintain sorted, zero-pruned AVL canonical forms (`[] = +[] - []`), algebraic identities compute directly to `Refl`.
- **Uninhabited / Empty Type (`Void` or $\bot$):** Logical falsity/contradiction; a total program returning `Void` cannot exist—allowing the type system to forbid unphysical states (such as an invalid `isCanonical*` or `isValidProportion` witness) at compile time.

### 3.2 Constructive Type Theory & Epistemology (Martin-Löf)

- **Expressive Type Systems & QTT:** Extending simple types with dependent types mirrors moving from propositional logic to higher-order predicate logic. Idris 2 adds Quantitative Type Theory (QTT), tracking `QTT 1` state linearity and erasing `QTT 0` proof witnesses at runtime.
- **Types Before Existence:** In classical set theory (ZFC), untyped sets exist first and predicates filter them post hoc. In Martin-Löf Type Theory, one cannot ask whether `x` exists or equals `y` without first specifying its type (`x : A`) and its recognition/equality rules—eliminating physical category errors (such as feeding unvalidated text past `decodeCanonicalMultiset` or cloning a `ClosedBox`) at compile time.
- **Judgments as Executable Verification:** Martin-Löf distinguished propositions (types $A$ waiting to be inhabited) from judgments (exhibiting $a : A$ or $a = b : A$). Compiling and running our Idris 2 codebase serves as an automated judgment engine verifying every conservation law, `Dec`/`Subset` witness, and `Refl` identity.

**Table 4: Programming, Logic, and Physics Lenses**

| Lens | What a Type (`A`) Represents | What an Inhabited Term (`x : A`) Represents |
| :--- | :--- | :--- |
| **In Programming** | Data contract, memory layout & `QTT 0` erasure boundary | Well-typed, terminating executable code |
| **In Logic** | Constructive mathematical proposition | Verified proof witness (`Refl` / `Dec` / `Subset`) |
| **In Physics** | Conserved state space & causal constraint | Valid, locality-respecting physical state or evolution |

### 3.3 Wildberger’s Recognition & Sterling Definitions in Idris 2

Just as Martin-Löf argues that rules of meaning and judgment precede ontology, Norman Wildberger argues that finite operational rules of symbol manipulation precede mathematical ontology:

- **Admissible Expressions & Sterling Recognition (`Dec` / `Subset`):** Before any object exists, a terminating mechanical rule must decide whether an inscription is well-formed (e.g., `[[], []]` is a valid natural number, whereas `[[], [[]]]` is a valid `HereditaryMSet` polynumber but not a natural number, and `[[],, []]` is syntactically invalid). In our codebase, `recognizeBy` and `toSubsetBy` lift total boolean recognizers (`isCanonicalBox`, `isCanonicalHMSet`, `isCanonicalNestedBox`, `isValidHorizonSpec`, `isValidProportion`) into constructive `Dec` and `QTT 0`-erased `Subset` witnesses—rejecting non-terminating definitions such as unbounded Goldbach-style searches.
- **Radical Finitism (`%default total`):** Wildberger excludes not only completed infinities ($\aleph_0, \mathbb{R}$) but also unbounded potential infinities; every `HereditaryMSet` and `TimeStream` evaluation is bounded by structural nesting depth or an explicit `GohBound` horizon.
- **Boundary Separation (Escaping Gödel’s Catch):** Unlike unrestricted self-referential meta-interpreters (such as Hehner’s unquoter $I$, where $Q = \text{"}\neg I\;Q\text{"}$ yields $I\;Q = \neg I\;Q$), Idris 2 strictly separates passive serialized text, certified canonical types, and pure evaluation—forbidding self-referential unquoting and ensuring `%default total` termination.
- **Division of Labour:** Idris 2’s QTT type system governs process, resource linearity (`ClosedBox`), and proof erasure (`QTT 0`), while nested `Box v k` and `HereditaryMSet c` govern unordered, zero-pruned spatial/algebraic state (`[] = +[] - []`) together with parent–child non-commutativity.

### 3.4 Parent–Child Nested `Box`, `hyperOp` Non-Commutativity & $M_{\text{diag}}$ / $M_{\text{off}}$

Pairing Idris 2 QTT with a single polymorphic AVL container (`Box v k`, nested as `Box (Box v b) a` for bilinear operators and `HereditaryMSet c = MkHMSet (Box c (HereditaryMSet c))`)—and removing separate symmetry-tagged matrix wrappers—resolves the tension between unordered multiset addition and non-commutative operator algebra cleanly:

1. **Structural Equality (`Box v k` & `HereditaryMSet c`):** Every `Box v k` (arbitrarily nested via `ZeroGroup v` and `MultisetLinear c v`) is a sorted, height-cached, zero-pruned AVL tree (`BoxLeaf` as unique zero), with `Eq` and `Ord` walking left spines via zero-allocation `BoxZipper`s and `sameShapeBoxEqual`.
2. **Polarity Cancellation (`[] = +[] - []`, `DualChannelView` & `AntiBoxView`):** Signed `BoxInt` (and `SignedBit`) weights annihilate automatically at shared keys (`deleteRootBoxNode`), while `DualChannelView` exposes `+` and `-` channels on demand with zero extra storage.
3. **Non-Commutativity from Parent–Child Nesting & `hyperOp` (`*` vs. `^`):** On a single unordered level (`addBox` / `+`), insertion order disappears; as soon as multisets nest as parent–child layers (`u >< w` / `tensorNested` generating `Box (Box v b) a` over parent row `a` and child column `b`, `composeNested`, and `hyperOp` nesting in `HereditaryMSet`), ordering between parent and child induces genuine non-commutativity without extra wrapper types (`u >< v /= v >< u`, `transposeNested (u >< v) == v >< u`). Likewise, whereas `-m` negates outer parent multiplicities, `hyperOp 2` (`caretHMSet`, `^`) acts inside children: `scaleChildrenHMSet (-1) m = m ^ [[-1]]` negates inner child exponents so $x \cdot (x \widehat{\cdot} [[-1]]) = 1$ and $R \cdot T = (T \widehat{\cdot} [[-1]]) \cdot R$. On light-cone coordinates `[u, v]`, `caretNestedHMSet` (`partitionNullInteriorHMSet (caretHMSet a b)`) separates null diagonal terms ($u \cdot v = []$, massless lightlike rays) from non-null interior intervals ($u \cdot v \neq []$, timelike/spacelike coupling).
4. **General $\mathbb{Z}_2$ Bipartite Sectoring & `2 × 2` Dihedrons as a Two-Key Special Case:** Over arbitrary `Ord k` (`Fin 3`, `Space n`, `PureMultiset`), vertex-parity grading (`filterNestedBox`) separates same-parity ($E$) from opposite-parity ($O$) blocks and satisfies all four $\mathbb{Z}_2$ multiplication laws ($E \cdot E \subseteq E$, $O \cdot O \subseteq E$, $E \cdot O \subseteq O$, $O \cdot E \subseteq O$), while symmetric/antisymmetric builders (`isSymNested`, `isAntisymNested`, `setMirroredEdge`, `addAtMirroredEdge`, `fromListMirroredNested`) derive from `transposeNested`. On any two-key chart (`Fin 2` or `PureMultiset` `BoxNat`-style keys `{[], [[]]}`), equal parity coincides with key equality, so parity grading collapses to diagonal/off-diagonal `partitionDiagOffNested`. Wildberger’s `2 × 2` Dihedron (`unitMatJ`, `dihedron`, `adjugate`) and `D (x) D` quaternion units (`quatUnitI/J/K`) therefore live downstream in Layer 4 `FinScPhysics.GaugeSpin` (explained and verified in `FinSc-Physics-Wiki` [`DihedronGeneralAlgebraSpec.md`](../../../FinSc-Physics-Wiki/Library/Wiki/DihedronGeneralAlgebraSpec.md)), alongside 4×4 Clifford/Dirac generators and `3 × 3` Regge Gram kernels (`FinScSpace.Geometry.Affine`).

### 3.5 Algebraic Economy, Proof-Theoretic Boundaries & Canonical Identity

With just two foundational rules—reentrant parent–child nesting (`Box v k` / `HereditaryMSet c`, bounded by cached `hmDepth`) and eager zero-pruning (`[] = +[] - []`, keeping `BoxLeaf` as the unique canonical zero)—our architecture bootstraps natural numbers, `BoxInt` rings, division-free `Proportion`s, Goh spread polynomials (`spreadZHMSet`, `gohPsiFactor`), nested-`Box` frames, and `QTT 1` linear dynamics (`ClosedBox`, `PureObservation`) inside a decidable, confluent fragment (avoiding Gödel/Rice undecidability).

**Table 5: Identity vs. Equality in Idris 2**

| Layer | Mechanism in Idris 2 | Role in `FinSc-Box` -> `FinSc-Physics` |
| :--- | :--- | :--- |
| **Raw AST / Unvalidated Input** | `BoxNode` / `MkHMSet` | External or deserialized candidates before Sterling boundary recognition. |
| **Sterling Recognition** | `recognizeBy isCanonical*` / `toSubsetBy` | Lifts total boolean invariants (`isCanonicalBox`, `isCanonicalHMSet`, `isCanonicalNestedBox`, `isValidProportion`, `isValidHorizonSpec`) into `Dec` / `Subset` witnesses. |
| **Canonical Representation** | `a = b` (`Refl`) & `Eq` (`BoxZipper`) | Eagerly sorted, zero-pruned AVL trees (arbitrarily nested) where algebraic identities compute directly to `Refl`. |

## 4. Sparse Support & Canonical Normalization

### 4.1 What Zero-Pruned Support Accomplishes

**Table 6: Effects of Zero-Pruned Support**

| Mechanism | Effect on the System |
| :--- | :--- |
| **Sparse Representation** | Instead of carrying dense grids of zero-valued cells, `Box v k` (at any nesting depth) stores only non-zero entries. Uninhabited space costs zero memory (`BoxLeaf` = vacuum). |
| **Sterling Boundary Certification** | `isCanonicalBox`, `isCanonicalHMSet`, `isCanonicalNestedBox`, and `isCanonicalEvolutionState` certify sortedness, AVL balance, antisymmetry/symmetry invariants, and zero-pruning via `Dec` / `Subset` (`recognizeBy` / `toSubsetBy`). |
| **Canonical Uniqueness** | Pruning `zeroWeight` at every insertion/combination eliminates "ghost zeros" (`+x - x = []`), ensuring every state has a unique sparse canonical form (`Refl`). |
| **Strict `c = 1` Locality & No External Clock** | Interactions occur exclusively at shared coordinates and 1-hop links inside `ClosedBox` (`App1`), while observer time cutoffs (`HorizonSpec`, `GohBound`) remain external in `FinSc-Lens`. |

### 4.2 How This Fits Into the "Power of Limits" Framework

Zero-pruned sparse support (`BoxLeaf`), `DualChannelView` polarity splitting, and external `HorizonSpec` / `GohBound` cutoffs directly reinforce our core "Power of Limits" design principle:
- **No empty ambient container or external clock:** Just as Wildberger avoids assuming a completed infinite background set ($\mathbb{N}$) or continuous plane ($\mathbb{R}^2$) before constructing finite boxes, zero-pruned support means spatial geometry never assumes an infinite or bloated canvas—space is defined purely by active `AxisBasis` / `Box` keys, interactions occur exclusively at local co-located coordinates or 1-hop links, and closed evolution advances via clockless `App1` `QTT 1` transitions (`ClosedBox`).
- **Causal & polarity invariance via support splitting:** Zero-pruned polarity cancellation (`[] = +[] - []`, exposed via `DualChannelView`) and nested `Box` sectoring (`partitionDiagOffNested`, `diagNested`, `offDiagNested`, `quadranceOf`, `loadBox`) turn destructive interference, `c = 1` causal locality, and exact conservation into derived algebraic invariants—without introducing complex numbers ($\mathbb{C}$) or continuous manifolds.
- **Fast, Decidable Equality in Idris 2 (`Refl`):** Comparing two arbitrarily nested `Box` or `HereditaryMSet` values reduces to comparing sorted, zero-pruned AVL trees (`sameShapeBoxEqual` and left-spine `BoxZipper`s), so algebraically equivalent expressions normalize directly to `Refl`.

### 4.3 What Areas of Mathematics Are Eliminated by Our Choices

Because we enforce strict finitism, decidable Sterling recognition (`recognizeBy` / `toSubsetBy`), zero-pruned nested-`Box` & `HereditaryMSet c` support, and Idris 2 totality (`%default total`), entire branches of traditional mathematics are excluded by design:

| Eliminated Area of Math | Which Constraint Eliminates It | Why It Cannot Exist in Our System |
| :--- | :--- | :--- |
| **1. Transfinite Set Theory & Cardinal Arithmetic** ($\aleph_0, \aleph_1$, ZFC) | Strict Finitism + `%default total` Termination | Completed infinite sets have no finite symbolic inscription and cannot be recognized or compared in finitely many steps. |
| **2. Classical Real Analysis & Continuum Calculus** ($\mathbb{R}$, Dedekind cuts, $\varepsilon$-$\delta$ limits) | Zero-Pruned `Box` Support + `Proportion` | Arbitrary real numbers require infinite Cauchy sequences; equality of general computable reals is undecidable (replaced by `BoxInt` and division-free `Proportion`). |
| **3. Non-Constructive Existence Proofs** (LEM, Axiom of Choice, Zorn's Lemma) | Idris 2 Constructive Type Theory + `Dec` / `Subset` | One cannot assert that a point or object exists without exhibiting a finite constructive value or `Dec` witness. |
| **4. General Undecidable Algebra** (Arbitrary group presentations, word problems) | Sorted, Zero-Pruned AVL `Box` / `HereditaryMSet` | Arbitrary quotient structures lack a terminating normalizer to a unique canonical form (`Refl`). |
| **5. Turing-Complete / Non-Terminating Computation** (`while` loops, $\mu$-recursion) | Idris 2 `%default total` + Inductive Well-Founded Nesting | Any function whose termination cannot be structurally verified on finite Inductive depth is rejected at compile time. |
| **6. Measure Theory & Continuous Probability** (Lebesgue integration, continuous PDFs) | Finite Zero-Pruned Support + `QTT 1` Conservation | Relies on uncountable $\sigma$-algebras rather than finite `BoxInt` multiplicities and exact rational `Proportion` / `gibbsLevelShare` ratios. |

## 5. Part II — Goh Spread Factorization, Horizons & The Four-Layer Stack

In Part I, we showed that our Idris 2 core executes purely on parent–child nested `Box v k` (`Box (Box v b) a` and `HereditaryMSet c`), zero-pruned polarity cancellation (`[] = +[] - []`, viewed via `DualChannelView` / `AntiBoxView`), and the `hyperOp` ladder (`+`, `*`, `^`)—requiring zero complex numbers ($\mathbb{C}$), zero floating-point arithmetic, and zero external clocks. In Part II, we trace how Goh spread polynumbers, intrinsic horizon bounds, rational chromogeometry, and physical conservation laws are organized across the four-layer dependency DAG:

```text
FinSc-Box       (Layer 1: Pure Nested Box, HereditaryMSet, GohBound, Lenses, Dec/Subset)
    │             └── Verified by FinSc-Box-Wiki
    ▼
FinSc-Space     (Layer 2: Geometry.{Affine, Projective} + Blind Dynamics — App1, NoThrow)
    │             └── Verified by FinSc-Space-Wiki
    ▼
FinSc-Lens      (Layer 3: Non-Perturbing Horizons, Proportion Readouts & BlackBoxLab)
    │             └── Verified by FinSc-Lens-Wiki
    ▼
FinSc-Physics   (Layer 4: Variational, GaugeSpin, Conservation — 0 Extra Data/Record Types)
                  └── Verified by FinSc-Physics-Wiki
```

**Table 7: Core Algebraic Primitives & Idris 2 Module Map**

| Layer | Module | Core Primitives & Verified Theorems |
| :--- | :--- | :--- |
| **Layer 1** | `FinScBox.Interfaces`, `FinScBox.Box`, `FinScBox.HereditaryMSet` | `Box v k` (`BoxLeaf` / `BoxNode`), `ZeroGroup v`, `MultisetLinear c v`, `HereditaryMSet c`, `PureMultiset`, `fromSeqBox`, `disjointBox`, `filterNestedBox`, `mapPruneNestedBox`, `det`, `detOn`, `partitionDiagOffNested`, `composeNested`, `kroneckerNested`, `hyperOp`, `caretNestedHMSet`, `balancedDipoleHMSet`, `scaleChildrenHMSet`, `spreadZHMSet`, `gohPsiFactor`, `evalHomogPolyHMSet`, `GohBound`, `selfBoundOfHMSet`, `TimeStream`, `SolidifiedStream`, `recognizeBy`, `toSubsetBy` |
| **Layer 1** | `FinScBox.Views`, `FinScBox.BlackRedZoom`, `FinScBox.Lenses` | `DualChannelView`, `AntiBoxView`, `zoomTime`, `zoomSpace`, `ExternalLens`, `PureObservation`, `observeLinearWith`, `composeExternalLens` |
| **Layer 2** | `FinScSpace.Geometry.Affine`, `FinScSpace.Geometry.Projective` | `AxisBasis k`, `Space n`, `blueMetric`, `redMetric`, `greenMetric`, `gramMatrix`, `archimedesQuadrea`, `Proportion`, `spreadBetween`, `crossBetween`, `frameActionBox`, `householderMatrixOn`, `reflectVector`, `classifyPlaneOn`, `prfGeneralDetAndPlanarClassification`, `prfGeneralZ2AndCaretLaw` |
| **Layer 2** | `FinScSpace.Dynamics.Evolution`, `ClosedUniverse`, `HereditaryUniverse` | `EvolutionState k` (`Box (Box (Box BoxInt k) k) StateChannel`), `ClosedBox ctx s` (`App1`, `NoThrow`, `QTT 1`), `stepDynamicsWith`, tag-free 5-shape root codec |
| **Layer 3** | `FinScLens.Horizons`, `FinScLens.Measurements`, `FinScLens.Lab` | `HorizonSpec`, `CloseOutcome` (`CleanVacuumCollapse` / `FrozenAtHorizon`), `TopologicalRelic`, `freezeGohSpreadStream`, `QuadSummary`, `BandProbe`, `ReggeVertexReport`, `BlackBoxLab` |
| **Layer 4** | `FinScPhysics.Variational`, `GaugeSpin`, `Conservation` | `eulerLagrangeResidual`, `symplecticVerletSteps`, `symplecticTransferBox`, `evolveKleinGordon`, `diracGamma0/1/2/5`, `chiralPairBox`, `composePathNested`, `nodalCurrents`, `isMagicBoxOn`, `ensembleGramBox`, `ensembleCoherenceDeficit`, `gibbsLevelShare` |

### 5.1 Goh / Cigler–Herbig Spread Polynumbers (`spreadZHMSet`, `gohPsiFactor`, `evalHomogPolyHMSet`)

In Wildberger’s rational trigonometry and Goh’s finite-horizon spread algebra, continuous trigonometric harmonics ($\sin^2(n\theta)$) are replaced by exact integer-coefficient spread polynomials $S_n(s)$ and their irreducible Cigler–Herbig spread divisors $\Psi_d(x)$ (`FinScBox.HereditaryMSet`):

- `spreadZHMSet n : PureMultiset` constructs the degree-$n$ Goh spread polynumber directly inside `PureMultiset` (`HereditaryMSet BoxInt`) with zero floating-point numbers.
- `gohPsiBoxUpTo n` and `gohPsiFactor d` extract irreducible Cigler–Herbig factors $\Psi_d(x)$ dividing $S_n(s)$.
- `evalHomogPolyHMSet deg p num den : BoxInt` evaluates the homogenized polynomial $\text{den}^{\text{deg}} \cdot P(\text{num} / \text{den})$ purely in `BoxInt`.

On any Pythagorean `QuadraticTriple` $(a, b, r)$ generated by `pythPowerTriple k m0` ($a^2 + b^2 = r^2$), the homogenized Goh evaluation at $s_1 = 4b_1^2 / r_1^2$ recovers the $k$-th power quadrance $4b_k^2$ identically—verified at compile time by `FinScLens.Horizons.prfPythPowerMatchesSpreadZ28 : ... = True` (`Refl`).

**Comparative Note on Cyclotomic Correspondence:**
In complex-number presentations, periodic boundary polynomials $x^n - 1$ factor into cyclotomic polynomials $\Phi_d(x)$ over $\mathbb{Z}[\zeta_n]$. In our finitist architecture, the primary algebraic engine is the real/observable Goh spread factorization (`spreadZHMSet`, `gohPsiFactor`) paired with `HereditaryMSet` (`[] = +[] - []`), rather than runtime $\Phi_n$ box-rewriting or $\mathbb{Z}[\zeta_n]$ quotient rings. The cyclotomic polynomials $\Phi_d$ correspond to the complexified phase-circle counterpart of $\Psi_d$, noted here for comparison without being required as a core runtime dependency.

In particular, finite Clifford/quaternion steps up through phase order $n = 4$ ($90^\circ$ / `quatUnitI/J/K`) generate a closed 24-element octahedral symmetry subgroup in $SO(3)$ (classically simulable under Gottesman–Knill), whereas advancing to phase order $n = 8$ ($\zeta_8 = e^{i\pi/4}$, $\Phi_8(x) = x^4 + 1$, adjoining $\pi/8$ rotations to Clifford gates) generates a **dense** subgroup of $SU(2)$ approximating any continuum unitary to arbitrary precision $\epsilon$ in polylogarithmic word length $O(\log^c(1/\epsilon))$ (Solovay–Kitaev), while integer `QuadraticTriple` compositions already supply dense rational rotations over `BoxInt` without $\sqrt{2}$:

**Table 8: Structural Bridge Across Nested-`Box`/Goh Algebra, Cyclotomic Order-$n=8$ Correspondence, and Continuum Physics**

| Computational / Physical Role | Active Nested-`Box` & Goh Algebra (`FinSc-Box` $\to$ `FinSc-Physics`) | Cyclotomic Order-$n = 8$ Correspondence ($\Phi_8(x) = x^4 + 1$, Future) | Standard Continuum Physics ($SU(2) / \mathbb{R}^{3,1}$) |
| :--- | :--- | :--- | :--- |
| **Elementary Phase / Step Generator** | `QuadraticTriple`, `frameActionBox`, `symmetricMotionTick` (`(x^(-1) + 1)(x + 1)`), `hyperOp` (`+`, `*`, `^`) | 8th-root phase unit $\zeta_8$ ($\pi/8$ $T$-gate + Hadamard over $\mathbb{Z}[\zeta_8]$) | Continuous Lie generator $e^{i\theta}$, $\theta \in \mathbb{R}$ |
| **Stepwise State Expansion *(Unfold)*** | `TimeStream` (`MkTimeStream` emitting `StreamYield \| StreamSkip \| StreamDone`) + `ClosedBox` `stepDynamicsWith` | Repeated phase/gate word generation reduced modulo $\Phi_8(x)$ | Continuous unitary evolution $U(t) = e^{-iHt}$ / ODE flow |
| **Observable Reduction *(Fold)*** | `foldBox`, `foldMapBox`, `traceNested`, `det`, `Proportion`, `evalHomogPolyHMSet` | Coefficient / parity reduction over $\mathbb{Z}[\zeta_8]$ | Trace, inner product, determinant, $\int \psi^* \hat{O}\psi$ |
| **Fused Expand–Reduce *(No Intermediate List)*** | `freezeStateStreamWith`, `freezeTimeStreamWith`, `freezeGohSpreadStream`, `powWith`, left-spine `BoxZipper` | Bounded-depth gate word compression directly into final amplitude readout | Path integral / spectral integration collapsed to boundary observable |
| **Horizon / Continuum Approximation Guarantee** | Dense rational `QuadraticTriple` / `frameActionBox` compositions + intrinsic `GohBound` (`selfBoundOfHMSet`) freeze-out | Order-$8$ Clifford+T density in $SU(2)$ ($O(\log^c(1/\epsilon))$ scaling via Solovay–Kitaev) | Exact continuous $SU(2)/SO(3)$ manifolds ($\mathbb{R}, \mathbb{C}$) |

### 5.2 Intrinsic `GohBound`, `Time` Horizons & Stream Freeze-Out (`FinSc-Box` & `FinSc-Lens`)

Rather than attributing internal clocks to particles or allowing unbounded `OpenFuture` / `BilateralTime` reductions, temporal bounds are derived intrinsically from active multiset structure and enforced externally at Layer 3 (`FinScLens.Horizons`):

- `selfBoundOfHMSet : MultisetWeight c => HereditaryMSet c -> (AnyGohBound, Nat)` derives `cap = nnz + S maxDeg` and `gohBoundNat cap` holistically from support cardinality and maximum nesting depth.
- Exhaustive `Time` classification (`StaticTime`, `BoundedTime`, `RetroTime`, `WindowedTime`, `OpenFuture`, `BilateralTime`) pairs with `TimeStream` and fueled `freezeStateStreamWith` / `freezeTimeStreamWith -> SolidifiedStream` (transitioning to `StaticTime (- cast g) (cast cap)`, certified `isValidTime` for all `g, cap : Nat`).
- `HorizonSpec`, `FrozenAtHorizon`, `CleanVacuumCollapse`, `TopologicalRelic` (`HereditaryMSet MultisetBit`), and `freezeGohSpreadStream` freeze bounded causal streams into static, quenched relics without perturbing the inner system.
- `BlackRedZoom` (`zoomTime`, `zoomSpace`) and `ExternalLens` / `PureObservation` (`observeLinearWith`, `composeExternalLens` in `FinScBox.Lenses`) keep observer scale/time shifts strictly external with a `QTT 0` non-perturbation proof `0 same : uOut = uIn`.

## 6. Layer 2 (`FinSc-Space`) — Rational Chromogeometry, Nested-`Box` Frames & Blind `ClosedBox` Dynamics

### 6.1 Chromogeometry, Spread/Cross/Triple-Spread Laws & Intrinsic Regge Curvature (`FinScSpace.Geometry`)

Over `Box BoxInt (Space n)` (the free polynomial ring $\mathbb{Z}[x_0, \dots, x_{n-1}]$ via `polyVar`), `FinScSpace.Geometry.Affine` and `FinScSpace.Geometry.Projective` prove Wildberger’s fundamental laws universally at compile time (`QTT 0` `Refl`):

- **Universal Archimedes & Triple Quad Laws (`Affine`):** `prfArchimedesSymmetryUniversal` and `prfTripleQuadUniversal` verify $A(q_1, q_2, q_3) = 4q_1q_2 - (q_1 + q_2 - q_3)^2$ and $A(d_1^2, d_2^2, (d_1+d_2)^2) = 0$ identically over $\mathbb{Z}[d_1, d_2]$.
- **Three-Fold Chromogeometric Quadrea Theorem (`Affine`):** `prfThreeFoldQuadreaUniversal` proves $A_{\text{Blue}} = -A_{\text{Red}} = -A_{\text{Green}}$ over $\mathbb{Z}[x_1, y_1, x_2, y_2]$ under `blueMetric`, `redMetric`, and `greenMetric`.
- **Universal Spread, Cross & Triple-Spread Laws (`Projective`):** `prfSpreadAndCrossLawUniversal` proves the Spread and Cross Laws over $\mathbb{Z}[g_{11}, g_{12}, g_{22}]$ for arbitrary symmetric bilinear metrics, while `prfTripleSpreadBlueAndRedUniversal` proves the Triple-Spread Law simultaneously in Blue (Euclidean) and Red (Minkowski velocity addition) geometries over $\mathbb{Z}[u, v]$.
- **Metric Frames, General $\mathbb{Z}_2$ Grading & `caretNestedHMSet` (`Projective`):** `frameActionBox` parameterizes `SO(3; Q)` (`blueMetric`) and `SO(1,2; Q)` (`redMetric`) directly over nested `Box`, alongside coordinate-free `classifyPlaneOn` (`CausalLorentzType`), `filterNestedBox` $\mathbb{Z}_2$ bipartite grading collapsing to `partitionDiagOffNested` on two-key charts (`prfGeneralDetAndPlanarClassification`, `prfGeneralZ2AndCaretLaw`), and `HereditaryMSet` `scaleChildrenHMSet (-1)` / `caretNestedHMSet` light-cone null/interior pairing (with `Fin 2` Dihedron & `D (x) D` quaternion realizations specialized downstream in `FinScPhysics.GaugeSpin`).
- **Intrinsic Regge Curvature (`Affine`):** `gramFromEdgeQuadrances` and `FinScBox.Box.det` compute exact vertex curvature (`> 0` spherical, `0` flat, `< 0` saddle) directly from symmetric edge-quadrance nested `Box`es.

### 6.2 Blind `c = 1` Local Evolution & `ClosedBox` (`FinScSpace.Dynamics`)

- `EvolutionState k` is a unified nested `Box (Box (Box BoxInt k) k) StateChannel` indexing `PolChan` (`polarityBox`), `LoadChan` (`loadBox`), and `ThrottleChan` (`throttleBox`), inheriting `Eq`, `Ord`, `Show`, `Semigroup`, `Monoid`, `ZeroGroup`, and `MultisetAlgebra BoxInt` directly from `Box`.
- `ClosedBox ctx s` (`Control.App.App1`, `NoThrow`, `QTT 1` linear handle) enforces no-cloning and clockless evolution across both `Space n` and the tag-free 5-shape `HereditaryUniverse` root codec (`packEvolutionStateToRoot` / `unpackRootToEvolutionState`).

## 7. Layer 3 (`FinSc-Lens`) & Layer 4 (`FinSc-Physics`) — Observables & Physical Laws

### 7.1 Non-Perturbing Horizons & `BlackBoxLab` (`FinSc-Lens`)

`FinScLens.Measurements` computes external `Proportion`, `QuadSummary` (`Box BoxInt QuadChannel`), `BandProbe`, and $n$-spoke `ReggeVertexReport` readouts (`fieldCoreQuadranceShare`, `measureBandAxis`, `bandsEqualInBox`, `observeReggeVertexStar`), while `FinScLens.Lab.BlackBoxLab` executes uniform A/B parity audits between `Space n` (`flatLab`) and `PureMultiset` (`hereditaryLab`).

### 7.2 Distilled Algebraic Physics Laws (`FinSc-Physics`)

Built with **zero extra `data`/`record` types** directly atop Layers 1–3 (`FinScPhysics`), Layer 4 encodes six physical law families across three compact modules:

1. **Discrete Variational Mechanics & Sparse Wave Stencils (`FinScPhysics.Variational`):**
   - Discrete Euler–Lagrange residual $g \cdot (q_{t+1} - 2q_t + q_{t-1}) + \nabla V(q_t)$ (`eulerLagrangeResidual`), canonical Noether momentum (`canonicalMomentum`), exact integer kick–drift–kick symplectic Verlet (`symplecticVerletSteps` over `ZeroGroup`/`PureMultiset`), `O(log n)` N-DOF harmonic transfer nested `Box` (`symplecticTransferBox` via `kroneckerNested` and `idNestedOn` with $\det M = 1$ verified universally over $\mathbb{Z}[\Delta t, k]$ by `prfSymplecticTransferDetOneUniversal`), `GohBound` trajectory action freeze-out (`freezeTrajectoryAction`), and sparse $N$D `evolveKleinGordon` wave stencils (`prfKleinGordonLightConeAndReversibility`).
2. **Clifford/Dirac Nested-`Box` Algebra & Lattice Gauge Holonomy (`FinScPhysics.GaugeSpin`):**
   - `2 x 2` spinor Dihedron & `D (x) D` quaternion realizations (`unitMatJ`, `dihedron`, `adjugate`, `quatUnitI/J/K`, `prfSpinWignerThomasPrecession`, `prfQuaternionTensorAlgebra`), sparse 4×4 Clifford/Dirac generators (`diracGamma0`, `diracGamma1`, `diracGamma2`, `diracGamma5`) built via `kroneckerNested` (`prfCliffordDiracAlgebra`), chiral double-cover action (`chiralPairBox`, `diracScalarPairing`, `prfChiralSpinorLorentzInvariant`), non-Abelian lattice gauge Wilson-loop holonomy (`composePathNested`, `wilsonSignedTraceBoxProp`, `prfNonAbelianWilsonLoopInvariance`), and the general-vs-`Fin 2` bridge in [`DihedronGeneralAlgebraSpec.md`](../../../FinSc-Physics-Wiki/Library/Wiki/DihedronGeneralAlgebraSpec.md).
3. **Kirchhoff Conservation, Magic Coarse-Graining & `exp`-Free Gibbs Proportions (`FinScPhysics.Conservation`):**
   - Reciprocal network edge currents via the commutator $[D_V, G]$ (`edgeCurrentBox`, `nodalCurrents`), guaranteeing $\sum_p I_p = 0$ and positive Joule dissipation $V^T I$ (`prfKirchhoffAndDissipation`).
   - Doubly-stochastic ("Magic") coarse-graining kernels (`isMagicBoxOn`, closed under `composeNested` in `prfMagicBoxScaleComposition`).
   - Ensemble chromogeometric coherence deficit $(\sum Q_{\text{Blue}})^2 - ((\sum Q_{\text{Red}})^2 + (\sum Q_{\text{Green}})^2) \ge 0$ (`ensembleCoherenceDeficit`, `ensembleGramBox` via `v >< v`) and `exp`-free homogenized Gibbs partition shares `gibbsLevelShare` / `meanEnergyProp` (`prfGibbsLimitsAndNormalization`) paired with passive `homogPolyLens : ExternalLens PureMultiset BoxInt`.

(`Finite-Science` remains on disk as a lean top-of-stack facade reserved for an eventual application/UI shell.)

## 8. Physical Consequences and Philosophical Synthesis

### 8.1 Core Physical Consequences

- **A. Emergence of Discrete Dimension (`0D -> ND`):** Opposing polarities at shared coordinates annihilate (`[] = +[] - []`), whereas separated `+1` and `-1` entries refuse to annihilate across distinct coordinates, forcing spatial structure (`AxisBasis`).
- **B. Compile-Time Conservation & No-Cloning:** `App1` `QTT 1` linearity on `ClosedBox` and `PureObservation` forbids cloning or silently dropping closed states.
- **C. Finite-Speed `c = 1` Causality & Intrinsic Curvature:** `loadBox` / `throttleBox` enforce 1-hop light-cone causality (`bandsEqualInBox`) and induce non-zero intrinsic Regge curvature (`det`).
- **D. Elimination of UV Divergences:** With zero-pruned finite `Box` / `HereditaryMSet` support and division-free `Proportion` / `evalHomogPolyHMSet` arithmetic, continuum infinities ($\Delta x \to 0$) and floating-point drift cannot arise.

## 9. Conclusion: Executable Physics Through Deliberate Limits

By replacing completed continuum infinities ($\mathbb{R}^{3,1}$, $\mathbb{C}$, external clocks, and floating-point approximations) with a single parent–child nested `Box v k` / `HereditaryMSet c` + `hyperOp` algebra in `%default total` Idris 2, our four-layer stack (`FinSc-Box -> FinSc-Space -> FinSc-Lens -> FinSc-Physics`) achieves decidable canonical equality (`Refl`), Sterling `Dec`/`Subset` boundary certification (`recognizeBy`/`toSubsetBy`), `QTT 1` state linearity (`ClosedBox`, `PureObservation`), `GohBound` finite-horizon freeze-out, and machine-verified physical laws—all verified across the four companion `*-Wiki` suites with zero runtime proof overhead (`QTT 0`).

## Future Directions

1. **Full 3+1D & Multi-Particle Scattering Extensions:** Scaling `FinScPhysics.Variational` and `FinScPhysics.GaugeSpin` to multi-body lattice scattering and complexified `Fin 8` Dirac walks (`diracGamma3`) with explicit $2^t$ normalization tracking.
2. **Finite Quantum Information Circuits:** Implementing discrete Clifford+T ($n = 8$), QFT/MUBs, surface/toric syndrome decoders, and Bell/CHSH correlation protocols cleanly atop nested `Box` and `Proportion`.
3. **Top-of-Stack Application Shell (`Finite-Science`):** Building an interactive visualization and experiment runner on top of `FinSc-Physics` and `FinScLens.Lab`.

## Appendix A: Reproducibility & Automated Verification

Every theorem, Sterling recognizer, and dynamical audit cited in this paper is directly executable in Idris 2 (`>= 0.8.0`, Chez Scheme backend) via the workspace verification script:

```bash
# Clean topological build + install of all 4 libraries and parallel execution of all 4 *-Wiki suites
/var/home/justin/Projects/.agents/skills/finsc-verify/scripts/verify-stack.sh --from box --clean
```

Individual layer suites (`finsc-box-wiki`, `finsc-space-wiki`, `finsc-lens-wiki`, `finsc-physics-wiki`) can also be built and executed independently in their respective `*-Wiki` repositories.

## References

1. N. J. Wildberger, *Divine Proportions: Rational Trigonometry to Universal Geometry*, Wild Egg Books, 2005.
2. N. J. Wildberger, *Chromogeometry*, *Dihedrons*, *Box Arithmetic* / *Hereditary Multisets*, and *Goh Spread Polynomials* (Insights into Mathematics lecture series & preprints).
3. P. Martin-Löf, *Intuitionistic Type Theory*, Bibliopolis, 1984.
4. E. C. R. Hehner, *A Practical Theory of Programming*, Springer, 1993.
5. E. Brady, "Idris 2: Quantitative Type Theory in Practice," *35th European Conference on Object-Oriented Programming (ECOOP 2021)*, LIPIcs 194, 2021.
6. J. Kelly, *FinSc-Box*, *FinSc-Space*, *FinSc-Lens*, and *FinSc-Physics* (plus companion `*-Wiki` literate verification suites), Idris 2 source repositories.
