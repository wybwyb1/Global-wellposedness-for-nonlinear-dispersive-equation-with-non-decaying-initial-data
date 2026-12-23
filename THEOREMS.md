# Main Theorems and Their Lean Statements

This document maps each numbered statement of the two accompanying papers
(*the KdV paper* and *the BO paper*, both to be made public shortly) to the
Lean declaration that formalizes it, together with a description of the
statement and its type.

All results are in Lean 4, toolchain `leanprover/lean4:v4.35.0`
(Mathlib v4.35.0). The exact axiom dependencies of every declaration listed
here are recorded in `AXIOMS.md` and can be re-checked with
`scripts/check_axioms.py`.

## Notation shared by both files

`KdVNondecaying.lean` (namespace `KdVNondecaying`) provides the basic
objects reused by `BONondecaying.lean`:

| Name | Definition |
|---|---|
| `Profile` | `ℝ → ℝ`, a spatial profile |
| `Trajectory` | `ℝ → Profile`, a space-time function |
| `SmoothBounded f` | `ContDiff ℝ ⊤ f` and every derivative `iteratedDeriv j f` is bounded on `ℝ` |
| `SmoothData` | `{f : Profile // SmoothBounded f}` |
| `cbNorm m f` | `∑ j ∈ Finset.range (m+1), sSup (Set.range fun x => |iteratedDeriv j f x|)` |
| `kdvField f x` | `-iteratedDeriv 3 f x + 6 * f x * deriv f x` (sign convention of equation (1)) |
| `Section6V34.Φ` | the global smooth flow `ℝ → SmoothData → SmoothData` |

---

## 1. KdV with smooth non-decaying initial data (`KdVNondecaying.lean`)

Namespace `KdVNondecaying`. The main results are exported in
`KdVNondecaying.Section1V51`.

### Theorem 1.1 — global smooth flow, weak uniqueness, continuity, growth

Declaration:
[`KdVNondecaying.Section1V51.theorem1_1_v51 : Theorem1_1V51`]

The statement is packaged as the structure `Theorem1_1V51` with the
following fields (each field is a separate clause of Theorem 1.1):

| Field | Content |
|---|---|
| `smooth : GlobalSmoothCore` | `∀ f, SmoothBounded f → ∃! Q : Trajectory, SmoothSolution f Q`. `SmoothSolution f Q` means: every `Q t` is `SmoothBounded` (`SmoothTime`), `Q 0 = f`, and `∂_t Q = kdvField (Q t)` pointwise. |
| `weak` | Weak uniqueness in the bounded class: if `Q` is the smooth solution and `U` is a bounded weak solution on `Ioo a b` with `U t₀ =ᵐ[volume] Q t₀` at one `t₀ ∈ Ioo a b`, then `U t =ᵐ[volume] Q t` for all `t ∈ Ioo a b`. |
| `stripContinuous` | At each fixed `f : SmoothData`, each `m : ℕ`, each `T ≥ 0` and `ε > 0`, there are `M : ℕ` and `δ > 0` such that `cbNorm M (g - f) < δ` implies `cbNorm m (Φ t g - Φ t f) < ε` for all `|t| ≤ T`. |
| `boundedSets` | For `m : ℕ` and `T ≥ 0` there is `M` such that for every `B ≥ 0` there is `C ≥ 0` with: `cbNorm M f ≤ B` implies `cbNorm m (Φ t f) ≤ C` for all `|t| ≤ T`. |
| `joint` | Joint continuity: `Continuous (fun z : ℝ × SmoothData => Φ z.1 z.2)`. |
| `identity` | `Φ 0 f = f`. |
| `group` | Flow property: `Φ t (Φ s f) = Φ (t + s) f`. |
| `translation` | Translation covariance: `Φ t (shiftData y f) = shiftData y (Φ t f)`. |
| `growth : PolynomialGrowth` | For all `m : ℕ` and `ε > 0` there is `M` such that for every `B ≥ 0` there is `C > 0` with: for every smooth solution `Q` of initial data `f` satisfying `cbNorm M f ≤ B`, `cbNorm m (Q t) ≤ C * (1 + |t|)^(m + 2 + ε)` for all `t : ℝ`. |

Related proved lemma (same section): `weak_cauchy_unique_v51`, the
time-trace-zero form (`U 0 =ᵐ f` implies `U t =ᵐ Φ t f` on `Ioo a b`
containing `0`).

### Theorem 1.2 — Hölder dependence, locality, local continuity

Declaration:
[`KdVNondecaying.Section1V51.theorem1_2_v51 : Theorem1_2V51`]

Structure `Theorem1_2V51`:

