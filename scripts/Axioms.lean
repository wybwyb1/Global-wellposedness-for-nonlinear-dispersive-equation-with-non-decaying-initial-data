import KdVNondecaying
import BONondecaying

/-!
Axiom audit for the public results.

Run from the repository root with

    python scripts/check_axioms.py

(or `lake build` and inspect the `#print axioms` output produced while
elaborating `KdVNondecaying.lean` and `BONondecaying.lean`).
-/

/-! ## KdV: project axioms -/
#print axioms KdVNondecaying.External.KV_periodicSmooth
#print axioms KdVNondecaying.External.CKV_boundedWeakUnique
#print axioms KdVNondecaying.Section9V47.External.periodic_smooth_family
#print axioms PontryaginDual.eval_injective

/-! ## KdV: main results -/
#print axioms KdVNondecaying.Section1V51.theorem1_1_v51
#print axioms KdVNondecaying.Section1V51.theorem1_2_v51
#print axioms KdVNondecaying.Section1V51.corollary1_3_v51
#print axioms KdVNondecaying.Section1V51.theorem1_4_v51
#print axioms KdVNondecaying.Section1V51.theorem1_5_v51
#print axioms KdVNondecaying.Section1V51.weak_cauchy_unique_v51

/-! ## KdV: proved (formerly external) section 9 inputs -/
#print axioms KdVNondecaying.Section9V46.External.periodic_tame_product
#print axioms KdVNondecaying.Section9V46.External.periodic_transport
#print axioms KdVNondecaying.Section9V46.External.periodic_KatoPonce_even

/-! ## BO: project axioms -/
#print axioms BOSection5V15Periodic.classical_smooth_periodic_existence
#print axioms BOSection7V24Common.External.classical_fixed_period_smooth_family

/-! ## BO: main results -/
#print axioms BOSection5V16Flow.global_smooth_unique
#print axioms BOSection5V16Flow.Φ_zero
#print axioms BOSection5V16Flow.Φ_add
#print axioms BOSection5V16Flow.Φ_growth
#print axioms BOSection5V16Continuity.joint_continuity
#print axioms BOSection5V16Continuity.local_continuity
#print axioms BOSection5V17Main.theorem12_holder
#print axioms BOSection5V17Main.theorem12_locality
#print axioms BOSection6V19.corollary13
#print axioms BOSection5V19Unique.theorem14_existsUnique
#print axioms BOSection5V19Unique.theorem14_growth
#print axioms BOSection5V19Unique.theorem14_stability
#print axioms BOv25.theorem15_with_physical
#print axioms BOv25.physical_pointwise
#print axioms BOSection7V24Global.theorem15_growth
#print axioms BOSection7V24Global.phaseFlow_add
#print axioms BOSection7V24Global.phaseFlow_joint_strip
#print axioms BOSection7V21Phase.phase_global_lipschitz

/-! ## BO: auxiliary section 2-4 results -/
#print axioms BOSection2V6.lemma22_uniform
#print axioms BOSection3V10.proposition33_cbNorm
#print axioms BOSection4V14Interpolation.proposition42_pointwise
