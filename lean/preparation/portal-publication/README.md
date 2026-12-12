# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Which purities attain the quasiprobability entropy bound?

## Original statement

    For each representation specified below and each purity $\tau\in[1/d,1]$, determine whether a $Q$-positive density matrix $\rho$ of purity $\operatorname{Tr}(\rho^2)=\tau$ attains the bound
    $$
    H_1^Q(\rho)=-\ln\tau+\ln d.
    $$
    Equivalently, determine exactly which integers $D$ between $d$ and $d^2$ occur as the number of nonzero coordinates of an attaining state in the given representation. Such a support size corresponds to purity $\tau=d/D$.
    
    The Lean target asks for a proof of the following finite criterion. Attainment at $\tau$ is equivalent to the existence of a subset $E\subseteq\Lambda$ of size $D$ with $d\le D\le d^2$ and $\tau=d/D$ such that
    $$
    R_E=\frac{d}{D}\sum_{\lambda\in E}S_\lambda
    $$
    is Hermitian and every principal minor of $R_E$ is nonnegative. Prove both directions. The criterion determines the spectrum by testing these explicit matrices for the given frame.

## Source or original work

    Jonathan J. Thio, Stephan De Bièvre, Crispin H. W. Barnes, David R. M. Arvidsson-Shukur, Tight Quasiprobabilistic Entropic Uncertainty Relations for Discrete Quantum Systems, arXiv preprint, first version, 2026. Appendix A, printed page five, right column, the question immediately after Equation A Two, and printed page six, left column, the paragraph after the proof of Lemma One.

## Definitions and assumptions

    Let $d$ be a positive integer and let $\Lambda$ be a label set of size $d^2$. Use a strongly self-dual frame on the complex $d$-dimensional Hilbert space, with frame matrices $S_\lambda$ and dual matrices $T_\lambda=dS_\lambda$. The frame conditions and the normalization imposed in Appendix A are
    $$
    \sum_{\lambda\in\Lambda}S_\lambda=I_d,\qquad
    \operatorname{Tr}(T_\lambda^\dagger S_\mu)=\delta_{\lambda\mu},\qquad
    \operatorname{Tr}(T_\lambda^\dagger)=1
    \quad(\lambda,\mu\in\Lambda).
    $$
    Here $\delta_{\lambda\mu}$ is the Kronecker delta. The hypotheses include the Kirkwood–Dirac representations from mutually unbiased bases and the Gross–Wigner representations for systems of odd-dimensional qudits considered in the paper.
    
    A density matrix is Hermitian positive semidefinite with trace one. Its coordinates are $Q_\lambda(\rho)=\operatorname{Tr}(\rho S_\lambda^\dagger)$, where the dagger denotes conjugate transpose. A state is $Q$-positive when all these coordinates are real and nonnegative. For such a state set
    $$
    H_1^Q(\rho)=-\sum_{\lambda\in\Lambda}Q_\lambda(\rho)\ln Q_\lambda(\rho),
    $$
    using the natural logarithm and setting the contribution at zero to zero.
