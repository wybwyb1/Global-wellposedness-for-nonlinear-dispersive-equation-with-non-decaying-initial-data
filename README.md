# KdV and Benjamin–Ono with Non-decaying Initial Data — Lean 4 Formalization

A machine-checked Lean 4 formalization of the main theorems of two
accompanying papers:

1. **KdV with smooth non-decaying initial data** — `KdVNondecaying.lean`
2. **Benjamin–Ono with smooth non-decaying initial data** — `BONondecaying.lean`

Both papers are not yet published; they will be made public shortly.

Author: **Yubo Wang**

The formalization covers Theorems 1.1, 1.2, 1.4, 1.5 and Corollary 1.3 of
each paper: global existence and uniqueness of the smooth flow, weak
uniqueness in the bounded class, continuity and polynomial growth,
Hölder dependence and spatial locality, preservation of Bohr almost
periodicity, the classical C³ theory with stability, and the finite
Sobolev phase-flow formulation.

## Repository layout

```
.
├── KdVNondecaying.lean       KdV formalization (namespace KdVNondecaying)
├── BONondecaying.lean        Benjamin–Ono formalization (imports KdVNondecaying)
├── Pontryagin.lean           entry module for the Pontryagin adapter
├── Pontryagin/Duality.lean   local adapter for PontryaginDual.eval_injective
├── scripts/Axioms.lean       complete #print axioms audit list
├── scripts/check_axioms.py   runs the axiom audit against a built checkout
├── THEOREMS.md               paper statements <-> Lean declarations
├── AXIOMS.md                 axiom inventory and per-theorem dependencies
├── REFERENCES.md             exact literature provenance
├── NOTICE                    third-party / upstream attribution
├── LICENSE                   Apache License 2.0
├── lakefile.toml             Lake configuration (libs: Pontryagin, KdVNondecaying, BONondecaying)
├── lake-manifest.json        pinned Mathlib dependency (rev v4.35.0)
├── lean-toolchain            leanprover/lean4:v4.35.0
└── .github/workflows/ci.yml  CI: cache get, lake build, axiom audit
```

`KdVNondecaying.lean` is about 35,300 lines and `BONondecaying.lean`
about 23,500 lines. Every section of the papers is present as a clearly
delimited namespace (`KdVNondecaying.Section1V51`, `BOSection5V16Flow`,
`BOv25`, …); the historical section order of the consolidated files is
listed at the top of each file.

## Requirements and build

The toolchain is pinned in `lean-toolchain` to
`leanprover/lean4:v4.35.0`; `lake-manifest.json` pins Mathlib v4.35.0
(rev `56a005855ea17e0b0958f73ec801ae140b0a1679`). The project uses no
other external dependencies besides Mathlib.

### 1. Install Lean (via elan)

Follow <https://leanprover-community.github.io/get_started.html>, or:

```bash
curl -sSfL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh | sh -s -- -y
```

The `lean-toolchain` file makes elan select Lean 4.35.0 automatically.

### 2. Fetch the prebuilt Mathlib cache and build

```bash
lake exe cache get     # downloads prebuilt Mathlib oleans
lake build
```

`lake build` builds the three libraries `Pontryagin`, `KdVNondecaying`
and `BONondecaying` (the default targets). Individual targets can be
built with e.g. `lake build KdVNondecaying` or `lake build BONondecaying`
(the latter imports `KdVNondecaying`).

Notes.

* Building from source after `lake exe cache get` takes on the order of
  tens of minutes and several GB of RAM: `maxHeartbeats` is raised in
  both files, and the largest sections elaborate large proof terms.
* If `lake env lean` does not pick up the Mathlib search path on your
  platform (some Lake/Windows setups), use the helper
  `python scripts/check_axioms.py`, which constructs `LEAN_PATH` from
  `.lake/build/lib/lean` and every `.lake/packages/*/.lake/build/lib/lean`
  directory and runs `lean scripts/Axioms.lean`.

### 3. Axiom audit

Both source files end with their own `#print axioms` commands, and
`scripts/Axioms.lean` collects the audit for all main results and all
project axioms:

```bash
python scripts/check_axioms.py
```

The expected output is recorded in `AXIOMS.md`. Alternatively, the
`#print axioms` output is part of the `lake build` elaboration of the two
files.

## Verification status

The release files were checked with Lean 4.35.0 and Mathlib v4.35.0
using `lake build`:

* `Build completed successfully (9051 jobs)` — **0 errors**;
  `KdVNondecaying` compiled in 769 s and `BONondecaying` in 792 s
  (about 28 min total from a cold `.lake/build`, Mathlib oleans cached);
* **0 `sorry` / `admit`** occurs in either source file, and no `sorryAx`
  appears anywhere in the build log or in any `#print axioms` output;
  every proof term is elaborated and kernel-checked;
* all public results in `THEOREMS.md` depend only on the standard Lean
  axioms `propext`, `Classical.choice`, `Quot.sound` and the named
  project/upstream axioms listed in `AXIOMS.md`;
* no internal result is admitted as an axiom;
* the build emits linter warnings only (unused `simp` arguments, unused
  variables, deprecated lemma names, unused tactics); none is an error.

