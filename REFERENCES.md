# References and Provenance

This page records the exact provenance of every external mathematical
input used by the formalization, and the precise literature reference for
each published result that enters the project axioms or the development.

## 1. Accompanying papers

The two papers whose main theorems are formalized here are not yet
published. They will be made public shortly. They are referred to below
as *the KdV paper* and *the BO paper*; statements are quoted by their
number (Theorem 1.1, Theorem 1.2, Corollary 1.3, Theorem 1.4,
Theorem 1.5) in `THEOREMS.md`.

## 2. Published literature cited by the formalization

The five project axioms are classical or recent theorems of the published
literature. All of them are isolated as explicit axioms (see `AXIOMS.md`);
none of them is reproved in this repository, and no other external result
is assumed.

1. **R. Killip, M. Vişan**, *KdV is well-posed in H⁻¹*,
   Annals of Mathematics (2) **190** (2019), no. 1, 249–305.
   DOI: [10.4007/annals.2019.190.1.4](https://doi.org/10.4007/annals.2019.190.1.4).
   arXiv:[1802.04851](https://arxiv.org/abs/1802.04851).

   Role in the formalization: global smooth periodic KdV theory on the
   circle (existence, uniqueness and smooth persistence of global smooth
   periodic solutions for smooth periodic initial data). This is the
   mathematical source of the project axioms
   `KdVNondecaying.External.KV_periodicSmooth` (the smooth periodic input,
   not the full H⁻¹ theorem) and
   `KdVNondecaying.Section9V47.External.periodic_smooth_family` (its
   fixed-period smooth-dependence part for finite-dimensional smooth
   families). Source comments: `KdVNondecaying.lean`, comments on
   `KV_periodicSmooth` and preceding `Section9V47`.

2. **A. Chapouto, R. Killip, M. Vişan**, *Bounded solutions of KdV:
   uniqueness and the loss of almost periodicity*,
   Duke Mathematical Journal **173** (2024), no. 7, 1227–1267.
   DOI: [10.1215/00127094-2023-0035](https://doi.org/10.1215/00127094-2023-0035).
   arXiv:[2209.07501](https://arxiv.org/abs/2209.07501).

   Role in the formalization: weak uniqueness in the class of bounded
   solutions on a bounded time interval (Definition 1.1 and Theorem 1.2
   of that paper), i.e. a bounded weak solution agreeing a.e. with the
   smooth flow at one interior time agrees a.e. at every time in the
   interval. Isolated as the project axiom
   `KdVNondecaying.External.CKV_boundedWeakUnique`.

3. **R. Killip, T. Laurens, M. Vişan**, *Sharp well-posedness for the
   Benjamin–Ono equation*, Inventiones Mathematicae **236** (2024),
   no. 3, 999–1054.
   DOI: [10.1007/s00222-024-01250-8](https://doi.org/10.1007/s00222-024-01250-8).
   arXiv:[2304.00124](https://arxiv.org/abs/2304.00124).

   Role in the formalization: global smooth periodic BO theory on the
   circle (well-posedness on the line and on the circle, in particular
   global smooth periodic solutions for smooth periodic initial data and
   their smooth dependence on initial data). Used as the mathematical
   source of the project axioms
   `BOSection5V15Periodic.classical_smooth_periodic_existence` and
   `BOSection7V24Common.External.classical_fixed_period_smooth_family`.

4. **P. Gérard, T. Kappeler, P. Topalov**, *Sharp well-posedness results
   of the Benjamin–Ono equation in Hˢ(T, ℝ) and qualitative properties of
   its solutions*, Acta Mathematica **231** (2023), no. 1, 31–88.
   DOI: [10.4310/ACTA.2023.v231.n1.a2](https://doi.org/10.4310/ACTA.2023.v231.n1.a2).
   arXiv:[2004.04857](https://arxiv.org/abs/2004.04857).

   Role in the formalization: alternative source for the same global
   smooth periodic BO theory (global well-posedness on the torus in
   Hˢ(T, ℝ) for s > −1/2, hence global smooth periodic solutions). Used
   as the alternative mathematical source of the same two BO project
   axioms as in ref. 3.

| Axiom | Mathematical source | Where documented |
|---|---|---|
| `KdVNondecaying.External.KV_periodicSmooth` | Killip–Vişan (2019), ref. 1 | `AXIOMS.md` §1.1 |
| `KdVNondecaying.External.CKV_boundedWeakUnique` | Chapouto–Killip–Vişan (2024), ref. 2 | `AXIOMS.md` §1.2 |
| `KdVNondecaying.Section9V47.External.periodic_smooth_family` | Killip–Vişan (2019), ref. 1 | `AXIOMS.md` §1.3 |
| `BOSection5V15Periodic.classical_smooth_periodic_existence` | Killip–Laurens–Vişan (2024), ref. 3; or Gérard–Kappeler–Topalov (2023), ref. 4 | `AXIOMS.md` §2.1 |
| `BOSection7V24Common.External.classical_fixed_period_smooth_family` | Killip–Laurens–Vişan (2024), ref. 3; or Gérard–Kappeler–Topalov (2023), ref. 4 | `AXIOMS.md` §2.2 |
| `PontryaginDual.eval_injective` (upstream dependency, not a project axiom) | Gelfand–Raikov / Pontryagin duality; upstream `shosonoda/pontryagin` | `AXIOMS.md` §3 |

### Other literature mentioned in source comments

The comments of `BONondecaying.lean` in Section 2 V6 also cite the
following papers as background for the explicit-formula (Gérard)
interface used in the internal proofs; these are **not** sources for any
axiom (all such declarations are proved inside the file):

- **P. Gérard**, *An explicit formula for the Benjamin–Ono equation*,
  Tunisian Journal of Mathematics **5** (2023), 593–603,
  arXiv:[2212.03139](https://arxiv.org/abs/2212.03139).
- **P. Gérard, T. Kappeler**, *On the integrability of the Benjamin–Ono
  equation on the torus*, Communications on Pure and Applied Mathematics
  **74** (2021), no. 8, 1685–1747,
  DOI: [10.1002/cpa.21896](https://doi.org/10.1002/cpa.21896),
  arXiv:[1905.01849](https://arxiv.org/abs/1905.01849).

## 3. Software provenance

- **Lean 4** and **Mathlib4**: tools and library used by the
  development; see `lake-manifest.json` for the exact Mathlib revision
  and `lean-toolchain` for the exact Lean toolchain.
- **shosonoda/pontryagin** (<https://github.com/shosonoda/pontryagin>,
  Apache-2.0): upstream Pontryagin duality development that targets
  Lean/Mathlib v4.32.0. It is **not** vendored or compiled here. The
  file `Pontryagin/Duality.lean` is a small local adapter that provides
  the definitions `PontryaginDual.eval` and `PontryaginDual.eval_apply`
  and admits the point-separation statement `PontryaginDual.eval_injective`
  as an explicit upstream axiom. See `NOTICE` and `AXIOMS.md`.
