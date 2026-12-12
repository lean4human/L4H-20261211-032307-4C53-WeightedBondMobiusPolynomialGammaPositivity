# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gamma-positivity of weighted bond Möbius polynomials

## Original statement

    Let $G$ be any finite simple graph with $n$ vertices and $k$ connected components, and put $d=n-k$. Prove that the sign-corrected Möbius polynomial $(-1)^d\mu_G(t)$ is $\gamma$-positive. That is, show that there are nonnegative real numbers $\gamma_0,\ldots,\gamma_{\lfloor d/2\rfloor}$ such that
    $$
    (-1)^d\mu_G(t)=\sum_{j=0}^{\lfloor d/2\rfloor}\gamma_j\,t^j(1+t)^{d-2j}.
    $$

## Source or original work

    Rafael S. González D’León and Michelle L. Wachs, Weighted Bond Posets and a New Chromatic Symmetric Function, arXiv:2608.08692v1 (2026), DOI 10.48550/arXiv.2608.08692. Conjecture 4.12, item one, Section 4, page 26.

## Definitions and assumptions

    A weighted partition $\pi$ of the vertices of $G$ is a set partition whose blocks $B$ induce connected subgraphs. Each block has an integer weight $w_B(\pi)\in\{0,\ldots,|B|-1\}$. The weighted bond poset $W\Pi_G$ consists of these weighted partitions. Its order $\alpha\le\beta$ requires the underlying partition of $\alpha$ to refine that of $\beta$. Whenever a block $B$ of $\beta$ is the union of $\ell$ blocks $A_1,\ldots,A_\ell$ of $\alpha$, the weights satisfy
    $$
    0\le w_B(\beta)-\sum_{i=1}^{\ell}w_{A_i}(\alpha)\le \ell-1.
    $$
    The minimum $\hat{0}$ consists of zero-weight singleton blocks. Use the incidence Möbius function, defined by $\mu_P(x,x)=1$ and $\mu_P(x,y)=-\sum_{x\le z<y}\mu_P(x,z)$ for $x<y$. Put $w(\pi)=\sum_{B\in\pi}w_B(\pi)$, where the sum runs over the underlying blocks. The Möbius polynomial is
    $$
    \mu_G(t)=\sum_{\pi\in\operatorname{Max}(W\Pi_G)}\mu_{W\Pi_G}(\hat{0},\pi)t^{w(\pi)}.
    $$
    The maximal elements have the connected components of $G$ as their blocks, with all allowed choices of weights. This definition gives $\mu_G(t)=1$ for the empty graph.

## Source attribution

Authors: Rafael S. González D’León, Michelle L. Wachs

Location: Conjecture 4.12, item one, Section 4, page 26.

González D’León and Wachs state the conjecture for arbitrary graphs. They prove the chordal case in Theorem 1.2 and Corollary 4.6, and report computational checks for connected graphs on at most seven vertices.

Previous manuscript commit: `717dd37a832c66f04be1139270dfd330758b0d65`

## 中文题面

设 $G$ 为任意有限简单图，有 $n$ 个顶点和 $k$ 个连通分量，令 $d=n-k$。证明经符号修正的莫比乌斯多项式 $(-1)^d\mu_G(t)$ 具有 $\gamma$-正性，即存在非负实数 $\gamma_0,\ldots,\gamma_{\lfloor d/2\rfloor}$，使下式成立。
$$
(-1)^d\mu_G(t)=\sum_{j=0}^{\lfloor d/2\rfloor}\gamma_j\,t^j(1+t)^{d-2j}.
$$
