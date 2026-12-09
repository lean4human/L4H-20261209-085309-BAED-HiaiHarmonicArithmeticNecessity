import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Basic

open scoped MatrixOrder Matrix.Norms.L2Operator ComplexOrder

/-- Hiai's quasi-arithmetic mean on positive definite complex `2 × 2` matrices. -/
noncomputable def HiaiHarmonicArithmeticTarget.arithmeticMean
    (α q : ℝ) (A B : Matrix (Fin 2) (Fin 2) ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  CFC.rpow ((1 - α) • CFC.rpow A q + α • CFC.rpow B q) (1 / q)

/-- Hiai's quasi-harmonic mean on positive definite complex `2 × 2` matrices. -/
noncomputable def HiaiHarmonicArithmeticTarget.harmonicMean
    (α p : ℝ) (A B : Matrix (Fin 2) (Fin 2) ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  CFC.rpow (((1 - α) • (CFC.rpow A p)⁻¹ + α • (CFC.rpow B p)⁻¹)⁻¹) (1 / p)

/-- The necessity in Hiai's §5(4), with the comparison tested in dimension two. -/
def wishpool_target_prop : Prop :=
  ∀ α p q : ℝ, 0 < α → α < 1 → 0 < p → 0 < q →
    (∀ A B : Matrix (Fin 2) (Fin 2) ℂ, A.PosDef → B.PosDef →
      HiaiHarmonicArithmeticTarget.harmonicMean α p A B ≤
        HiaiHarmonicArithmeticTarget.arithmeticMean α q A B) →
    1 ≤ p ∧ 1 ≤ q
