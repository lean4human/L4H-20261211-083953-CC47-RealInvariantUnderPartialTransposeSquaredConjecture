# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Real IPT-squared conjecture

## Original statement

    For every integer $n\ge 1$ and every real-linear map $\Phi\colon M_n(\mathbb R)\to M_n(\mathbb R)$ that is completely positive and has a Choi matrix invariant under partial transpose on its first tensor factor, prove that $\Phi^2=\Phi\circ\Phi$ is real entanglement breaking.
    
    That is, for every integer $r\ge 1$ and every positive semidefinite $P\in M_n(\mathbb R)\otimes M_r(\mathbb R)$, there exist an integer $k\ge 0$ and positive semidefinite matrices $A_j\in M_n(\mathbb R)$ and $B_j\in M_r(\mathbb R)$ for $1\le j\le k$ such that
    $$
    \bigl((\Phi\circ\Phi)\otimes\mathrm{id}_{M_r(\mathbb R)}\bigr)(P)=\sum_{j=1}^{k} A_j\otimes B_j .
    $$

## Source or original work

    Giulio Chiribella, Kenneth R. Davidson, Vern I. Paulsen, and Mizanur Rahaman. Positive Maps and Entanglement in Real Hilbert Spaces. Annales Henri Poincaré, 2023. Section Nine, subsection Two, page twenty-four of the arXiv version, the real case of Conjecture Nine dot Seven.

## Definitions and assumptions

    Here $M_n(\mathbb R)$ is the full real matrix algebra, and $E_{ij}$ are its standard matrix units. Complete positivity means that for every integer $s\ge 1$ the amplification $\Phi\otimes\mathrm{id}_{M_s(\mathbb R)}$ preserves positive semidefiniteness and commutes with transposition. Equivalently, the Choi matrix
    $$
    C_\Phi=\sum_{i,j=1}^{n} E_{ij}\otimes\Phi(E_{ij})
    $$
    is positive semidefinite. Invariance under partial transpose (IPT for a completely positive map) means
    $$
    (T_n\otimes\mathrm{id}_{M_n(\mathbb R)})(C_\Phi)=C_\Phi,\qquad T_n(X)=X^{\mathsf T}.
    $$
