# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    DeBrota–Fuchs conjecture on Hoggar SIC sum negativity

## Original statement

    Use the Hoggar symmetric informationally complete (SIC) set in $\mathbb{C}^8$. Index the coordinates of its fiducial $v=(-1+2i,1,1,1,1,1,1,1)^{\mathsf{T}}$ by three-bit strings in binary order. Its three-qubit Pauli orbit consists of the vectors
    
    $$
    u_{a,z}(b)=(-1)^{z\cdot(b\oplus a)}v(b\oplus a),
    \qquad a,z,b\in\mathbb{F}_2^3.
    $$
    
    Here $\oplus$ is bitwise addition modulo two and $\cdot$ is the dot product modulo two. For a density matrix $\rho$, form the Hoggar SIC projectors, the $Q^-$ operators and the quasiprobability coordinates as follows.
    
    $$
    \Pi_{a,z}=\frac{u_{a,z}u_{a,z}^{*}}{12},\qquad
    Q^-_{a,z}=3\Pi_{a,z}-\frac{I_8}{4},\qquad
    q_\rho(a,z)=\frac{\operatorname{Re}\operatorname{Tr}(\rho Q^-_{a,z})}{8}.
    $$
    
    The sum negativity of the state in this representation is
    
    $$
    N^1(\rho)=\sum_{a,z\in\mathbb{F}_2^3}
    \frac{\lvert q_\rho(a,z)\rvert-q_\rho(a,z)}{2}.
    $$
    
    Is $7/8$ the maximum of $N^1(\rho)$ over all positive semidefinite complex $8\times 8$ matrices $\rho$ of trace one, with equality for at least one such matrix?

## Source or original work

    John B. DeBrota and Christopher A. Fuchs, Negativity Bounds for Weyl–Heisenberg Quasiprobability Representations, arXiv:1703.08272v2 (5 May 2017), DOI 10.1007/s10701-017-0098-z. Section 6, “Further Observations about SIC Q-reps”, p. 17 (PDF p. 17), paragraph beginning “Although dimension 5 was the last”.

## Definitions and assumptions

    The state $\rho$ ranges over all density matrices, including mixed states. The symbol $u^*$ denotes conjugate transpose, $I_8$ is the identity, and $\operatorname{Tr}$ is the ordinary matrix trace.
