# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gao’s Hurwitz zeta and digamma conjecture

## Original statement

    Is the following conjecture true for every real $q>0$? The function $F_q$ is strictly convex and strictly increasing on $(0,1)$. Its left-hand limit $L_q=\lim_{s\to 1^-}F_q(s)$ is finite, and for every $s\in(0,1)$,
    $$
    s<F_q(s)<C_q(s),\qquad C_q(s)=F_q(0)+(L_q-F_q(0))s.
    $$
    The affine upper bound is best possible in the pointwise sense. For every $a,b\in\mathbb{R}$, if $F_q(s)\le a+bs$ for all $s\in(0,1)$, then $C_q(s)\le a+bs$ for all $s\in(0,1)$.

## Source or original work

    Liwen Gao, Axioms, volume 15, issue 8, article 577, 2026, Section Four, Conjecture Two, page ten.

## Definitions and assumptions

    For real $q>0$, let $\zeta(s,q)$ be the classical Hurwitz zeta function, obtained by analytically continuing $\sum_{n=0}^{\infty}(n+q)^{-s}$ from $\operatorname{Re}(s)>1$ away from $s=1$. Let $\psi$ be the logarithmic derivative of the gamma function. Set $F_q(s)=\zeta(s,q)-\psi(1-s)$ for real $0\le s<1$. The value $F_q(0)$ uses this same formula at zero.
