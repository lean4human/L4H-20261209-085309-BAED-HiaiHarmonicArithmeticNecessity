# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Necessity in Hiai’s quasi-harmonic versus quasi-arithmetic matrix mean inequality in dimension two

## Original statement

    Fix $0<\alpha<1$ and $p,q>0$. For positive definite complex matrices $A,B$, define Hiai's weighted quasi-harmonic and quasi-arithmetic means by
    $$
    \begin{aligned}
    \mathcal H_{\alpha,p}(A,B)
      &= \left(\bigl((1-\alpha)(A^p)^{-1}+\alpha(B^p)^{-1}\bigr)^{-1}\right)^{1/p},\\
    \mathcal A_{\alpha,q}(A,B)
      &= \bigl((1-\alpha)A^q+\alpha B^q\bigr)^{1/q}.
    \end{aligned}
    $$
    If $\mathcal H_{\alpha,p}(A,B)\le\mathcal A_{\alpha,q}(A,B)$ in the Loewner order for every pair of positive definite complex $2\times2$ matrices $A,B$, must both $p\ge1$ and $q\ge1$ hold?

## Source or original work

    Fumio Hiai, Various inequalities between quasi-arithmetic mean and quasi-geometric type means for matrices, arXiv:2508.20309v2 (25 September 2025). §5, item (4), p. 45, poses the necessity question and gives sufficiency via Theorem 4.16. Definitions are in §2.1(i)–(ii), p. 4, and §2.2(a), p. 7.

## Definitions and assumptions

    The weight and exponents are fixed across all inputs in the premise. Real powers use spectral functional calculus and the inverse is the ordinary matrix inverse. The Loewner order $X\le Y$ means that $Y-X$ is positive semidefinite.
    
    Hiai asks about the comparison for all positive semidefinite pairs in all finite dimensions. On that domain the weighted harmonic mean of $X,Y$ is defined by the limit of $(X+\varepsilon I)!_\alpha(Y+\varepsilon I)$ as $\varepsilon\downarrow0$. The Lean target tests the necessity on positive definite pairs in dimension two. Every such pair is also among the pairs in Hiai's question.
