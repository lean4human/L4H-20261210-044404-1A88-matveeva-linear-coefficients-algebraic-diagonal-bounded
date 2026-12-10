# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Matveeva’s Conjecture 4.1 on Algebraicity, Diagonals, and Global Boundedness

## Original statement

    Let $d\in\mathbb{N}$ and $a_k,b_k\in\mathbb{Q}$ for $0\le k\le d$, with $a_k\ne0$ for each of these indices. Let $(s_n)_{n\ge0}$ be any rational sequence satisfying
    $$
    \sum_{k=0}^{d}(a_k n+b_k)s_{n-k}=0 \qquad (n\ge d).
    $$
    For its generating series $S(x)=\sum_{n\ge0}s_nx^n$, the following three conditions are equivalent.
    
    1. $S(x)$ is algebraic over $\mathbb{Q}(x)$.
    2. $S(x)$ is the diagonal of a rational function over $\mathbb{Q}$ in finitely many variables.
    3. $S(x)$ is globally bounded.

## Source or original work

    Anastasia Matveeva, On the integrality of some P-recursive sequences, arXiv:2511.02121v1 (3 November 2025). §4, Conjecture 4.1 and the immediately following paragraph, printed and PDF p. 10. See Definitions 1.4–1.5 on p. 4 and Definition 3.1 and Propositions 3.2–3.3 on p. 8.

## Definitions and assumptions

    The initial values $s_0,\ldots,s_{d-1}$ range over all rational tuples, and the conjecture concerns every sequence satisfying the recurrence. Each $a_k n+b_k$ has degree exactly one in $n$.
    
    For a rational function $R=P/Q$ in $m\ge1$ variables, with $P,Q\in\mathbb{Q}[x_1,\ldots,x_m]$ and $Q(0,\ldots,0)\ne0$, the diagonal of its Taylor expansion is
    $$
    \operatorname{Diag}(R)(x)=\sum_{n\ge0}[x_1^n\cdots x_m^n]R(x_1,\ldots,x_m)\,x^n.
    $$
    Global boundedness means that there exists a single $C\in\mathbb{Z}\setminus\{0\}$ with $C^n s_n\in\mathbb{Z}$ for every $n\ge1$, and that there exists a real $\rho>0$ such that $\sum_{n=0}^{\infty}s_nz^n$ converges for every $z\in\mathbb{C}$ with $|z|<\rho$.
