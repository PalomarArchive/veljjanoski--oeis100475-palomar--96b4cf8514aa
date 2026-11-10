# OEIS A100475: the reverse-prime map never loops

[![CI](https://github.com/veljjanoski/oeis100475-palomar/actions/workflows/ci.yml/badge.svg)](https://github.com/veljjanoski/oeis100475-palomar/actions/workflows/ci.yml)

A Lean 4 proof answering the question in [OEIS A100475](https://oeis.org/A100475), prepared for the
[Palomar](https://palomar-registry.org/) registry (submission form:
<https://submit.palomar-registry.org/>).

Let $f(y)$ be the decimal reversal of the $y$-th prime, so $f(1) = 2$, $f(2) = 3$, $f(5) = 11$ and
$f(11) = 13$. The sequence A100475 is the orbit of $1$ under $f$, and its entry asks (Jonathan Vos
Post, 2004) whether the orbit of any other positive start ever enters a loop. It never does.

- `OeisA100475.conjecture`: there is no $x > 0$, $x \neq 1$, whose sequence `aStartAt x` is
  ultimately periodic. This is the negation of the statement `conjecture` of formal-conjectures,
  which asks for such an $x$.

The definitions `reverseDigits`, `aStartAt` and `IsUltimatelyPeriodic` in `Challenge.lean` are
copied verbatim from [formal-conjectures](https://github.com/google-deepmind/formal-conjectures)
(`FormalConjectures/OEIS/100475.lean` at commit `feacabbcf6ed2e7b622663c3e1c0f61038183392`),
where the original statement is left as `sorry`.

The proof (`Solution.lean` and the modules under `Solution/`): since $p_y > y$ and a prime never
ends in the digit $0$, the number of decimal digits never decreases along an orbit, so on a cycle it
is a constant $D$ and every cycle element $v$ satisfies $p_v < 10^D$. For $D \leq 4$ this forces
$v \leq 1229$; the first $1230$ primes are certified by a kernel walk with trial division, and an
escape-time ranking checked by the kernel shows that every orbit leaves $\lbrace 1, \ldots, 1229 \rbrace$.
For $D \geq 5$ it contradicts $\pi'(10^D) < 10^{D-1}$, where $\pi'(N)$ counts the primes below $N$: for
$D = 5, \ldots, 8$ this is Legendre's sieve count with the $62$ primes up to $300$,
$\pi'(N) \leq 62 + \varphi(N-1, 62) - 1$, evaluated by the kernel
(in chunks of at most $30000$ recursion nodes for $10^7$ and $10^8$); for $D \geq 9$ it follows from
Chebyshev's bound $\theta(x) \leq x \log 4$ through $\pi(x) \log y \leq \theta(x) + y \log y$ with
$y = 10^{D-2}$, using $\log 4 < 1.3863$ and $\log 10 > 2.2794$.

## Repository map

- `Challenge.lean`: the statement (with `sorry`) a reader audits.
- `Solution.lean`: the same declaration with a proof; `Solution/Basic.lean`, `Solution/Sieve7.lean`,
  `Solution/Sieve8.lean` and `Solution/Tables.lean` hold the parts (one module per heavy kernel
  computation, so that each build process stays below about 4 GB).
- `comparator.json`: the declarations `lake comparator` checks.
- `formalization.yaml`: provenance, authorship, automation and review metadata.
- `scripts/`, `test/`, `Gemfile*` and `.github/workflows/ci.yml` come from
  [PalomarTemplate](https://github.com/PalomarRegistry/PalomarTemplate).

Build with `lake exe cache get && lake build` (about five minutes after the Mathlib cache); check
with `scripts/verify-comparator.sh` (Linux, needs `bwrap`).

## Licence

Apache License 2.0, see `LICENSE`. The definitions and statement copied from formal-conjectures
are also under Apache-2.0.

AI-usage disclosure: Claude (Anthropic) was used as assistant.
