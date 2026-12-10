# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wolford's Generalized Binomial Biroot Conjecture 3.4

## Original statement

    Fix positive real numbers $x$ and $c$ and a positive integer $n$. For each positive integer $m$, consider the generalized binomial biroot quotient
    
    $$
    \beta_m^n(x,c)=
    \frac{\displaystyle\sum_{k=0}^{\lceil m/n\rceil}
      x^k c^{m-nk}\binom{m}{nk}}
    {\displaystyle\sum_{k=0}^{\lceil m/n\rceil-1}
      x^k c^{m-nk-1}\binom{m}{nk+1}}.
    $$
    
    Both sums include their upper endpoints. Use integer exponents for $c$ and set $\binom{m}{j}=0$ for $j>m$. Show that the denominator is positive for each positive integer $m$ and prove Wolford's convergence conjecture
    
    $$
    \lim_{m\to\infty}\beta_m^n(x,c)=\sqrt[n]{x}.
    $$

## Source or original work

    Isaac Wolford, Combinatorial and Gaussian Foundations of Rational Nth Root Approximations: Theorems and Conjectures, arXiv:2508.14095v3 (2025). §3.1.3, Conjecture 3.4 and the defining display immediately above it, printed p. 9 and PDF p. 9.

## Definitions and assumptions

    $x,c\in\mathbb{R}$, $x>0$, $c>0$, and $n\in\mathbb{N}$ with $n\ge 1$. The limit uses all positive integer orders $m$. The root is the positive real $n$th root.
