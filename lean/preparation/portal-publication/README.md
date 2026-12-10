# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Small q-kernels for even q in bipartite digraphs with an out-branching

## Original statement

    Let $q\ge 4$ be an even integer and $D$ a finite source-free bipartite digraph with an out-branching. Must $D$ have a $q$-kernel $Q$ with $|Q|\le \frac{|V(D)|}{q+1}+1$?
    
    A $q$-kernel is a set of vertices $Q\subseteq V(D)$ with no arc of $D$ between its members. Every vertex of $D$ must be reachable from some vertex of $Q$ by a directed path of length at most $q$. Path length counts arcs, and paths of length zero are allowed.

## Source or original work

    Irena Penev, Maya Stein, and Ana Trujillo-Negrete, Small q-kernels in digraphs, arXiv:2608.00825v1 (1 August 2026). §1, p. 3, first paragraph after Theorem 1.6, “We do not know whether Theorem 1.6 also holds if q is even.” The theorem and the definition of out-branching are on p. 2. The definition of q-kernel is on p. 1 and the digraph conventions are in §2, p. 4.

## Definitions and assumptions

    The digraph has no loops and at most one arc in each ordered direction. Both $u\to v$ and $v\to u$ may occur. Its underlying undirected graph is bipartite. Every vertex has positive in-degree. An out-branching of $D$ is a spanning tree in $D$ with all arcs directed away from its root.