The exact axiom audit output is reproduced in `AXIOMS.md` and in
[`docs/axiom_audit.txt`](docs/axiom_audit.txt), and can be regenerated
with the commands above.

## Main results at a glance

| Paper statement | KdV (`KdVNondecaying`) | Benjamin–Ono (`BOv25` / sections) |
|---|---|---|
| Theorem 1.1 | `Section1V51.theorem1_1_v51 : Theorem1_1V51` | `BOSection5V16Flow.global_smooth_unique`, `Φ_zero`, `Φ_add`, `Φ_inverse`, `Φ_translate`, `Φ_growth`; `BOSection5V16Continuity.joint_continuity`, `local_continuity` |
| Theorem 1.2 | `Section1V51.theorem1_2_v51 : Theorem1_2V51` | `BOSection5V17Main.theorem12_holder`, `theorem12_locality` |
| Corollary 1.3 | `Section1V51.corollary1_3_v51` | `BOSection6V19.corollary13` |
| Theorem 1.4 | `Section1V51.theorem1_4_v51` | `BOSection5V19Unique.theorem14_existsUnique`, `theorem14_growth`, `theorem14_stability` |
| Theorem 1.5 | `Section1V51.theorem1_5_v51 (ν : ℕ) : Section9V50.Theorem1_5V50 ν` | `BOv25.theorem15_with_physical`, `BOv25.physical_pointwise`, `BOSection7V24Global.theorem15_growth`, `phaseFlow_add`, `phaseFlow_joint_strip`, `BOSection7V21Phase.phase_global_lipschitz` |

Full statements, field-by-field descriptions and exact types are in
[`THEOREMS.md`](THEOREMS.md).

## Axioms at a glance

The development is not axiom-free: **five project axioms** are admitted as
explicitly named `axiom` declarations — three in `KdVNondecaying.lean` and
two in `BONondecaying.lean`. In addition, the Pontryagin adapter contributes
one upstream axiom (`PontryaginDual.eval_injective`), which is only a
dependency on an external repository and not one of the five project axioms.
Each project axiom is a classical published input, documented with its
precise source in [`AXIOMS.md`](AXIOMS.md) and
[`REFERENCES.md`](REFERENCES.md):

| Axiom | Role | Source |
|---|---|---|
| `KdVNondecaying.External.KV_periodicSmooth` | global smooth periodic KdV theory | Killip–Vişan, Ann. of Math. 190 (2019), 249–305 |
| `KdVNondecaying.External.CKV_boundedWeakUnique` | bounded-interval weak uniqueness | Chapouto–Killip–Vişan, Duke Math. J. 173 (2024), 1227–1267 |
| `KdVNondecaying.Section9V47.External.periodic_smooth_family` | fixed-period smooth dependence on finite-dimensional families | Killip–Vişan, Ann. of Math. 190 (2019), 249–305 |
| `BOSection5V15Periodic.classical_smooth_periodic_existence` | global smooth periodic BO theory | Killip–Laurens–Vişan, Invent. Math. 236 (2024), 999–1054; or Gérard–Kappeler–Topalov, Acta Math. 231 (2023), 31–88 |
| `BOSection7V24Common.External.classical_fixed_period_smooth_family` | fixed-period smooth dependence for BO | Killip–Laurens–Vişan, Invent. Math. 236 (2024), 999–1054; or Gérard–Kappeler–Topalov, Acta Math. 231 (2023), 31–88 |
| `PontryaginDual.eval_injective` (upstream dependency) | characters separate points (Gelfand–Raikov) | adapter for `shosonoda/pontryagin` (Apache-2.0) |

Every theorem also depends on the three standard Lean axioms `propext`,
`Classical.choice`, `Quot.sound`, which are part of Lean's classical
kernel and appear in every `#print axioms` output.

## Documentation index

* [`THEOREMS.md`](THEOREMS.md) — main theorems and their Lean declarations
* [`AXIOMS.md`](AXIOMS.md) — axiom inventory, per-theorem `#print axioms` outputs, audit instructions
* [`REFERENCES.md`](REFERENCES.md) — precise bibliographic provenance
* [`NOTICE`](NOTICE) — upstream Pontryagin attribution

## Source papers and citation

The two accompanying papers (KdV and Benjamin–Ono with smooth
non-decaying initial data) are forthcoming and will be made public
shortly. If you use this formalization, please cite the repository and
the corresponding paper once available:

```bibtex
@misc{WangKdVBOFormalization,
  author = {Yubo Wang},
  title  = {KdV and Benjamin--Ono with Non-decaying Initial Data: Lean 4 Formalization},
  year   = {2026},
  note   = {Lean 4 formalization, Lean 4.35.0 / Mathlib v4.35.0}
}
```

## License

Released under the Apache License, Version 2.0 — see [`LICENSE`](LICENSE)
and [`NOTICE`](NOTICE) for the attribution of `Pontryagin/Duality.lean`
(adapter for the Apache-2.0 licensed `shosonoda/pontryagin` project).

## A note on comments

The source files retain historical development notes inside section
comments (version tags such as V34/V56/V73 and references to earlier
drafts). These describe the construction history; statements about the
files being unverified drafts do not apply to the released, compiled
files in this repository.
