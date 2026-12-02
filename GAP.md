# GAP, lean-cosmic-censorship

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: An evolving spacetime, the maximal Cauchy development of asymptotically flat initial data, gives the recorded data: one mass, one spin, and one charge for its Kerr end state. Source: open in Lean. Mathlib holds no Einstein evolution or Cauchy development API today, and neither library holds a Kerr metric file.
- G2: The weak cosmic censorship conjecture at field level: singularities from generic asymptotically flat data are hidden behind event horizons. Source: Penrose, Gravitational collapse: the role of general relativity, Rivista del Nuovo Cimento 1 (1969). Status: stated in Lean as WeakCensorshipStatement, not proved. The general case is open in mathematics.
- G3: The strong cosmic censorship conjecture at field level: the maximal Cauchy development of generic data is inextendible. Source: Penrose (1969); Christodoulou, The problem of a self-gravitating scalar field, Comm. Math. Phys. 105 (1986), for a modern form of the conjecture. Status: stated in Lean as StrongCensorshipStatement, not proved. The general case is open in mathematics.
- G4: The C^0 stability of the Kerr Cauchy horizon, one step on the strong side: the metric extends continuously past the Cauchy horizon for the stated class, while the development stays inextendible in stronger senses. Source: Dafermos and Luk, The interior of dynamical vacuum black holes I: The C^0-stability of the Kerr Cauchy horizon, Ann. of Math. 186 (2017), Main Theorem. Status: open in Lean. No Cauchy horizon API is built here.
- G5: The Kerr family at field level: a smooth Kerr-Newman metric in Lean, with its horizon radii, area, and surface gravity as field-level facts. The floor repo lean-geometry-pde proves Kerr Ric = 0 on a regular exterior chart, and the U3 repo lean-kerr-uniqueness states the uniqueness side. Status: the recorded radius, area, and surface gravity algebra is proved here. The field-level metric link is open in Lean.
- G6: The matter side at field level: collapse of a matter model forms the recorded end state and obeys the Kerr bound. The U2 repo lean-einstein-vlasov states the Einstein-Vlasov side, with the Rein and Rendall global existence theorem for small data. Source: Rein and Rendall, Commun. Math. Phys. 150 (1992), Theorem 1. Status: stated there, not proved. The bound for large data is open.
- G7: The Penrose inequality at field level, the 1973 test of censorship: a counterexample to the inequality would challenge the weak form. The U4 repo lean-penrose-inequality states it and proves its recorded consequences. Source: Huisken and Ilmanen (2001) and Bray (2001), Main Theorems, for the Riemannian case. Status: the spacetime case is open in mathematics, and the field-level link to censorship is open in Lean.

## Non-claims

- This library states the censorship conjectures and proves the Kerr family horizon algebra at recorded level.
- It does not prove the weak or the strong cosmic censorship conjecture.
- It does not build an evolving spacetime, a Cauchy development, or a Kerr metric.
