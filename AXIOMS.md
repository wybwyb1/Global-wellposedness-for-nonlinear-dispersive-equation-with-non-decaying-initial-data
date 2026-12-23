# Axiom Inventory and Audit

This file lists every axiom on which the formalization depends, explains
what each one states and where it comes from mathematically, and records
the exact `#print axioms` output for the main declarations.

The development is **not** axiom-free: **five project axioms** are admitted
as explicit, named `axiom` declarations — three in `KdVNondecaying.lean` and
two in `BONondecaying.lean`. In addition, the small Pontryagin adapter
`Pontryagin/Duality.lean` contributes one upstream axiom
(`PontryaginDual.eval_injective`), which is only a dependency on an external
repository (`shosonoda/pontryagin`) and is not one of the five project
axioms. All other results — including all theorem statements listed in
`THEOREMS.md` — are proved from these axioms and the three standard Lean
axioms `propext`, `Classical.choice` and `Quot.sound`. In particular, no
`sorry` or `admit` occurs in either source file, and no internal result is
admitted as an axiom.

---

## 0. Standard axioms

Every `#print axioms` output includes a subset of

* `propext` — propositional extensionality,
* `Classical.choice` — the axiom of choice,
* `Quot.sound` — soundness of quotient types.

These are part of Lean's classical foundation (and Mathlib's), not
project-specific assumptions.

---

## 1. KdV project axioms (`KdVNondecaying.lean`)

### 1.1 `KdVNondecaying.External.KV_periodicSmooth`

```lean
/-- Classical smooth periodic KdV theory, as invoked in Section 1 of the
source paper. See Killip–Vişan, Ann. Math. 190 (2019), 249–305,
https://arxiv.org/abs/1802.04851 (periodic theory and smooth persistence).
This is the classical smooth input, not the entire H^{-1} theorem. -/
axiom KV_periodicSmooth : PeriodicGlobalExistence
```

where

```lean
def PeriodicGlobalExistence : Prop :=
  ∀ (P : ℝ) (f : Profile), 0 < P → SmoothBounded f → Function.Periodic f P →
    ∃ Q : Trajectory, PeriodicSolution P f Q
```

i.e. global-in-time smooth periodic solutions for smooth initial data of
period `P` on the circle. **Mathematical source:** Killip–Vişan, *KdV is
well-posed in H⁻¹*, Ann. of Math. 190 (2019), 249–305 (periodic theory
and smooth persistence). Only this classical smooth periodic input is
assumed, not the full H⁻¹ well-posedness theorem.

### 1.2 `KdVNondecaying.External.CKV_boundedWeakUnique`

```lean
/-- The full weak uniqueness input from CKV, Duke Math. J. 173 (2024),
1227--1267, Definition 1.1 and Theorem 1.2, arXiv:2209.07501.
No existence or regularity theorem is imported here. -/
axiom CKV_boundedWeakUnique : WeakV51.CKVBoundedUniqueness
```

where

```lean
def CKVBoundedUniqueness : Prop :=
  ∀ (a b t₀ : ℝ) (Q U : Trajectory), t₀ ∈ Ioo a b →
    BoundedWeakSolutionOn a b Q → BoundedWeakSolutionOn a b U →
    Q t₀ =ᵐ[(volume : Measure ℝ)] U t₀ →
    ∀ t ∈ Ioo a b, Q t =ᵐ[(volume : Measure ℝ)] U t
```

i.e. two bounded weak solutions on a bounded time interval that agree at
one interior time agree almost everywhere at every time in the interval.
**Mathematical source:** Chapouto–Killip–Vişan, *Bounded solutions of
KdV: uniqueness and the loss of almost periodicity*, Duke Math. J. 173
(2024), 1227–1267, Definition 1.1 and Theorem 1.2, arXiv:2209.07501.

### 1.3 `KdVNondecaying.Section9V47.External.periodic_smooth_family`