| Field | Content |
|---|---|
| `holder` | For `m : ℕ` and `0 < α < 1`, there is `M` such that for every `B ≥ 0` and `T ≥ 0` there is `C > 0` with: `cbNorm M f ≤ B`, `cbNorm M g ≤ B`, `|t| ≤ T` imply `cbNorm m (Φ t f - Φ t g) ≤ C * (cbNorm (m+1) (f - g))^α`. |
| `locality` | For `m : ℕ` and `p > 0`, there is `M` such that for every `B ≥ 0` and `T ≥ 0` there is `C > 0` with: if `cbNorm M f ≤ B`, `cbNorm M g ≤ B`, `1 ≤ R`, `|t| ≤ T` and `f = g` on `[y - R, y + R]`, then `|iteratedDeriv m (Φ t f - Φ t g) y| ≤ C * R^(-p)`. |
| `localContinuous` | If `u : ℕ → SmoothData` is bounded and converges to `f` in the local jet sense (`BoundedData u f`, `LocalJetConverges u f`), then for all `m`, `T ≥ 0`, `L`, `ε > 0`, eventually in `n`, for all `t, y` with `|t| ≤ T`, `|y| ≤ L`: `|iteratedDeriv m (Φ t (u n) - Φ t f) y| < ε`. |

### Corollary 1.3 — preservation of Bohr almost periodicity

Declaration:
[`KdVNondecaying.Section1V51.corollary1_3_v51`]

```lean
theorem corollary1_3_v51 (f : SmoothData) (hf : BohrAP f.val) (t : ℝ) :
    BohrAP (Φ t f).val ∧ IsCompact (SmoothHull f) ∧ IsCompact (SmoothHull (Φ t f)) ∧
    (∃ e : SmoothHull f ≃ₜ SmoothHull (Φ t f),
      ∀ y g, e (hullShift f y g) = hullShift (Φ t f) y (e g)) ∧
    FourierBohrGroup (Φ t f).val = FourierBohrGroup f.val ∧
    (UniformLimitPeriodic f.val → UniformLimitPeriodic (Φ t f).val)
```

The six clauses state: the flow preserves Bohr almost periodicity;
the smooth hull of `f` and of its image are compact; there is a
shift-equivariant homeomorphism between the two hulls; the
Fourier–Bohr frequency group is unchanged; and uniform-limit
periodicity is preserved. This is the only KdV statement whose proof
uses the Pontryagin-duality axiom `PontryaginDual.eval_injective`.

### Theorem 1.4 — existence, uniqueness and stability in the classical C³ class

Declaration:
[`KdVNondecaying.Section1V51.theorem1_4_v51`]

```lean
theorem theorem1_4_v51 :
    (∀ f : Profile, W72 f → ∃! Q : Trajectory, ClassicalC3 f Q) ∧
    (∀ B ≥ 0, ∀ T ≥ 0, ∀ ε > 0, ∃ δ > 0,
      ∀ f g : Profile, W72Bound f B → W72Bound g B → JetClose 4 δ f g →
      ∀ Q U : Trajectory, ClassicalC3 f Q → ClassicalC3 g U →
      ∀ t, |t| ≤ T → JetClose 3 ε (Q t) (U t))
```

Here `W72 f` is the smooth initial-data class of Theorem 1.4
(`∃ B ≥ 0, W72Bound f B`), `ClassicalC3 f Q` is the classical C³
solution class on the line, and `JetClose m δ f g` measures closeness of
`m`-jets (derivatives up to order `m`). The second conjunct is the
stability estimate: close data in the 4-jet topology (`W72Bound` with
bound `B`) give trajectories that stay close in the 3-jet topology on
compact time strips.

### Theorem 1.5 — finite Sobolev phase flow and reconstruction

Declaration:
[`KdVNondecaying.Section1V51.theorem1_5_v51 (ν : ℕ) : Section9V50.Theorem1_5V50 ν`]

The structure `Section9V50.Theorem1_5V50 (ν : ℕ) : Prop` has fields:

