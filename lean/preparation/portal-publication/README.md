# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    CayleyPy-4 Conjecture 11 on the Diameter for Consecutive Four-Cycles

## Original statement

    Does the following diameter formula hold for every integer $n\ge 6$ in the Cayley graph defined below?
    $$
    D_4(n)=
    \begin{cases}
    \dfrac{n(n-1)}{6}-1, & n\equiv 0,1\pmod{3},\\
    \dfrac{n(n-1)}{6}+\dfrac{2}{3}, & n\equiv 2\pmod{3}.
    \end{cases}
    $$

## Source or original work

    A. Chervov et al., CayleyPy-4: AI-Holography. Towards analogs of holographic string dualities for AI tasks, arXiv:2603.22195v1, 23 March 2026. DOI 10.48550/arXiv.2603.22195. §8.5, Conjecture 11, printed p. 57, complete k = 4 clause for every n ≥ 6.

## Definitions and assumptions

    The vertices are all permutations in $S_n$ of $\{0,\ldots,n-1\}$. For each $0\le i\le n-4$, take the cycle $c_i=(i\ i+1\ i+2\ i+3)$ and its inverse. The cycle sends $i$ successively to $i+1$, $i+2$, $i+3$, and back to $i$, fixing the other points. An edge joins $g$ to $gs$ for each $s\in\{c_i,c_i^{-1}:0\le i\le n-4\}$. Thus $D_4(n)$ is the diameter in the undirected shortest-path metric on the full symmetric group.