```lean
/-- Standard fixed-period smooth dependence for smooth finite-dimensional
families of initial profiles, a consequence of global smooth periodic KdV
theory: Killip and Vişan, *KdV is well-posed in H^{-1}*, Ann. of Math. 190
(2019), 249--305, arXiv:1802.04851. There is no uniformity in the physical
period and no reference to the phase equation or to the cutoff construction. -/
axiom periodic_smooth_family (n : ℕ) (P : ℝ) (hP : 0 < P)
    (f : (Fin n → ℝ) → Profile)
    (hf : ContDiff ℝ (↑(⊤ : ℕ∞)) (fun z : (Fin n → ℝ) × ℝ => f z.1 z.2))
    (hp : ∀ a, Function.Periodic (f a) P) :
    ∃ U : (Fin n → ℝ) → Trajectory,
      (∀ a, PeriodicSolution P (f a) (U a)) ∧
      ContDiff ℝ (↑(⊤ : ℕ∞))
        (fun z : (ℝ × (Fin n → ℝ)) × ℝ => U z.1.2 z.1.1 z.2)
```

i.e. smooth dependence of the periodic KdV solution on a
finite-dimensional smooth family of periodic initial profiles at a fixed
period `P` (no uniformity as `P → ∞`). **Mathematical source:** the
fixed-period smooth-dependence part of the global smooth periodic KdV theory
of Killip–Vişan, *KdV is well-posed in H⁻¹*, Ann. of Math. 190 (2019),
249–305, DOI 10.4007/annals.2019.190.1.4, arXiv:1802.04851 (see the
comment preceding `Section9V47` in `KdVNondecaying.lean`).

The earlier external inputs of Section 9 are **proved** in this file (not
axioms); e.g. `Section9V46.External.periodic_tame_product`,
`periodic_transport`, `periodic_KatoPonce_even` depend only on
`[propext, Classical.choice, Quot.sound]`.

---

## 2. Benjamin–Ono project axioms (`BONondecaying.lean`)

### 2.1 `BOSection5V15Periodic.classical_smooth_periodic_existence`

```lean
/-- Classical global smooth periodic BO existence: for every period parameter
`h > 0` and regular phase initial datum `q`, there is a smooth periodic BO
solution starting at `q`. Source: global smooth periodic BO theory --
Killip–Laurens–Vişan, *Sharp well-posedness for the Benjamin–Ono equation*,
Invent. Math. 236 (2024), 999–1054, arXiv:2304.00124; Gérard–Kappeler–Topalov,
*Sharp well-posedness results of the Benjamin–Ono equation in H^s(T,R) and
qualitative properties of its solutions*, Acta Math. 231 (2023), 31–88,
arXiv:2004.04857. -/
axiom classical_smooth_periodic_existence (h : ℝ) (hh : 0 < h)
    (q : PhaseProfile 1) (hq : RegularPhase q) :
    ∃ u : SmoothPeriodicBO h, u.q 0 = q
```

i.e. for every period parameter `h > 0` and regular phase initial datum
`q`, there exists a smooth periodic BO solution starting at `q`.
**Mathematical source:** global smooth periodic BO theory —
Killip–Laurens–Vişan, *Sharp well-posedness for the Benjamin–Ono equation*,
Invent. Math. 236 (2024), no. 3, 999–1054, DOI 10.1007/s00222-024-01250-8,
arXiv:2304.00124; and Gérard–Kappeler–Topalov, *Sharp well-posedness results
of the Benjamin–Ono equation in H^s(T,R) and qualitative properties of its
solutions*, Acta Math. 231 (2023), no. 1, 31–88,
DOI 10.4310/ACTA.2023.v231.n1.a2, arXiv:2004.04857. See the comment in
`BOSection5V15Periodic` in `BONondecaying.lean`.

### 2.2 `BOSection7V24Common.External.classical_fixed_period_smooth_family`

