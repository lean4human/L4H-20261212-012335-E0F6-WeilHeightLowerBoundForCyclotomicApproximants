# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lower bound for the Weil height of cyclotomic approximants

## Original statement

    For a positive integer $n$ and an odd prime $p$, define the normalized block-sign Dirichlet series value by
    
    $$A_{n,p}=\frac{1}{\pi^{2n+1}}\sum_{\substack{j\ge 1\\j\ \mathrm{odd}}}\frac{\operatorname{sgn}\!\left(\sin\!\frac{\pi j}{4p}\right)}{j^{2n+1}}.$$
    
    The value $A_{n,p}$ is algebraic. For an algebraic number $\alpha$, let $a_0\prod_{k=1}^{d}(X-\alpha_k)\in\mathbb{Z}[X]$ be its primitive minimal polynomial over the integers, with $a_0>0$. Its absolute logarithmic Weil height is given by
    
    $$h(\alpha)=\frac{1}{d}\left(\log a_0+\sum_{k=1}^{d}\log\max\{1,|\alpha_k|\}\right).$$
    
    Prove that for every positive integer $n$ there is a real constant $C_n\ge 0$, depending only on $n$, such that for every odd prime $p$
    
    $$h(A_{n,p})\ge (2n+1)\log p-C_n\log\log p.$$
    
    This lower bound would match the upper bound $(2n+1)\log p+O_n(\log\log p)$ proved in Proposition Five dot Twelve.

## Source or original work

    Jesse D. Wei and Guo Wei posed this question in Heights, the second item of Section Six on page nineteen of Odd Zeta Values and the Secant Kernel, Part One.

## Definitions and assumptions

    The parameter $n$ is a positive integer and $p$ ranges over all odd primes. The series runs over the positive odd integers. All logarithms are natural.
