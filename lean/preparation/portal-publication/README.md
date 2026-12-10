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
    
    In a later OEIS comment, Ansh Mishra reports that the answer is no and cites joint work with Aryan Senthilkumar. The Lean target asserts the existence asked about in the original question.

## Source or original work

    Thomas Ordowski posed the second numbered question in his December 2, 2019 comment in the COMMENTS section of The On-Line Encyclopedia of Integer Sequences, A051903.

## Definitions and assumptions

    For a positive integer $n$, let $v_p(n)$ denote the exponent of the prime $p$ in the prime factorization of $n$. The sequence $a(n)$ is defined by
    
    $$
    a(n)=\max_{\substack{p\mid n\\p\text{ prime}}}v_p(n),
    $$
    
    with the empty maximum equal to $0$. The Carmichael function $\lambda(n)$ is the exponent of the group of units modulo $n$. Equivalently, it is the least positive integer $k$ such that $u^k\equiv 1\pmod n$ for every integer $u$ coprime to $n$.

## Source attribution

Authors: Thomas Ordowski

Location: OEIS A051903, COMMENTS (%C), the second numbered question in Thomas Ordowski’s comment of December 2, 2019.

Thomas Ordowski posed the question on December 2, 2019. Ansh Mishra reported the negative answer in an OEIS comment dated September 30, 2026 and cited his joint work with Aryan Senthilkumar.

Previous manuscript commit: `5c56f06003e33dd6c5ed0f59ef055c5bc74446c8`

## 中文题面

是否存在奇正整数 $n$，使得 $a(n)>1$，并且

$$
n\equiv a(n)\pmod{\lambda(n)}\,?
$$

Ordowski 也给出了等价表述。是否存在奇正整数 $n$，使得 $a(n)>1$，且对每个整数 $b$ 都有 $b^n\equiv b^{a(n)}\pmod n$？

Ansh Mishra 在后来补充的 OEIS 评论中报告答案为否，并引用他与 Aryan Senthilkumar 的合著论文。Lean 目标陈述原问所询问的存在性命题。

## Mathematical value

The question asks whether an odd integer with a repeated prime factor can be congruent to its largest prime factorization exponent modulo the exponent of its group of units. The formal target is the existence assertion asked about by Ordowski.

## 中文价值说明

此问考察含重复素因子的奇数能否与其素因数分解的最大指数模该数的单位群指数同余。形式化目标是 Ordowski 原问所询问的存在性命题。
