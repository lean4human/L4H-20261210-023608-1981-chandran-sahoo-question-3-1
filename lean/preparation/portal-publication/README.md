# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chandran–Sahoo Question 3.1 on the cubicity upper bound for zero-divisor graphs

## Original statement

    Does $\operatorname{cub}(\Gamma(\mathbb Z/N\mathbb Z))=O(a(N)+\log N)$ hold uniformly as $N\to\infty$? In the equivalent base-two formulation, the proposed bound requires natural numbers $C$ and $N_0$ such that for every integer $N\ge\max\{2,N_0\}$ the graph $\Gamma(\mathbb Z/N\mathbb Z)$ admits a closed unit-cube representation of some dimension $d$ with
    $$d\le C\bigl(a(N)+\lceil\log_2 N\rceil\bigr).$$

## Source or original work

    L. Sunil Chandran and Suraj Kumar Sahoo, Boxicity of Zero Divisor Graphs, arXiv:2505.12376v1 (18 May 2025). §3, printed and PDF p. 10, Question 3.1, the upper bound on the right of the displayed inequality.

## Definitions and assumptions

    For $N\ge 2$, let $a(N)$ count the distinct prime divisors of $N$. The vertices of $\Gamma(\mathbb Z/N\mathbb Z)$ are the nonzero residues $x$ for which some nonzero residue $y$ satisfies $xy=0$ modulo $N$. Two distinct vertices are adjacent exactly when their product is zero modulo $N$. The cubicity $\operatorname{cub}(G)$ is the least dimension $d\ge 0$ of a closed unit-cube representation of $G$. Such a representation assigns each vertex $v$ a vector $f(v)\in\mathbb R^d$ and requires that distinct $u,v$ be adjacent exactly when $|f(u)_i-f(v)_i|\le 1$ for every coordinate $i$.
