import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-cosmic-censorship, Tier 1 pilot

This library states recorded schema forms of the cosmic
censorship conjectures in Lean, over the recorded class, and
proves the first Kerr family algebra in the same file.

Penrose proposed the weak form in 1969. The weak form says
that singularities which form from generic, asymptotically
flat initial data are hidden inside black hole event horizons.
No observer far away can see one. The strong form is
Penrose's later formulation (1979). It says that the maximal
Cauchy development of generic data is inextendible, so
general relativity stays deterministic. Both forms are open
in mathematics, in their general forms. Modern forms are
later work. Dafermos and Luk proved a C^0 stability result
for the Kerr Cauchy horizon in 2017. That result is C^0
extendibility past the Cauchy horizon. It bears against the
C^0 form of strong censorship.

The recorded algebra in this file is the Kerr family algebra:
the Kerr bound, the discriminant, and the horizon radii for a
record of mass M, spin a, and charge Q. That algebra sits in
the same file as background for the recorded class. The
censorship statements in this file are the schema forms
described below. They do not mention the Kerr bound or the
discriminant. Past the bound the discriminant is negative.
In interpretation, that case is read as a naked singularity
case.

The OpenRSI problems this library records in schema form: the
cosmic censorship Commons class, weak form and strong form.
The U4
library lean-penrose-inequality states the Penrose inequality,
which Penrose proposed in 1973 as a test of censorship. The U2
library lean-einstein-vlasov and the U3 library
lean-kerr-uniqueness are the named background on the matter
side and the Kerr side.

Neither Physlib nor Mathlib holds cosmic censorship in any
form. The audit is in the expansion run workspace, file
evidence/audit-u6.txt.

This file proves the horizon algebra of the Kerr family at the
level of recorded numbers: the discriminant bound, the spin
and charge bounds, the horizon radii identities, the extremal
and Schwarzschild cases, the area bound, the surface gravity
sign, and the discriminant consequence of a failed bound. It
states recorded schema forms of the weak form, the strong
form, and the combined statement. It does not prove them.
GAP.md names each gap.

## How the recorded data works

A Kerr family member in the class has numbers that the first
arguments use: the mass M, the spin a, and the charge Q.
`CensorshipData` records those numbers and the sign of the
mass. The results here run on the recorded numbers. They are
exact. Their scope is the recorded class, and the README says
so. The step from an evolving spacetime to the recorded
numbers is GAP item G1.
-/

namespace CosmicCensorship

/-- One Kerr family data set, at the level of recorded
numbers: the mass `mass`, the spin `spin` (the Kerr parameter
a), and the charge `charge`. -/
structure CensorshipData where
  /-- The mass M. -/
  mass : ℝ
  /-- The spin parameter a. -/
  spin : ℝ
  /-- The charge Q. -/
  charge : ℝ
  mass_nonneg : 0 ≤ mass

/-- The discriminant of the Kerr family: M^2 - a^2 - Q^2. The
recorded horizon radii formulas use the square root of this
number. -/
def discriminant (d : CensorshipData) : ℝ :=
  d.mass ^ 2 - d.spin ^ 2 - d.charge ^ 2

/-- The Kerr bound: a^2 + Q^2 <= M^2. Data past the bound has
a negative discriminant. In interpretation, data past the
bound is read as the recorded shadow of a naked singularity.
This file defines no horizon-existence predicate and proves
no claim about horizon existence. That step is a GAP line. -/
def KerrBound (d : CensorshipData) : Prop :=
  d.spin ^ 2 + d.charge ^ 2 ≤ d.mass ^ 2

/-- The outer horizon radius: r+ = M + sqrt (M^2 - a^2 - Q^2).
-/
noncomputable def rPlus (d : CensorshipData) : ℝ :=
  d.mass + Real.sqrt (discriminant d)

/-- The inner horizon radius: r- = M - sqrt (M^2 - a^2 - Q^2).
-/
noncomputable def rMinus (d : CensorshipData) : ℝ :=
  d.mass - Real.sqrt (discriminant d)

