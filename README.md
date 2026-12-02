# lean-cosmic-censorship

[![Lean](https://github.com/richardsondx/lean-cosmic-censorship/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-cosmic-censorship/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Cosmic censorship in Lean. The library states recorded schema forms of the weak cosmic censorship conjecture and the strong cosmic censorship conjecture in Lean, over the recorded class. Each statement is a recorded schema form of the conjecture over the recorded class, with `Admissible`, `Visible`, and `Inextendible` named as parameters. The field-level content of the conjectures, namely initial data, the maximal Cauchy development, and genericity, is named as the GAP step. It proves the Kerr family horizon algebra, at the level of recorded numbers: the discriminant bound, the spin and charge bounds, the horizon radii identities, the extremal and Schwarzschild cases, the area bound, the surface gravity sign, and the discriminant consequence of a failed bound. Penrose proposed the weak form in 1969. The strong form is Penrose's later formulation (1979). Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of recorded numbers: mass, spin, and charge of a Kerr family member. Three sibling libraries are the named background: lean-einstein-vlasov on the matter side, lean-kerr-uniqueness on the Kerr side, and lean-penrose-inequality for the Penrose inequality, the 1973 test of censorship. This pilot imports none of them. GAP items G5, G6, and G7 name the links. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Neither Physlib nor Mathlib holds cosmic censorship in any form. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: cosmic censorship 0 files in Physlib, 0 in Mathlib. Censorship 0 and 0. Naked singularity 0 and 0. Apparent horizon 0 and 0. Cauchy development 0 and 0. Kerr 0 and 0. The one Physlib event horizon file is the FLRW cosmological horizon, not a black hole horizon. The 3 Mathlib Penrose hits are the string diagram widget for category theory.

## What Lean has checked

Seventeen named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `discriminant_nonneg` in [lean/CosmicCensorship.lean](lean/CosmicCensorship.lean): under the Kerr bound, the discriminant is nonnegative, so the horizon radii are real.
- `spin_sq_le_mass_sq` in [lean/CosmicCensorship.lean](lean/CosmicCensorship.lean): the spin squared is at most the mass squared.
- `charge_sq_le_mass_sq` in [lean/CosmicCensorship.lean](lean/CosmicCensorship.lean): the charge squared is at most the mass squared.
- `spin_abs_le_mass` in [lean/CosmicCensorship.lean](lean/CosmicCensorship.lean): the extremality bound, |a| <= M.
- `charge_abs_le_mass` in [lean/CosmicCensorship.lean](lean/CosmicCensorship.lean): the charge bound, |Q| <= M.
- `rPlus_add_rMinus` in [lean/CosmicCensorship.lean](lean/CosmicCensorship.lean): the horizon radii sum to 2 * M.
- `rPlus_mul_rMinus` in [lean/CosmicCensorship.lean](lean/CosmicCensorship.lean): the horizon radii multiply to a^2 + Q^2, under the bound.
- `rMinus_le_rPlus` in [lean/CosmicCensorship.lean](lean/CosmicCensorship.lean): the inner radius is at most the outer radius.
- `mass_le_rPlus` in [lean/CosmicCensorship.lean](lean/CosmicCensorship.lean): the mass is at most the outer radius.
- `rPlus_le_two_mass` in [lean/CosmicCensorship.lean](lean/CosmicCensorship.lean): the outer radius is at most 2 * M, under the bound.
- `extremal_rPlus` in [lean/CosmicCensorship.lean](lean/CosmicCensorship.lean): the extremal case, r+ = M. Together with `rPlus_add_rMinus`, this gives r- = M as well, so the two radii meet at M.
- `schwarzschild_rPlus` in [lean/CosmicCensorship.lean](lean/CosmicCensorship.lean): the Schwarzschild case, the outer radius is 2 * M.
- `rPlus_sq_add` in [lean/CosmicCensorship.lean](lean/CosmicCensorship.lean): the radius identity, r+^2 + a^2 + Q^2 = 2 * M * r+.
- `horizonArea_nonneg` in [lean/CosmicCensorship.lean](lean/CosmicCensorship.lean): the horizon area is nonnegative.
- `horizonArea_le` in [lean/CosmicCensorship.lean](lean/CosmicCensorship.lean): the area bound, the horizon area is at most the Schwarzschild area 16 * pi * M^2, under the bound.
- `surfaceGravity_nonneg` in [lean/CosmicCensorship.lean](lean/CosmicCensorship.lean): the surface gravity is nonnegative, under the bound, for positive mass.
- `no_horizon_of_bound_fails` in [lean/CosmicCensorship.lean](lean/CosmicCensorship.lean): past the Kerr bound, the discriminant is negative. The file does not prove a horizon statement, and `rPlus` stays a defined recorded number in this case. Interpretation: this case is read as the recorded data of a naked singularity.

Three statements sit in the same file, stated and not proved:

- `WeakCensorshipStatement`: a recorded schema form of the weak cosmic censorship conjecture over the recorded class, Penrose 1969. `Admissible` and `Visible` are parameters. The schema says no record that satisfies `Admissible` satisfies `Visible`. The record holds only mass, spin, and charge. The field-level content, namely initial data, the maximal Cauchy development, and genericity, is the GAP step.
- `StrongCensorshipStatement`: a recorded schema form of the strong cosmic censorship conjecture over the recorded class, Penrose's later formulation (1979). Modern forms are later work. `Admissible` and `Inextendible` are parameters. The schema says each record that satisfies `Admissible` satisfies `Inextendible`. The record holds only mass, spin, and charge, so the schema does not encode a maximal Cauchy development or genericity. That field-level content is the GAP step.
- `CosmicCensorshipStatement`: the combined recorded schema form, the weak schema form and the strong schema form together, with `Admissible`, `Visible`, and `Inextendible` as parameters.

Lean exits 0, no sorry, no admit.

## What this project covers

- The Kerr bound and its first consequences: discriminant, spin, and charge bounds.
- The horizon radii of the Kerr family, with their sum, product, and order.
- The extremal case and the Schwarzschild case.
- The horizon area and its bound by the Schwarzschild area.
- The surface gravity sign.
- The discriminant algebra past the bound. Interpretation: that case is the recorded shadow of a naked singularity.
- Recorded schema forms, in Lean, of the weak form, the strong form, and the combined conjecture, over the recorded class.

## What this project does not claim

- It does not prove the weak cosmic censorship conjecture. The general case is open in mathematics.
- It does not prove the strong cosmic censorship conjecture. The general case is open in mathematics.
- It does not build an evolving spacetime, a Cauchy development, an event horizon, or a Kerr metric in Lean. GAP.md names those steps.
- It does not claim any open problem as proved.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build CosmicCensorship
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/CosmicCensorship.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds no cosmic censorship file, no naked singularity file, and no Cauchy development file. Its one event horizon file is the FLRW cosmological horizon in Cosmology/FLRW/Distances.lean. Mathlib holds none of these either. Its 3 Penrose hits are the Penrose string diagram widget for category theory. This project is the first Lean statement of the recorded schema forms of the censorship conjectures in either library. The audit is in the expansion run workspace, file evidence/audit-u6.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-cosmic-censorship,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-cosmic-censorship: Cosmic censorship in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-cosmic-censorship}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
