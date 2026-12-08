# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sahbi’s Conjecture 4.1 on Bipartite Equality for All Positive k

## Original statement

    For every finite simple bipartite graph $G$ and every integer $k\ge 1$, the $k$-independence number and the upper $k$-star-forming number are equal, $\beta_k(G)=\mathrm{SF}_k(G)$.

## Source or original work

    Rafik Sahbi, Upper k-Star-Forming Sets, k-Independence, and Upper Domination, arXiv:2610.03785v2, 6 October 2026. DOI 10.48550/arXiv.2610.03785. §4, Conjecture 4.1 (Bipartite equality), printed p. 4 (PDF page 4). The latest arXiv version, v5, is a withdrawal notice.

## Definitions and assumptions

    A vertex set $I$ is $k$-independent if each vertex of the induced subgraph $G[I]$ has degree less than $k$. The maximum cardinality of such a set is $\beta_k(G)$. A vertex set $S$ is $k$-star-forming if for each vertex $v\in V(G)\setminus S$, the induced subgraph $G[S\cup\{v\}]$ contains a copy of $K_{1,k}$ that includes $v$. The copy may have extra edges among its leaves. A $k$-star-forming set is inclusion-minimal if every proper subset fails to be $k$-star-forming. The maximum cardinality among these inclusion-minimal sets is $\mathrm{SF}_k(G)$.
