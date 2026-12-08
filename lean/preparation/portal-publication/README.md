# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Oboudi’s totality conjecture for starlike trees of fixed order and degree

## Original statement

    For a finite simple graph $G$, let $I(G,x)=\sum_{r\ge 0}s_r(G)x^r$, where $s_r(G)$ is the number of independent vertex sets of size $r$. Write $\xi(G)$ for the greatest real root of $I(G,x)$. Oboudi writes $G\succeq H$ when $I(G,x)\le I(H,x)$ for every $x\in[\xi(G),0]$.
    
    Let $T(a_1,\ldots,a_k)$ be the tree obtained by joining a common center to one endpoint of each of $k$ disjoint paths on $a_1-1,\ldots,a_k-1$ vertices, respectively. Fix $k$ and a tuple sum $s$. Is every pair $G=T(a_1,\ldots,a_k)$ and $H=T(b_1,\ldots,b_k)$ in this family comparable, that is, does $G\succeq H$ or $H\succeq G$ always hold?

## Source or original work

    Mohammad Reza Oboudi, On the largest real root of independence polynomials of graphs, an ordering on graphs, and starlike trees, arXiv:1303.3222v1 (13 March 2013), DOI 10.48550/arXiv.1303.3222. arXiv:1303.3222v1, §6, printed p. 13, unnumbered totality conjecture immediately before Conjecture 3. The weak comparison is defined in §3, pp. 3–4. The tree construction is in §4, p. 6 and Figure 3 (p. 7).

## Definitions and assumptions

    Both tuples have $k$ entries and are weakly decreasing, with each entry at least $2$. They satisfy $\sum_{i=1}^k a_i=\sum_{i=1}^k b_i=s$. Thus both trees have $s-k+1$ vertices and a center of degree $k$. This degree is the maximum degree for $k\ge 2$.