/-- The horizon area: A = 4 * pi * (r+^2 + a^2). -/
noncomputable def horizonArea (d : CensorshipData) : ℝ :=
  4 * Real.pi * (rPlus d ^ 2 + d.spin ^ 2)

/-- The surface gravity in recorded form:
(r+ - r-) / (2 * (r+^2 + a^2)). -/
noncomputable def surfaceGravity (d : CensorshipData) : ℝ :=
  (rPlus d - rMinus d) / (2 * (rPlus d ^ 2 + d.spin ^ 2))

/-- A recorded schema form of the weak cosmic censorship
conjecture, over the recorded class. `Admissible` and
`Visible` are parameters of the schema, predicates on the
record `CensorshipData`. That record holds only mass, spin,
and charge. The schema says no record that satisfies the
`Admissible` parameter satisfies the `Visible` parameter.
The field-level content of the conjecture, namely initial
data, the maximal Cauchy development, and genericity, is
not in the record. That content is the GAP step. This file
does not prove this statement. The general case is open.
Source: Penrose, Gravitational collapse: the role of general
relativity, Rivista del Nuovo Cimento 1 (1969). -/
def WeakCensorshipStatement
    (Admissible Visible : CensorshipData → Prop) : Prop :=
  ∀ d : CensorshipData, Admissible d → ¬ Visible d

/-- A recorded schema form of the strong cosmic censorship
conjecture, over the recorded class. `Admissible` and
`Inextendible` are parameters of the schema, predicates on
the record `CensorshipData`. That record holds only mass,
spin, and charge. The schema says each record that satisfies
the `Admissible` parameter satisfies the `Inextendible`
parameter. The field-level content of the conjecture,
namely initial data, the maximal Cauchy development, and
genericity, is not in the record. That content is the GAP
step. This file does not prove this statement. The general
case is open. Source: the weak form is Penrose (1969); the
strong form is Penrose's later formulation (1979). Modern
forms are later work. -/
def StrongCensorshipStatement
    (Admissible Inextendible : CensorshipData → Prop) : Prop :=
  ∀ d : CensorshipData, Admissible d → Inextendible d

/-- The recorded schema form of the cosmic censorship
conjecture, combined form, over the recorded class: the weak
schema form and the strong schema form together, with
`Admissible`, `Visible`, and `Inextendible` as parameters. -/
def CosmicCensorshipStatement
    (Admissible Visible Inextendible :
      CensorshipData → Prop) : Prop :=
  WeakCensorshipStatement Admissible Visible ∧
    StrongCensorshipStatement Admissible Inextendible

/-- First consequence of the Kerr bound: the discriminant is
nonnegative, so the horizon radii are real. -/
theorem discriminant_nonneg (d : CensorshipData)
    (h : KerrBound d) : 0 ≤ discriminant d := by
  unfold discriminant
  unfold KerrBound at h
  linarith

/-- Second consequence: the spin squared is at most the mass
squared. -/
theorem spin_sq_le_mass_sq (d : CensorshipData)
    (h : KerrBound d) : d.spin ^ 2 ≤ d.mass ^ 2 := by
  unfold KerrBound at h
  linarith [sq_nonneg d.charge]

/-- Third consequence: the charge squared is at most the mass
squared. -/
theorem charge_sq_le_mass_sq (d : CensorshipData)
    (h : KerrBound d) : d.charge ^ 2 ≤ d.mass ^ 2 := by
  unfold KerrBound at h
  linarith [sq_nonneg d.spin]

/-- Fourth consequence: the spin is at most the mass in
absolute value, |a| <= M. This is the extremality bound in its
common form. -/
theorem spin_abs_le_mass (d : CensorshipData)
    (h : KerrBound d) : |d.spin| ≤ d.mass :=
  abs_le_of_sq_le_sq (spin_sq_le_mass_sq d h) d.mass_nonneg

/-- Fifth consequence: the charge is at most the mass in
absolute value, |Q| <= M. -/
theorem charge_abs_le_mass (d : CensorshipData)
    (h : KerrBound d) : |d.charge| ≤ d.mass :=
  abs_le_of_sq_le_sq (charge_sq_le_mass_sq d h) d.mass_nonneg

