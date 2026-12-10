# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Reyes Bustos–Wakayama Conjecture 4.5 on two-photon Rabi constraint polynomials

## Original statement

    For every nonnegative integer $N$ and each parity $\rho\in\{0,1\}$, does the constraint polynomial of the two-photon asymmetric quantum Rabi model satisfy both assertions?
    
    1. At critical coupling $x=1$, the following polynomial identity holds for every real bias $\varepsilon$.
    
    $$
    P_N(1,y)=\prod_{n=1}^{N}\bigl(y+2n(2n+2\rho-1)\bigr).
    $$
    
    2. For every $\varepsilon\ge 0$ and every $x>1$, the coefficients of $y^i$ in $P_N(x,y)$ are strictly positive for all $0\le i\le N$, and $P_N(x,y)\ne 0$ for every real $y>0$.

## Source or original work

    Cid Reyes Bustos and Masato Wakayama, *Two-photon quantum Rabi models – spectral degeneracy and symmetries*, arXiv:2609.00750v1, 1 September 2026. DOI 10.48550/arXiv.2609.00750. Definition 4.1 and Eq. (18) in §4.1, p. 18. Conjecture 4.5 in §4.2, p. 23.

## Definitions and assumptions

    Let $N\in\mathbb Z_{\ge 0}$ and $\rho\in\{0,1\}$. The model uses $x=(2g)^2$ and $y=\Delta^2$. For real $x$ and bias $\varepsilon$, write $P_k(x,y)=P_k^{(N,\rho,\varepsilon)}(x,y)$ and regard it as a polynomial in $y$ over $\mathbb R$. Definition 4.1 gives the recurrence below.
    
    $$
    \begin{aligned}
    P_0(x,y)&=1,\\
    P_1(x,y)&=y+2x(4N+2\rho+2\varepsilon-1)-4(1+\varepsilon),\\
    P_k(x,y)&=\bigl(y+2xk(4N+2\rho-2k+2\varepsilon+1)-4k(k+\varepsilon)\bigr)P_{k-1}(x,y)\\
    &\quad-4k(k-1)\bigl(2(N-k+1)+\rho\bigr)\bigl(2(N-k+1)+\rho-1\bigr)xP_{k-2}(x,y)
    \qquad(k\ge 2).
    \end{aligned}
    $$
    
    The second part uses the nonnegative bias in the $+\varepsilon$ branch of the constraint condition in §4, pp. 17–18, as recorded in TrureTuring issue #10148.
