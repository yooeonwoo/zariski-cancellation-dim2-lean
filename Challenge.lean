/-
Copyright 2025 The Formal Conjectures Authors.
Modifications Copyright 2026 Eonwoo Yoo.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.RingTheory.FiniteType

@[expose] public section

/-!
# Zariski Cancellation Problem in Dimension Two over an Arbitrary Field

For every field $k$ (of any characteristic, including finite and imperfect fields) and every
finitely generated $k$-algebra $B$, if $k[x, y][X] \cong_k B[X]$ as $k$-algebras then
$k[x, y] \cong_k B$ as $k$-algebras.

This theorem was proved in characteristic $0$ by Fujita (1979) and Miyanishi–Sugie (1980),
extended to perfect fields of positive characteristic by Russell (1981), and established over
arbitrary (including imperfect) fields by Bhatwadekar and Gupta (2015). Our algebraic proof via
exponential maps and homogenization adapts Derksen–Hadas–Makar-Limanov (2001) and
Crachiola–Makar-Limanov (2005, 2008). By contrast, Zariski cancellation fails in higher
dimensions: in positive characteristic for $n \ge 3$ (Gupta 2014) and over $\mathbb{C}$ in
dimension $4$ (OpenAI 2026).

This file states `zariski_cancellation_problem.variants.dim_two` and its supporting definition
`IsCancellative` from `google-deepmind/formal-conjectures`
(`FormalConjectures/Arxiv/2208.14736/ZariskiCancellation.lean` at commit
`f606af160664c5a10952e9a957b100a1cd45bbeb`) verbatim. Upstream places the theorem in
`namespace Arxiv.«2208.14736»`; because Palomar Comparator requires unescaped identifier
components in `comparator.json` `theorem_names`, the definition `IsCancellative` remains in
`Arxiv.«2208.14736»` while the compared theorem is declared in `namespace ZariskiCancellation`
with the identical type (following `PALOMAR-2026-11-06-000008` and `PALOMAR-2026-11-28-000045`).

*References:*
- T. Fujita, *On Zariski problem*, Proc. Japan Acad. Ser. A **55** (1979), 106–110.
- M. Miyanishi, T. Sugie, *Affine surfaces containing cylinderlike open sets*, J. Math. Kyoto
  Univ. **20** (1980), 11–42.
- P. Russell, *On affine-ruled rational surfaces*, Math. Ann. **255** (1981), 287–302.
- H. Derksen, O. Hadas, L. Makar-Limanov, *Newton polytopes of invariants of additive group
  actions*, J. Pure Appl. Algebra **156** (2001), 187–197.
- A. Crachiola, L. Makar-Limanov, *On the rigidity of small domains*, J. Algebra **284** (2005),
  1–12; *An algebraic proof of a cancellation theorem for surfaces*, J. Algebra **320** (2008),
  3113–3116.
- S. M. Bhatwadekar, N. Gupta, *A note on the cancellation property of $k[X, Y]$*, J. Algebra
  Appl. **14** (2015), 1540007, https://doi.org/10.1142/S0219498815400071.
- N. Gupta, *The Zariski Cancellation Problem and related problems in Affine Algebraic Geometry*,
  arXiv:2208.14736 (2022).
-/

namespace Arxiv.«2208.14736»

open Polynomial

/--
A finitely generated `k`-algebra `A` is cancellative if for all finitely generated `k` algebras `B` such that
`B[X] ≅ₖ A[X]` we have `B ≅ₖ A`.
-/
def IsCancellative (k A : Type*) [Field k]
    [CommRing A] [Algebra k A] [Algebra.FiniteType k A] : Prop := ∀ {B : Type*}
    [CommRing B] [Algebra k B] [Algebra.FiniteType k B], Nonempty (A[X] ≃ₐ[k] B[X]) →
    Nonempty (A ≃ₐ[k] B)

end Arxiv.«2208.14736»

namespace ZariskiCancellation

open Arxiv.«2208.14736»

/--
The two variable polynomial ring `k[X, Y]` is cancellative in any characteristic.
-/
theorem zariski_cancellation_problem.variants.dim_two {k : Type*} [Field k] :
    IsCancellative k (MvPolynomial (Fin 2) k) := by
  sorry

end ZariskiCancellation
