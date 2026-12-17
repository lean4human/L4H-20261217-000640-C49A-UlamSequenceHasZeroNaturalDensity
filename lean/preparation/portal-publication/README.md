# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zero natural density of the Ulam sequence

## Original statement

    Let $U=\{a_n:n\ge 1\}$ be the set of values of the Ulam sequence. Does it have natural density zero, that is, does $\displaystyle\lim_{N\to\infty}\frac{\#\{m\in U:m<N\}}{N}=0$ as $N$ runs through the positive integers?

## Source or original work

    Ulam’s question as recorded by Paul Erdős and Ronald L. Graham in Old and New Problems and Results in Combinatorial Number Theory (1980), printed page 53. Erdős Problems index no. 342.

## Definitions and assumptions

    Let $(a_n)_{n\ge 1}$ be the Ulam sequence with $a_1=1$ and $a_2=2$. For each $n\ge 2$, let $a_{n+1}$ be the least integer greater than $a_n$ that has exactly one representation as $a_i+a_j$ with $1\le i<j\le n$. Each pair of distinct earlier terms is counted once.