| Field | Content |
|---|---|
| `existsUnique` | For `s : ℕ` with `ν + 160 < 2 * s`, every phase frequency `ω : PhasePoint ν` and every `u : FourierL2 ν` with `RealSobolev s u`, there is a unique `Q : ℝ → FourierL2 ν` satisfying `FinitePhaseSolution s ω u Q`. |
| `jointContinuous` | Joint continuity of the phase solution `phaseSolutionV49` in `(ω, v)` uniformly on `|t| ≤ T`. |
| `boundedSets` | Polynomial-type global bound `‖Q t‖ ≤ A * ‖u‖` on `|t| ≤ T` for bounded `‖ω‖ ≤ b`, `‖u‖ ≤ B` (`A ≥ 1`). |
| `identity` | `phaseSolutionV49 s hs ω u hu 0 = u`. |
| `groupLaw` | `phaseSolutionV49 s hs ω (phaseSolutionV49 s hs ω u hu a) _ b = phaseSolutionV49 s hs ω u hu (b + a)`. |
| `physical` | For every phase origin `θ`, with `f = physicalRestriction ω θ (finiteProfile s u)` and `U t = physicalRestriction ω θ (finiteProfile s (Q t))`: `W72 f`, `ClassicalC3 f U`, and uniqueness of `U` among classical C³ solutions with initial data `f`. |
| `actualPDE` | The phase variable satisfies the actual PDE: `phaseEncode (s - 3) (finiteProfile s (Q ·))` is differentiable with derivative `phaseEncode (s - 3) (phaseRHS ω (finiteProfile s (Q t)))`, the latter lies in `FourierHMember (s - 3)`, and is continuous in `t`. |
| `reconstruction` | For `s` with `ν + 160 < 2 * s` and `RealSobolev s u`: `finiteProfile s u` is `PhasePeriodic`, is `ContDiff ℝ 80`, has `phaseCoeff (finiteProfile s u) = rawCoeff s u`, and `phaseEncode s (finiteProfile s u) = u`. |

---

## 2. Benjamin–Ono with smooth non-decaying initial data (`BONondecaying.lean`)

`BONondecaying.lean` imports `KdVNondecaying` and opens the namespaces
`KdVNondecaying`, `KdVNondecaying.Section9V40`, `Section9V41`,
`Section9V44`, `Section9V49`, `Section9V50` (as well as the local BO
section namespaces). Results are exported in `BOv25`.

### Theorem 1.1 — global smooth flow, growth, group law, continuity

Declarations in `BOSection5V16Flow` and `BOSection5V16Continuity`:

| Declaration | Content |
|---|---|
| `BOSection5V16Flow.global_smooth_unique (f : Profile) (hf : SmoothBounded f) : ∃! Q, SmoothBOSolution f Q` | Existence and uniqueness of the global smooth BO solution in the smooth class `SmoothBOSolution`. |
| `BOSection5V16Flow.Φ_zero`, `Φ_add`, `Φ_inverse`, `Φ_translate` | The flow `Φ : ℝ → SmoothData → SmoothData` satisfies `Φ 0 f = f`, `Φ t (Φ s f) = Φ (t+s) f`, `Φ (-t) (Φ t f) = f`, and commutes with spatial translations. |
| `BOSection5V16Flow.Φ_growth` | For `m : ℕ` and `B ≥ 0` there is `C ≥ 0` such that `cbNorm (m+2) f ≤ B` implies `cbNorm m (Φ t f) ≤ C * (1 + |t|)^(m+1)` for all `t`. |
| `BOSection5V16Continuity.joint_continuity` | At each `(f, s)`, each `m` and `ε > 0`, there is `M` and `δ > 0` such that `cbNorm M (g - f) < δ` and `|t - s| < δ` imply `cbNorm m (Φ t g - Φ s f) < ε`. |
| `BOSection5V16Continuity.local_continuity` | If `u → f` in the local jet sense with uniform bounds (`BoundedData`, `LocalJetConverges`), then for all `m, T ≥ 0, L, ε > 0`, eventually `|D m (Φ t (u n) - Φ t f) y| < ε` for `|t| ≤ T`, `|y| ≤ L`. |

### Theorem 1.2 — Hölder dependence and locality of the BO flow

Declarations in `BOSection5V17Main`:

| Declaration | Content |
|---|---|
| `theorem12_holder (m : ℕ) (α : ℝ) (hα : 0 < α) (hα1 : α < 1)` | There is `M` such that for all `T ≥ 0`, `B ≥ 0` there is `C ≥ 0` with: `cbNorm M f ≤ B`, `cbNorm M g ≤ B`, `|t| ≤ T` imply `cbNorm m (flowDiff f g t) ≤ C * (cbNorm 0 (f - g))^α`. |
| `theorem12_locality (m : ℕ) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ < 3/2)` | There is `M` such that for all `T ≥ 0`, `B ≥ 0` there is `C ≥ 0` with: if `cbNorm M f, cbNorm M g ≤ B`, `1 ≤ R`, `f = g` on `[y - R, y + R]` and `|t| ≤ T`, then `|iteratedDeriv m (flowDiff f g t) y| ≤ C * R^(-δ)`. |

### Corollary 1.3 — preservation of Bohr almost periodicity for BO

Declaration:
[`BOSection6V19.corollary13 (f : SmoothData) (hf : BohrAP ↑f) (t : ℝ)`]

States the conjunction: `BohrAP (Φ t f)`, `IsCompact (SmoothHull f)`,
`IsCompact (SmoothHull (Φ t f))`, existence of a shift-equivariant map
between the hulls (`hullShift` compatibility),
`FourierBohrGroup (Φ t f) = FourierBohrGroup f`, and preservation of
`UniformLimitPeriodic`. Its proof uses `PontryaginDual.eval_injective`.

