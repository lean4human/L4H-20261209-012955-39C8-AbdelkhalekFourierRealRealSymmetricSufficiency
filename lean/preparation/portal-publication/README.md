# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Abdelkhalek et al., Conjecture V.9 on real-real symmetric states for Fourier observables

## Original statement

    For a fixed pair of Rényi orders $\alpha,\beta$, write $f(\rho)=(H_\alpha(p_X^\rho),H_\beta(p_Y^\rho))$. A density state $\rho$ is optimal if every density state $\tau$ whose two entropy coordinates are at most the corresponding coordinates of $f(\rho)$ satisfies $f(\tau)=f(\rho)$.
    
    For every such optimal $\rho$ with the cyclic Fourier overlap, does there exist a real unit vector $\phi\in\mathbb R^d$ satisfying $\phi_j=\phi_{d-j}$ for every $1\le j<d$, such that its pure state $\sigma=|\phi\rangle\langle\phi|$ has $f(\sigma)=f(\rho)$?

## Source or original work

    Kais Abdelkhalek, René Schwonnek, Hans Maassen, Fabian Furrer, Jörg Duhme, Philippe Raynal, Berthold-Georg Englert and Reinhard F. Werner, “Optimality of entropic uncertainty relations”, arXiv:1509.00398v1 (1 September 2015). §V.E, p. 22, Conjecture V.9. See §V.C, p. 18, Lemma V.5 and Eq. (54), and §II, pp. 4–5, Eqs. (6), (7), and (9).

## Definitions and assumptions

    The dimension $d$ is a positive integer. In the $X$ basis each density state is a Hermitian positive semidefinite complex $d\times d$ matrix of trace one. The overlap matrix and probabilities are given by Eq. (9) and the Born rule, with $j,k\in\{0,\ldots,d-1\}$.
    
    $$
    U_{jk}=d^{-1/2}e^{2\pi i jk/d},\qquad
    p_X^\rho(j)=\rho_{jj},\qquad p_Y^\rho(k)=(U^\dagger\rho U)_{kk}.
    $$
    
    Each order independently belongs to $[1/2,\infty]$, as allowed by §II. Conjecture V.9 adds no duality constraint. Use Eq. (6) with natural logarithms and the continuous value $0\log0=0$.
    
    $$
    H_a(p)=\begin{cases}
    \log(\sum_j p_j^a)/(1-a),&a<\infty,\ a\ne1,\\
    -\sum_j p_j\log p_j,&a=1,\\
    -\log\max_j p_j,&a=\infty.
    \end{cases}
    $$
