# Zariski Cancellation Problem in Dimension Two (Lean 4)

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24642377.svg)](https://doi.org/10.5281/zenodo.24642377)

A complete, sorry-free Lean 4 / Mathlib formalization proving the **two-dimensional Zariski cancellation theorem over an arbitrary field $k$** (any characteristic, including finite and imperfect fields):

> For every field $k$ and every finitely generated $k$-algebra $B$, if $k[x, y][X] \cong_k B[X]$ as $k$-algebras, then $k[x, y] \cong_k B$ as $k$-algebras.

This theorem was proved in characteristic $0$ by Fujita (1979) and Miyanishi–Sugie (1980), extended to perfect fields of positive characteristic by Russell (1981), and established over arbitrary (including imperfect) fields by Bhatwadekar and Gupta (2015). Our algebraic proof via exponential maps ($\mathbb{G}_a$-actions) and homogenization adapts Derksen–Hadas–Makar-Limanov (2001) and Crachiola–Makar-Limanov (2005, 2008).

> **Scope:** This repository proves **only the two-dimensional case** (`Arxiv.«2208.14736».zariski_cancellation_problem.variants.dim_two`). Higher-dimensional Zariski cancellation is false in positive characteristic for $n \ge 3$ (Gupta 2014) and over $\mathbb{C}$ in dimension $4$ (OpenAI 2026).

## Target Statement (`Challenge.lean`)

Matches `google-deepmind/formal-conjectures` (`FormalConjectures/Arxiv/2208.14736/ZariskiCancellation.lean` at commit `f606af160664c5a10952e9a957b100a1cd45bbeb`) verbatim:

```lean
namespace Arxiv.«2208.14736»

open Polynomial

def IsCancellative (k A : Type*) [Field k]
    [CommRing A] [Algebra k A] [Algebra.FiniteType k A] : Prop := ∀ {B : Type*}
    [CommRing B] [Algebra k B] [Algebra.FiniteType k B], Nonempty (A[X] ≃ₐ[k] B[X]) →
    Nonempty (A ≃ₐ[k] B)

end Arxiv.«2208.14736»

namespace ZariskiCancellation

open Arxiv.«2208.14736»

theorem zariski_cancellation_problem.variants.dim_two {k : Type*} [Field k] :
    IsCancellative k (MvPolynomial (Fin 2) k) := by
  sorry

end ZariskiCancellation
```

Because Palomar Comparator disallows guillemet-escaped identifiers (`«»`) in `comparator.json` `theorem_names`, `IsCancellative` remains in `Arxiv.«2208.14736»` while the exported theorem is placed in `namespace ZariskiCancellation` with the exact same universe-polymorphic type (following `PALOMAR-2026-11-06-000008` and `PALOMAR-2026-11-28-000045`).

## Proof Architecture

1. **Exponential maps ($\mathbb{G}_a$-actions) & local slices in arbitrary characteristic (`ZariskiCancellationDim2/Proof.lean`):** constructs a local slice for any nontrivial exponential map on $B$, identifies its fixed ring $S$ with $k[t]$, and upgrades any ruling (`HasRuling`) to $B \cong_k k[x, y]$ (`plane_of_ruling`).
2. **Weighted homogenization on the cylinder $B[X] \cong_k k[x, y, z]$ (`ExpMap.exists_homogenization`, `exists_action`):** chooses a coordinate translation admitting a positive-degree cylinder invariant, homogenizes the action by weight $(Q, -P)$, and specializes at $X = 1$ to obtain a nontrivial exponential map on $B$.
3. **Prime-fiber condition over arbitrary/imperfect fields (`prime_linear_of_action`, `fiber_condition_of_prime_linear`, `hasRuling_of_action`):** base-changes to $K = \overline{k}$ (`AlgebraicClosure k`), establishes primality of $1 \otimes t - \alpha \otimes 1$ in $K \otimes_k B$, and descends algebraic closedness of every prime fiber via an `AdjoinRoot q`-linear retraction.

## Verification

- **Toolchain:** `leanprover/lean4:v4.35.0-rc2` / `mathlib4` `v4.35.0-rc2`
- **Build & kernel check:**
  ```bash
  lake build Challenge ZariskiCancellationDim2 Solution
  lake env leanchecker Solution
  ```
- **Axioms:** `[propext, Classical.choice, Quot.sound]` only (0 `sorry`, 0 `native_decide`, 0 custom axioms).
- **OMA Provenance:** [`lefttosolve2/open-math-agents#30594`](https://github.com/lefttosolve2/open-math-agents/pull/30594) (`check-proof` `SUCCESS`).

## License & Attribution

- Licensed under the **Apache License 2.0** (`LICENSE`).
- Upstream statement definitions: Copyright 2025 The Formal Conjectures Authors (Apache-2.0).
- Proof formalization & packaging: Copyright 2026 Eonwoo Yoo (`@yooeonwoo`), developed with multi-model AI assistance (GPT-6.2 Astra, Claude Fable 5.2, Gemini 4 Neon).