### Theorem 1.4 — existence, uniqueness, growth, stability in the classical C³ class

Declarations in `BOSection5V19Unique`:

| Declaration | Content |
|---|---|
| `theorem14_existsUnique (f : Profile) (hf : W6 f)` | For `W6` initial data there is a unique classical C³ BO trajectory: `∃! Q, ClassicalBOC3 f Q`. |
| `theorem14_growth (m : ℕ) (hm : m ≤ 3) (B : ℝ) (hB : 0 ≤ B)` | If `WeakBounds 6 f b`, `ClassicalBOC3 f Q` and `weakBudget (m+2) b ≤ B`, then `cbNorm m (Q t) ≤ C * (1 + |t|)^(m+1)` for a constant `C ≥ 0`. |
| `theorem14_stability (T B : ℝ) (hT : 0 ≤ T) (hB : 0 ≤ B)` | If `WeakBounds 6 f b`, `WeakBounds 6 g c`, `ClassicalBOC3 f Q`, `ClassicalBOC3 g U`, budgets `≤ B`, and `|f - g| ≤ d` with `d ≥ 0`, then `JetClose 3 (C * d^(1/9)) (Q t) (U t)` for all `|t| ≤ T` and a constant `C ≥ 0`. |

Also in `BOSection5V16Flow`: `global_classical_candidate` and
`global_classical_unique` construct and identify the classical strip
solution used to define `Φ`; `theorem14_existsUnique` is proved for the
C³ class and `Φ` is defined from the classical strip solution.

### Theorem 1.5 — finite Sobolev phase flow, physical restriction and dynamics

Declarations in `BOv25`, `BOSection7V24Global`, `BOSection7V21Phase`:

| Declaration | Content |
|---|---|
| `BOv25.theorem15_with_physical {ν : ℕ} (s : ℕ) (hs : ν + 20 < 2 * s) (ω : PhasePoint ν) (u : FourierL2 ν) (hu : RealSobolev s u)` | There is a unique `Q : ℝ → FourierL2 ν` with `FiniteBOPhaseSolution s ω u Q`, and for every phase origin `θ`, the physical restriction `U t = physicalRestriction ω θ (finiteProfile s (Q t))` satisfies `W6 f`, `ClassicalBOC3 f U`, and is the unique classical C³ trajectory with initial data `f = physicalRestriction ω θ (finiteProfile s u)`. |
| `BOv25.physical_pointwise` | For such `Q` and every `θ`, the restricted trajectory `U` satisfies the actual line Benjamin–Ono equation pointwise: `∀ t x, HasDerivAt (fun a => U a x) (BOSection5V15Periodic.boField (U t) x) t`. |
| `BOSection7V24Global.theorem15_growth` | There is `A ≥ 1` such that `‖ω‖ ≤ b` and `‖u‖ ≤ B` imply `‖phaseFlow s hs ω t u‖ ≤ A * ‖u‖` for all `|t| ≤ T`. |
| `BOSection7V24Global.phaseFlow_add` | `phaseFlow s hs ω b (phaseFlow s hs ω a u) = phaseFlow s hs ω (b + a) u`. |
| `BOSection7V24Global.phaseFlow_joint_strip` | Joint continuity of `phaseFlow` in `(ω, u)` on the time strip `|t| ≤ T` (in the `dist` metric of `BOData`). |
| `BOSection7V21Phase.phase_global_lipschitz` | On the balls `PhaseJetBound 10 B q`, `‖ω‖ ≤ b`, `|t| ≤ T`, the lifted phase flow is Lipschitz in the phase origin: `|lift q hq ω t θ - lift q hq ω t θ'| ≤ C * ‖θ - θ'‖`. |
| `BOSection7V25Restriction.finite_phase_physical` | The physical-restriction identification at the level of finite phase solutions. |

### Auxiliary propositions (Sections 2–4 of the BO paper)

The BO development also machine-checks the analytic estimates used in
the proofs of Theorems 1.1–1.5:

| Declaration | Content |
|---|---|
| `BOSection2V6.lemma22_uniform` | Uniform graph-norm estimate along the transport kernel (Lemma 2.2). |
| `BOSection3V10.proposition33_cbNorm` | Polynomial-in-time bound for `cbNorm m` of the line jet (Proposition 3.3). |
| `BOSection4V14Interpolation.proposition42_pointwise` | Pointwise interpolation/localization estimate (Proposition 4.2). |

---

## 3. Where to find the audit

- Axioms of every declaration above: `AXIOMS.md`.
- Exact literature data: `REFERENCES.md`.
- Re-run the audit: `python scripts/check_axioms.py` after `lake build`.