/-- The horizon radii sum to 2 * M. -/
theorem rPlus_add_rMinus (d : CensorshipData) :
    rPlus d + rMinus d = 2 * d.mass := by
  unfold rPlus rMinus
  ring

/-- The horizon radii multiply to a^2 + Q^2, under the bound.
-/
theorem rPlus_mul_rMinus (d : CensorshipData)
    (h : KerrBound d) :
    rPlus d * rMinus d = d.spin ^ 2 + d.charge ^ 2 := by
  have hs : (Real.sqrt (discriminant d)) ^ 2
      = discriminant d :=
    Real.sq_sqrt (discriminant_nonneg d h)
  unfold rPlus rMinus
  have key : (d.mass + Real.sqrt (discriminant d))
      * (d.mass - Real.sqrt (discriminant d))
      = d.mass ^ 2 - (Real.sqrt (discriminant d)) ^ 2 := by
    ring
  rw [key, hs]
  unfold discriminant
  ring

/-- The inner radius is at most the outer radius. -/
theorem rMinus_le_rPlus (d : CensorshipData) :
    rMinus d ≤ rPlus d := by
  unfold rPlus rMinus
  have hs : (0 : ℝ) ≤ Real.sqrt (discriminant d) :=
    Real.sqrt_nonneg _
  linarith

/-- The mass is at most the outer radius. -/
theorem mass_le_rPlus (d : CensorshipData) :
    d.mass ≤ rPlus d := by
  unfold rPlus
  have hs : (0 : ℝ) ≤ Real.sqrt (discriminant d) :=
    Real.sqrt_nonneg _
  linarith

/-- The outer radius is at most 2 * M, under the bound. The
Schwarzschild radius is the largest horizon in the family. -/
theorem rPlus_le_two_mass (d : CensorshipData)
    (h : KerrBound d) : rPlus d ≤ 2 * d.mass := by
  have h1 : Real.sqrt (discriminant d) ≤ d.mass := by
    have h2 : discriminant d ≤ d.mass ^ 2 := by
      unfold discriminant
      linarith [sq_nonneg d.spin, sq_nonneg d.charge]
    calc Real.sqrt (discriminant d)
        ≤ Real.sqrt (d.mass ^ 2) := Real.sqrt_le_sqrt h2
      _ = d.mass := Real.sqrt_sq d.mass_nonneg
  unfold rPlus
  linarith

/-- The extremal case: at the bound, a^2 + Q^2 = M^2, the
outer radius is r+ = M. Together with `rPlus_add_rMinus`,
this also gives r- = M. -/
theorem extremal_rPlus (d : CensorshipData)
    (h : d.spin ^ 2 + d.charge ^ 2 = d.mass ^ 2) :
    rPlus d = d.mass := by
  have hd : discriminant d = 0 := by
    unfold discriminant
    linarith
  unfold rPlus
  rw [hd]
  simp

/-- The Schwarzschild case: with no spin and no charge, the
outer radius is 2 * M. -/
theorem schwarzschild_rPlus (d : CensorshipData)
    (ha : d.spin = 0) (hq : d.charge = 0) :
    rPlus d = 2 * d.mass := by
  have hd : discriminant d = d.mass ^ 2 := by
    unfold discriminant
    rw [ha, hq]
    ring
  unfold rPlus
  rw [hd, Real.sqrt_sq d.mass_nonneg]
  ring

/-- The radius identity: r+^2 + a^2 + Q^2 = 2 * M * r+, under
the bound. The area bound rests on this identity. -/
theorem rPlus_sq_add (d : CensorshipData)
    (h : KerrBound d) :
    rPlus d ^ 2 + d.spin ^ 2 + d.charge ^ 2
      = 2 * d.mass * rPlus d := by
  have hs : (Real.sqrt (discriminant d)) ^ 2
      = discriminant d :=
    Real.sq_sqrt (discriminant_nonneg d h)
  have hd : discriminant d
      = d.mass ^ 2 - d.spin ^ 2 - d.charge ^ 2 := rfl
  unfold rPlus
  nlinarith [hs, hd]

