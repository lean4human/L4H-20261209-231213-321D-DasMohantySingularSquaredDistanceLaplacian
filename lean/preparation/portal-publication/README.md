# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Das–Mohanty conjecture on the Laplacian-like spectrum for singular squared-distance matrices

## Original statement

    Let $G=K_{n_1,\ldots,n_t}$ be a complete $t$-partite graph with part index set $I=\{1,\ldots,t\}$, where $t\ge 2$ and $n_i\ge 1$ for all $i\in I$. Put $N=\sum_{i\in I}n_i$, $s=|\{i\in I:n_i\ge 2\}|$ and $h=|\{i\in I:n_i=1\}|$. Its real squared-distance matrix $\Delta$ has entries $0$ on the diagonal, $4$ between distinct vertices in the same part and $1$ between vertices in different parts.
    
    Assume $\det\Delta=0$ and that the sum of all cofactors of $\Delta$ is nonzero. Equations (3.1)–(3.3) give the following functions on the list restricted to $S\subseteq I$.
    
    $$
    \Phi_S=\prod_{i\in S}(3n_i-4),\qquad
    \Psi_S=\sum_{i\in S}n_i\Phi_{S\setminus\{i\}},\qquad
    \Theta_S=\Phi_S+\Psi_S .
    $$
    
    The empty product is $1$ and the empty sum is $0$. Write $I_i=I\setminus\{i\}$. For $u$ in part $i$ and $v$ in part $j$, define the real symmetric Laplacian-like matrix $L$ by equation (3.6).
    
    $$
    L_{uv}=
    \begin{cases}
    \dfrac{\frac{n_i-1}{2}\Theta_{I_i}+(n_i-3)\Psi_{I_i}}{2\Psi_I}, & u=v,\\[6pt]
    -\dfrac{\frac12\Theta_{I_i}+\Psi_{I_i}}{2\Psi_I}, & u\ne v,\ i=j,\\[6pt]
    \dfrac{\Phi_{I\setminus\{i,j\}}}{\Psi_I}, & i\ne j .
    \end{cases}
    $$
    
    Is it true that for every such $G$ both conclusions hold?
    
    1. The multiset of positive eigenvalues of $L$ consists of $N-t$ copies of $\tfrac14$ and $h-1$ copies of $1$, counted with algebraic multiplicity.
    2. The inertia $(n_+(L),n_0(L),n_-(L))$, counting positive, zero and negative eigenvalues with algebraic multiplicity, equals $(N-s-1,1,s)$.

## Source or original work

    Joyentanuj Das and Sumit Mohanty, Inverse of the Squared Distance Matrix of a Complete Multipartite Graph, arXiv:2311.01069v2, 18 April 2024. Section 4, concluding unnumbered conjecture, clauses (i) and (ii), printed and PDF p. 13, beginning “We conclude the article with a conjecture.” The matrix L is defined by equation (3.6) on p. 6.

## Definitions and assumptions

    The number of parts is an integer $t\ge 2$ and each part size $n_i$ is a positive integer. Assume $\det\Delta=0$ and $\operatorname{cof}\Delta\ne 0$, where $\operatorname{cof}\Delta$ is the sum of all cofactors of $\Delta$. Theorem 2.4 identifies $\operatorname{cof}\Delta$ with $(-4)^{N-t}\Psi_I$, so the hypothesis gives $\Psi_I\ne 0$.
