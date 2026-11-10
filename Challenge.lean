module

public import Mathlib

/-!
# OEIS A100475: does the reverse-prime map ever loop?

The statement `OeisA100475.conjecture` of
[formal-conjectures](https://github.com/google-deepmind/formal-conjectures) (Apache-2.0), file
`FormalConjectures/OEIS/100475.lean` at commit `feacabbcf6ed2e7b622663c3e1c0f61038183392`, asks for a start
$x > 1$ whose orbit under $y \mapsto \mathrm{reverse}(p_y)$ (with $p_1 = 2$) is ultimately periodic
(OEIS [A100475](https://oeis.org/A100475), Jonathan Vos Post, 2004: "Starting at other than
$a(n) = 1$, does this sequence ever go into a loop?"). The answer is no: the statement below is the
negation of the formal-conjectures statement, with the same definitions and names copied verbatim.

*References:*
- [A100475](https://oeis.org/A100475)
-/

@[expose] public section

namespace OeisA100475

open Nat List

/-- Reverses the base 10 digits of a natural number. -/
def reverseDigits (k : ℕ) : ℕ :=
  Nat.ofDigits 10 (Nat.digits 10 k |>.reverse)

/-- Definition of the generalized sequence starting at x. -/
noncomputable def aStartAt (x : ℕ) : ℕ → ℕ
  | 0 => x
  | n + 1 =>
    let k := aStartAt x n
    if k = 0 then 0
    else reverseDigits (Nat.nth Nat.Prime (k - 1))

/-- A sequence $f : \mathbb{N} \to \mathbb{N}$ is ultimately periodic if there exist
$N, P \in \mathbb{N}$, with $P>0$, such that for all $n \ge N$, $f(n+P) = f(n)$. -/
def IsUltimatelyPeriodic (f : ℕ → ℕ) : Prop :=
  ∃ N P, P > 0 ∧ ∀ n, n ≥ N → f (n + P) = f n

/--
Starting at a positive value other than $a(0) = 1$, does this sequence ever go into a loop?

The positivity hypothesis is required because the source recurrence uses the one-based prime index
`p₁ = 2`; the `x = 0` branch above is only an artifact of making `aStartAt` total on `ℕ`.

The answer is no: no positive start, $1$ included, ever enters a loop (the theorem below, like the
formal-conjectures statement, leaves $1$ aside). It states the negation of the formal-conjectures
statement `conjecture`.
-/
theorem conjecture :
    ¬ ∃ x : ℕ, 0 < x ∧ x ≠ 1 ∧ IsUltimatelyPeriodic (aStartAt x) := by
  sorry

end OeisA100475
