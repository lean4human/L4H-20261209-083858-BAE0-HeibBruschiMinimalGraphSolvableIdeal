# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Heib–Bruschi Conjecture 80 on Solvable Ideals in Minimal Lie Algebra Graphs

## Original statement

    Let $K$ be any field of characteristic zero and $\mathfrak g$ a finite-dimensional Lie algebra over $K$. Fix a minimal-graph-admissible basis $b=(x_j)_{j=1}^n$ and let $G=(V,E)$ be the corresponding minimal graph. If the center $Z(\mathfrak g)$ is nonzero, must there exist a nonempty proper subset $W\subsetneq V$ with the ideal-graph-property such that $\operatorname{span}_K\{x_j:v_j\in W\}$ is a solvable Lie ideal of $\mathfrak g$?

## Source or original work

    Tim Heib and David Edward Bruschi, On the structural properties of Lie algebras via associated labeled directed graphs, arXiv:2601.16161v1 (2026). DOI 10.48550/arXiv.2601.16161. §IV.D, Conjecture 80, printed p. 46. Field notation is in §I, p. 2. The characteristic-zero assumption is at the start of §IV, p. 26. Admissibility is Definition 16 and Eq. (7), §II.A, p. 7. The minimal graph is given by Algorithm 1 and Definition 28, §II.B, p. 14. The ideal-graph-property is Definition 75, §IV.D, p. 43.

## Definitions and assumptions

    The field $K$ has characteristic zero, as assumed at the start of §IV.
    
    The basis is minimal-graph-admissible when there are coefficients $\alpha_{jk}=-\alpha_{kj}$ and a symmetric index map $\delta$ such that $[x_j,x_k]=\alpha_{jk}x_{\delta(j,k)}$. Use the convention $\delta(j,k)=0$ exactly when $\alpha_{jk}=0$, with $x_0=0$.
    
    The graph has one vertex $v_j$ per basis vector. It has an edge $v_j\to v_\ell$ labeled $v_k$ exactly when $[x_j,x_k]=\lambda x_\ell$ for some $\lambda\in K^\times$. The ideal-graph-property means that every edge whose source lies in $W$ has its target in $W$. Solvability of the ideal means its own derived series reaches zero. The assertion is quantified over every admissible basis and its graph.