/-- The horizon area is nonnegative. -/
theorem horizonArea_nonneg (d : CensorshipData) :
    0 ≤ horizonArea d := by
  unfold horizonArea
  positivity

/-- The area bound: the horizon area of the family is at most
the Schwarzschild area 16 * pi * M^2, under the Kerr bound.
This is the Kerr case of the Penrose inequality of the U4
library. -/
theorem horizonArea_le (d : CensorshipData)
    (h : KerrBound d) :
    horizonArea d ≤ 16 * Real.pi * d.mass ^ 2 := by
  have h1 : rPlus d ^ 2 + d.spin ^ 2
      ≤ 2 * d.mass * rPlus d := by
    have hid := rPlus_sq_add d h
    linarith [sq_nonneg d.charge]
  have h2 : 2 * d.mass * rPlus d ≤ 4 * d.mass ^ 2 := by
    have hr := rPlus_le_two_mass d h
    have hr0 : (0 : ℝ) ≤ rPlus d :=
      le_trans d.mass_nonneg (mass_le_rPlus d)
    nlinarith [hr, hr0, d.mass_nonneg]
  calc horizonArea d
      = 4 * Real.pi * (rPlus d ^ 2 + d.spin ^ 2) := rfl
    _ ≤ 4 * Real.pi * (4 * d.mass ^ 2) :=
        mul_le_mul_of_nonneg_left (by linarith)
          (by positivity)
    _ = 16 * Real.pi * d.mass ^ 2 := by ring

/-- The surface gravity is nonnegative, under the bound, for
positive mass. The denominator is positive since r+ >= M > 0.
-/
theorem surfaceGravity_nonneg (d : CensorshipData)
    (h : KerrBound d) (hM : 0 < d.mass) :
    0 ≤ surfaceGravity d := by
  have hnum : rPlus d - rMinus d
      = 2 * Real.sqrt (discriminant d) := by
    unfold rPlus rMinus
    ring
  have hrp : (0 : ℝ) < rPlus d :=
    lt_of_lt_of_le hM (mass_le_rPlus d)
  have hden : (0 : ℝ) < 2 * (rPlus d ^ 2 + d.spin ^ 2) := by
    have hsq : (0 : ℝ) < rPlus d ^ 2 := pow_pos hrp 2
    linarith [sq_nonneg d.spin]
  unfold surfaceGravity
  exact div_nonneg (by rw [hnum]; positivity) (le_of_lt hden)

/-- The censorship algebra: past the Kerr bound, the
discriminant is negative. This theorem proves only that the
discriminant is negative. It proves no horizon statement,
and `rPlus` stays a defined recorded number in this case.
In interpretation, this case is read as the recorded data
of a naked singularity. -/
theorem no_horizon_of_bound_fails (d : CensorshipData)
    (h : d.mass ^ 2 < d.spin ^ 2 + d.charge ^ 2) :
    discriminant d < 0 := by
  unfold discriminant
  linarith

end CosmicCensorship

#print axioms CosmicCensorship.discriminant_nonneg
#print axioms CosmicCensorship.spin_sq_le_mass_sq
#print axioms CosmicCensorship.charge_sq_le_mass_sq
#print axioms CosmicCensorship.spin_abs_le_mass
#print axioms CosmicCensorship.charge_abs_le_mass
#print axioms CosmicCensorship.rPlus_add_rMinus
#print axioms CosmicCensorship.rPlus_mul_rMinus
#print axioms CosmicCensorship.rMinus_le_rPlus
#print axioms CosmicCensorship.mass_le_rPlus
#print axioms CosmicCensorship.rPlus_le_two_mass
#print axioms CosmicCensorship.extremal_rPlus
#print axioms CosmicCensorship.schwarzschild_rPlus
#print axioms CosmicCensorship.rPlus_sq_add
#print axioms CosmicCensorship.horizonArea_nonneg
#print axioms CosmicCensorship.horizonArea_le
#print axioms CosmicCensorship.surfaceGravity_nonneg
#print axioms CosmicCensorship.no_horizon_of_bound_fails
