# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Godsil and McKay’s conjecture on one-row extensions of block-structured Latin rectangles with height at most one fifth of the width

## Original statement

    Let $n$ and $k$ be positive integers with $k\mid n$ and $5k\le n$. Let $R$ be a labelled $k\times n$ Latin rectangle on $n$ symbols. Each row is a permutation of the symbols, and each column has distinct entries. Its column–symbol graph joins column $c$ to symbol $s$ exactly when $s$ occurs in column $c$. Assume this graph is a disjoint union of $n/k$ copies of $K_{k,k}$, with the two sides given by columns and symbols.
    
    Let $E(R)$ be the number of permutations of the $n$ symbols that can be appended as one new row, with the symbol in each column avoiding all entries already present in that column. Define
    
    $$
    \begin{aligned}
    P(k,n)={}&\frac{k}{2n}+\frac{k(3k-1)}{6n^2}+\frac{k^2(3k-2)}{4n^3}\\
    &+\frac{k(75k^3-80k^2+15k+2)}{60n^4}\\
    &+\frac{k^2(26k^3-40k^2+11k+5)}{12n^5}\\
    &+\frac{k(161k^5-336k^4+105k^3+98k^2-21k-1)}{42n^6}.
    \end{aligned}
    $$
    
    Do there exist a real constant $C>0$ and a natural number $N$ such that for every $n\ge N$, every eligible $k$, and every such $R$, there is a real $e$ satisfying
    
    $$
    E(R)=n!\left(1-\frac{k}{n}\right)^n\exp\bigl(P(k,n)+e\bigr),
    \qquad |e|\le C\left(\frac{k}{n}\right)^7.
    $$

## Source or original work

    C. D. Godsil and B. D. McKay, Asymptotic Enumeration of Latin Rectangles, Journal of Combinatorial Theory, Series B 48 (1990), 19–44. DOI 10.1016/0095-8956(90)90128-M. Printed p. 42 (PDF p. 24), Conjecture A, the clause extending Theorem 7.1 to heights at most one fifth of the width. Printed pp. 41–42 (PDF pp. 23–24), Theorem 7.1. The block graph hypothesis and all six terms appear on printed p. 41.

## Definitions and assumptions

    Rows, columns, and symbols are labelled. The original rows retain their order, and the new row is appended last. The block condition means that the columns and the symbols each admit a bijection to the same set of $n/k$ block labels paired with $k$ positions per block. A column–symbol edge exists exactly when the two block labels agree. The constants $C$ and $N$ are independent of $n$, $k$, and $R$.