```lean
/-- Ordinary smooth finite-dimensional parameter dependence of the smooth
periodic BO solution, a consequence of global smooth periodic BO theory:
Killip–Laurens–Vişan, Invent. Math. 236 (2024), 999–1054, arXiv:2304.00124;
Gérard–Kappeler–Topalov, Acta Math. 231 (2023), 31–88, arXiv:2004.04857.
This is the standard fixed-period smooth dependence used in Section 7.1;
its proof is deferred as an explicitly auditable classical input. -/
axiom classical_fixed_period_smooth_family (n : ℕ) (P : ℝ) (hP : 0 < P)
    (f : (Fin n → ℝ) → Profile)
    (hf : ContDiff ℝ (↑(⊤ : ℕ∞)) (fun z : (Fin n → ℝ) × ℝ => f z.1 z.2))
    (hp : ∀ a, Function.Periodic (f a) P) :
    ∃ U : (Fin n → ℝ) → Trajectory,
      (∀ a, ClassicalBOStrip (f a) (U a)) ∧
      (∀ a t, Function.Periodic (U a t) P) ∧
      ContDiff ℝ (↑(⊤ : ℕ∞))
        (fun z : (ℝ × (Fin n → ℝ)) × ℝ => U z.1.2 z.1.1 z.2)
```

i.e. smooth dependence of the periodic BO solution on a
finite-dimensional smooth family of periodic initial profiles at a fixed
period `P`. **Mathematical source:** the fixed-period smooth-dependence
part of global smooth periodic BO theory — Killip–Laurens–Vişan (2024) and
Gérard–Kappeler–Topalov (2023), as in §2.1 above (standard periodic Cauchy
theory, Section 7.1 of the BO paper).

---

## 3. Upstream Pontryagin-duality axiom (`Pontryagin/Duality.lean`)

This is a dependency on an external repository, separate from the five
project axioms of §§1–2.

### 3.1 `PontryaginDual.eval_injective`

```lean
/-- **Admitted upstream theorem.**  Continuous characters separate points of a
compact abelian topological group, i.e. the evaluation map into the double dual
is injective.  This is the single point where this build depends on the
upstream Pontryagin development (not vendored here). -/
axiom eval_injective (A : Type*) [CommGroup A] [TopologicalSpace A]
    [IsTopologicalGroup A] [CompactSpace A] :
    Function.Injective (eval : A → PontryaginDual (PontryaginDual A))
```

i.e. the evaluation map `A → PontryaginDual (PontryaginDual A)` is
injective for every compact abelian topological group `A` (the
point-separation half of Pontryagin duality / Gelfand–Raikov).
**Provenance:** `Pontryagin/Duality.lean` is a small local adapter
written against the API of the upstream project
<https://github.com/shosonoda/pontryagin> (Apache-2.0), which targets
Lean/Mathlib v4.32.0 and is not vendored or compiled here. The
definitions `PontryaginDual.eval` and `PontryaginDual.eval_apply` are
real definitions; Mathlib v4.35.0 only has the corresponding injectivity
for finite abelian groups, so the general statement is admitted here as a
single named axiom. Used only by Corollary 1.3 of each paper
(`KdVNondecaying.Section1V51.corollary1_3_v51` and
`BOSection6V19.corollary13`).

---

## 4. Per-theorem axiom dependencies (`#print axioms`)

### 4.1 KdV main declarations

