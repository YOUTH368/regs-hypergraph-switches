<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# Weighted switch cubes, component counts, and cancellation orders

The [previous package](../regs-hypergraph-switches/) already refutes a
uniform bound for degree-preserving switches at each fixed uniformity
(k\ge 3). This supplement formalizes the expanded results in the
[existing preprint](https://github.com/YOUTH368/tempo2/blob/95e90a2e332db7735efac0b1f3927e91efdf8f6f/results/manuscripts/hyper/preprint.pdf).
It is a proof sync, not a claim that the mathematics is being announced
for the first time.

- [HyperMain.lean](HyperMain.lean): for any prescribed finite list of
  cycle lengths (r_i\ge 3), the degree fiber in the construction is
  indexed exactly by binary choices. Changing coordinates costs
  the sum of their lengths, also if relabeling is allowed as in the
  specified switch. At budget (b) there are
  (2^{\#\{i:r_i>b\}}) connected components in this family.
  The single-cycle specialization gives two nonisomorphic
  (k)-uniform realizations on (3r+k-3) vertices for (k,r\ge 3).
- [HyperBudget.lean](HyperBudget.lean): a linear **lower bound** on
  the switch budget sufficient for all degree fibers of a given order,
  and an exponential family of singleton components at a fixed budget.
  This is not an exact general budget.
- [HyperTrades.lean](HyperTrades.lean): exact cancellation orders of
  the constructed degree fibers. When edges may repeat these are
  nonnegative integer combinations of the lengths; when each is
  distinct these are subset sums. [The tripartite comparison](HyperStrict.lean)
  requires the permutation to preserve each named part.

The unbounded switch result addresses the vertex-degree question at
[REGS](https://www.dwest.web.illinois.edu/regs/hypdeg.html); this is not a
solution of the separate codegree question. See also
[Behrens et al.](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v20i4p14)
on small-switch obstructions and finite patterns, and
[Hubai et al.](https://pmc.ncbi.nlm.nih.gov/articles/PMC11095770/#sec008)
for a previously known nine-vertex, two-realization example. We make no
priority claim for that special case.

## Verify

The sixteen added modules are the exact source bytes from
[`tempo2` commit `95e90a2`](https://github.com/YOUTH368/tempo2/tree/95e90a2e332db7735efac0b1f3927e91efdf8f6f/results/manuscripts/audit).
The existing `RegsHyperSwitch.lean` is reused unchanged. An independent
fresh strict compile with Lean 4.33.1 and Mathlib
`0df444a360eaa60ab8c11dca51a86af692955474` passed; the eight named
endpoints used only the standard axioms. This is not journal review.

```sh
(cd regs-hypergraph-switches && lake update && lake exe cache get)
sh weighted-switch-cubes/replay.sh
```

The replay checks hashes and compiles into a fresh temporary directory.
Lean: [MIT](../regs-hypergraph-switches/LICENSE). This README:
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). AI assistance
was used in proof development, writing, and the Lean formalization.
