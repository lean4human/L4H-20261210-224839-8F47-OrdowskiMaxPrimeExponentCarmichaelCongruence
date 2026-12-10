# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ordowski’s question on the maximum prime exponent modulo the Carmichael function

## Original statement

    Is there an odd positive integer $n$ such that $a(n)>1$ and
    
    $$
    n\equiv a(n)\pmod{\lambda(n)}?
    $$
    
    Ordowski also gives an equivalent formulation. Is there an odd positive integer $n$ such that $a(n)>1$ and $b^n\equiv b^{a(n)}\pmod n$ for every integer $b$?
    
    In a later OEIS comment, Ansh Mishra reports that the answer is no and cites joint work with Aryan Senthilkumar. The Lean target states that no such integer exists.

## Source or original work

    Thomas Ordowski posed the second numbered question in his December 2, 2019 comment in the COMMENTS section of The On-Line Encyclopedia of Integer Sequences, A051903.

## Definitions and assumptions

    For a positive integer $n$, let $v_p(n)$ denote the exponent of the prime $p$ in the prime factorization of $n$. The sequence $a(n)$ is defined by
    
    $$
    a(n)=\max_{\substack{p\mid n\\p\text{ prime}}}v_p(n),
    $$
    
    with the empty maximum equal to $0$. The Carmichael function $\lambda(n)$ is the exponent of the group of units modulo $n$. Equivalently, it is the least positive integer $k$ such that $u^k\equiv 1\pmod n$ for every integer $u$ coprime to $n$.