```text
'KdVNondecaying.External.KV_periodicSmooth' depends on axioms: [propext, Classical.choice, Quot.sound, KdVNondecaying.External.KV_periodicSmooth]
'KdVNondecaying.External.CKV_boundedWeakUnique' depends on axioms: [propext, Classical.choice, Quot.sound, KdVNondecaying.External.CKV_boundedWeakUnique]
'KdVNondecaying.Section1V51.weak_cauchy_unique_v51' depends on axioms: [propext, Classical.choice, Quot.sound, KdVNondecaying.External.CKV_boundedWeakUnique, KdVNondecaying.External.KV_periodicSmooth]
'KdVNondecaying.Section1V51.theorem1_1_v51' depends on axioms: [propext, Classical.choice, Quot.sound, KdVNondecaying.External.CKV_boundedWeakUnique, KdVNondecaying.External.KV_periodicSmooth]
'KdVNondecaying.Section1V51.theorem1_2_v51' depends on axioms: [propext, Classical.choice, Quot.sound, KdVNondecaying.External.CKV_boundedWeakUnique, KdVNondecaying.External.KV_periodicSmooth]
'KdVNondecaying.Section1V51.corollary1_3_v51' depends on axioms: [propext, Classical.choice, PontryaginDual.eval_injective, Quot.sound, KdVNondecaying.External.CKV_boundedWeakUnique, KdVNondecaying.External.KV_periodicSmooth]
'KdVNondecaying.Section1V51.theorem1_4_v51' depends on axioms: [propext, Classical.choice, Quot.sound, KdVNondecaying.External.CKV_boundedWeakUnique, KdVNondecaying.External.KV_periodicSmooth]
'KdVNondecaying.Section1V51.theorem1_5_v51' depends on axioms: [propext, Classical.choice, Quot.sound, KdVNondecaying.External.CKV_boundedWeakUnique, KdVNondecaying.External.KV_periodicSmooth, KdVNondecaying.Section9V47.External.periodic_smooth_family]
'KdVNondecaying.Section9V46.External.periodic_tame_product' depends on axioms: [propext, Classical.choice, Quot.sound]
'KdVNondecaying.Section9V46.External.periodic_transport' depends on axioms: [propext, Classical.choice, Quot.sound]
'KdVNondecaying.Section9V46.External.periodic_KatoPonce_even' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Summary:

| Declaration | Project axioms used |
|---|---|
| `theorem1_1_v51` | `KV_periodicSmooth`, `CKV_boundedWeakUnique` |
| `theorem1_2_v51` | `KV_periodicSmooth`, `CKV_boundedWeakUnique` |
| `corollary1_3_v51` | `KV_periodicSmooth`, `CKV_boundedWeakUnique`, `PontryaginDual.eval_injective` |
| `theorem1_4_v51` | `KV_periodicSmooth`, `CKV_boundedWeakUnique` |
| `theorem1_5_v51` | `KV_periodicSmooth`, `CKV_boundedWeakUnique`, `periodic_smooth_family` |

(All also depend on `propext`, `Classical.choice`, `Quot.sound`.)

### 4.2 BO main declarations

```text
'BOSection5V16Flow.global_smooth_unique'       depends on axioms: [propext, BOSection5V15Periodic.classical_smooth_periodic_existence, Classical.choice, Quot.sound]
'BOSection5V16Flow.Φ_zero'                     depends on axioms: [propext, BOSection5V15Periodic.classical_smooth_periodic_existence, Classical.choice, Quot.sound]
'BOSection5V16Flow.Φ_growth'                   depends on axioms: [propext, BOSection5V15Periodic.classical_smooth_periodic_existence, Classical.choice, Quot.sound]
'BOSection5V16Flow.Φ_add'                      depends on axioms: [propext, BOSection5V15Periodic.classical_smooth_periodic_existence, Classical.choice, Quot.sound]
'BOSection5V16Continuity.joint_continuity'     depends on axioms: [propext, BOSection5V15Periodic.classical_smooth_periodic_existence, Classical.choice, Quot.sound]
'BOSection5V16Continuity.local_continuity'     depends on axioms: [propext, BOSection5V15Periodic.classical_smooth_periodic_existence, Classical.choice, Quot.sound]
'BOSection5V17Main.theorem12_holder'           depends on axioms: [propext, BOSection5V15Periodic.classical_smooth_periodic_existence, Classical.choice, Quot.sound]
'BOSection5V17Main.theorem12_locality'         depends on axioms: [propext, BOSection5V15Periodic.classical_smooth_periodic_existence, Classical.choice, Quot.sound]
'BOSection6V19.corollary13'                    depends on axioms: [propext, BOSection5V15Periodic.classical_smooth_periodic_existence, Classical.choice, PontryaginDual.eval_injective, Quot.sound]
'BOSection5V19Unique.theorem14_existsUnique'   depends on axioms: [propext, BOSection5V15Periodic.classical_smooth_periodic_existence, Classical.choice, Quot.sound]
'BOSection5V19Unique.theorem14_growth'         depends on axioms: [propext, BOSection5V15Periodic.classical_smooth_periodic_existence, Classical.choice, Quot.sound]
'BOSection5V19Unique.theorem14_stability'      depends on axioms: [propext, BOSection5V15Periodic.classical_smooth_periodic_existence, Classical.choice, Quot.sound]
'BOSection7V21Phase.phase_global_lipschitz'    depends on axioms: [propext, BOSection5V15Periodic.classical_smooth_periodic_existence, Classical.choice, Quot.sound]
'BOv25.theorem15_with_physical'                depends on axioms: [propext, BOSection5V15Periodic.classical_smooth_periodic_existence, Classical.choice, Quot.sound, BOSection7V24Common.External.classical_fixed_period_smooth_family]
'BOv25.physical_pointwise'                     depends on axioms: [propext, BOSection5V15Periodic.classical_smooth_periodic_existence, Classical.choice, Quot.sound, BOSection7V24Common.External.classical_fixed_period_smooth_family]
'BOSection7V24Global.theorem15_growth'         depends on axioms: [propext, BOSection5V15Periodic.classical_smooth_periodic_existence, Classical.choice, Quot.sound, BOSection7V24Common.External.classical_fixed_period_smooth_family]
'BOSection7V24Global.phaseFlow_add'            depends on axioms: [propext, BOSection5V15Periodic.classical_smooth_periodic_existence, Classical.choice, Quot.sound, BOSection7V24Common.External.classical_fixed_period_smooth_family]
'BOSection7V24Global.phaseFlow_joint_strip'    depends on axioms: [propext, BOSection5V15Periodic.classical_smooth_periodic_existence, Classical.choice, Quot.sound, BOSection7V24Common.External.classical_fixed_period_smooth_family]
```

Summary:

| Declaration | Project axioms used |
|---|---|
| Theorem 1.1 (`global_smooth_unique`, `Φ_growth`, `Φ_add`, `joint_continuity`, `local_continuity`) | `classical_smooth_periodic_existence` |
| Theorem 1.2 (`theorem12_holder`, `theorem12_locality`) | `classical_smooth_periodic_existence` |
| Corollary 1.3 (`corollary13`) | `classical_smooth_periodic_existence`, `PontryaginDual.eval_injective` |
| Theorem 1.4 (`theorem14_existsUnique`, `theorem14_growth`, `theorem14_stability`) | `classical_smooth_periodic_existence` |
| Theorem 1.5 (`theorem15_with_physical`, `physical_pointwise`, `theorem15_growth`, `phaseFlow_add`, `phaseFlow_joint_strip`) | `classical_smooth_periodic_existence`, `classical_fixed_period_smooth_family` |

(All also depend on `propext`, `Classical.choice`, `Quot.sound`.)

---

## 5. How to re-run the audit

The audit list is in `scripts/Axioms.lean`. After `lake build`:

```bash
python scripts/check_axioms.py
```

or, on setups where `lake env lean` works normally:

```bash
lake env lean scripts/Axioms.lean
```

Each source file also ends with its own `#print axioms` commands
(`KdVNondecaying.lean` at the end of the file and of the main sections;
`BONondecaying.lean` after the `BOv25` master entry point).
