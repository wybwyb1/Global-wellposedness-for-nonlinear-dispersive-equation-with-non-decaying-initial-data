/-
  Local adapter module for `Pontryagin.Duality`.

  The upstream repository https://github.com/shosonoda/pontryagin (Apache-2.0)
  is a ~630 KB Lean development of Pontryagin duality (Plancherel, Bochner,
  inversion formula).  It pins Lean/Mathlib v4.32.0, and this project is being
  built against v4.35.0, so the upstream sources are NOT vendored or compiled
  here.  Only the three names that `KdVNondecaying.lean` actually consumes
  are provided:

    * `PontryaginDual.eval`        -- evaluation at a point as a character of
                                      the double dual  (defined here, no axiom)
    * `PontryaginDual.eval_apply`  -- its computation rule (rfl)
    * `PontryaginDual.eval_injective` -- characters separate points of a
                                      compact abelian topological group
                                      (**ADMITTED**, see below)

  `eval_injective` is the Gelfand--Raikov / Peter--Weyl level statement that
  the upstream development proves.  Mathlib v4.35.0 only has it for *finite*
  abelian groups (`doubleDualEmb_injective`), so it is admitted as a single,
  clearly named axiom instead of being silently assumed.  Every `#print axioms`
  result downstream will therefore list `PontryaginDual.eval_injective`.
-/
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Analysis.Fourier.FiniteAbelian.PontryaginDuality

open scoped Pointwise

namespace PontryaginDual

variable {A : Type*} [CommGroup A] [TopologicalSpace A] [IsTopologicalGroup A]

/-- `PontryaginDual A` is definitionally `A →ₜ* Circle`, but instance search
does not unfold the abbreviation, so we register the evaluation instance by
definitional unfolding. -/
instance continuousEvalConstPontryaginDual :
    ContinuousEvalConst (PontryaginDual A) A Circle :=
  inferInstanceAs (ContinuousEvalConst (A →ₜ* Circle) A Circle)

/-- Evaluation at a point, viewed as a character of the Pontryagin dual. -/
noncomputable def eval (a : A) : PontryaginDual (PontryaginDual A) where
  toFun := fun χ => χ a
  map_one' := rfl
  map_mul' := fun _ _ => rfl
  continuous_toFun := continuous_eval_const a

@[simp]
theorem eval_apply (a : A) (χ : PontryaginDual A) : eval a χ = χ a := rfl

/-- **Admitted upstream theorem.**  Continuous characters separate points of a
compact abelian topological group, i.e. the evaluation map into the double dual
is injective.  This is the single point where this build depends on the
upstream Pontryagin development (not vendored here). -/
axiom eval_injective (A : Type*) [CommGroup A] [TopologicalSpace A]
    [IsTopologicalGroup A] [CompactSpace A] :
    Function.Injective (eval : A → PontryaginDual (PontryaginDual A))

end PontryaginDual
