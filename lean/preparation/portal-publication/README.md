# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Yu et al.’s question on a common entangled state for all tensor partitions

## Original statement

    Prove or disprove that for every composite dimension $d$ there is a finite set $S$ of density matrices on $\mathbb{C}^d$ satisfying
    
    \[\forall U\in \mathrm{SU}(d)\;\exists \rho\in S\;\forall p\in\mathcal P_d,\qquad U\rho U^\dagger \notin \operatorname{Sep}(p).\]
    
    For each $U$, the same member $\rho$ must serve every partition.

## Source or original work

    Baichu Yu, Pooja Jayachandran, Adam Burchardt, Yu Cai, Nicolas Brunner and Valerio Scarani, Absolutely entangled sets of pure states for bipartitions and multipartitions, Phys. Rev. A 104, 032414 (2021), DOI 10.1103/PhysRevA.104.032414, arXiv:2106.16216v3. §III.B, p. 7, paragraph immediately after Corollary 2 (v3 main.tex, line 509).

## Definitions and assumptions

    A composite dimension has $d=ab$ for integers $a,b\ge 2$. Let $\mathcal P_d$ be the set of ordered factorizations $p=(d_1,\ldots,d_k)$ with $k\ge 2$, each $d_i\ge 2$, and $\prod_{i=1}^k d_i=d$. For each $p$, fix the mixed-radix identification of the tensor-product basis of $\bigotimes_{i=1}^k\mathbb{C}^{d_i}$ with the standard basis of $\mathbb{C}^d$. A density matrix is a positive semidefinite complex matrix of trace one. In these coordinates, $\operatorname{Sep}(p)$ is the real convex hull of all products $\tau_1\otimes\cdots\otimes\tau_k$ of local density matrices. Here $U^\dagger$ is the conjugate transpose.
