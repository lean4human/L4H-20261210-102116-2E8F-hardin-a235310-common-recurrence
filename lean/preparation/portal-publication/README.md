# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s conjecture on the common order-14 recurrence for OEIS A235310

## Original statement

    For positive integers $n,k$, let $T(n,k)$ count the indexed $(n+1)\times(k+1)$ arrays with entries in $\{0,1,2,3,4,5\}$ such that every contiguous $2\times2$ block with entries $\begin{smallmatrix}a&b\\c&d\end{smallmatrix}$ satisfies $|(a+d)-(b+c)|=6$.
    
    Write the lag coefficients as
    
    $$
    \begin{aligned}
    (c_1,\ldots,c_{14})={}&(4,25,-112,-231,1260,875,-7280,-224,\\
     &22736,-7980,-36288,21456,23040,-17280).
    \end{aligned}
    $$
    
    Prove that both identities hold for every pair of positive integers $n,k$.
    
    $$
    \begin{aligned}
    T(n+14,k)&=\sum_{j=1}^{14}c_j T(n+14-j,k),\\
    T(n,k+14)&=\sum_{j=1}^{14}c_j T(n,k+14-j).
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, OEIS A235310, Constant-stress rectangular arrays, entry dated January 5, 2014. The FORMULA proposes the same order-14 recurrence for all rows and columns. The FORMULA of OEIS A235304, column 2 of A235310, records its signed coefficients.

## Definitions and assumptions

    Both indices start at $1$, so the first left-hand index is $15$ in each direction. The fixed index may be $1$. Arrays are counted by their entries in their indexed positions, and the signed recurrence is evaluated over the integers.
