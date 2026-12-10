# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kimberling’s least-two-element subset count conjecture for OEIS A077866

## Original statement

    Let $a(n)$ denote OEIS A077866, indexed by $n\ge 0$. For each nonnegative integer $N$, let $b(N)$ count the subsets $S\subseteq\{1,2,\ldots,N\}$ having more than one element for which the sum of the two least elements equals $\max S$.
    
    Prove Kimberling's conjecture
    $$
    b(0)=b(1)=b(2)=0,\qquad b(n+3)=a(n)\quad\text{for every }n\ge 0.
    $$

## Source or original work

    Clark Kimberling, conjecture in The On-Line Encyclopedia of Integer Sequences, A077866 (bibkey kimberling2022a077866), 27 September 2022. OEIS A077866, COMMENTS, Clark Kimberling’s conjecture dated 27 September 2022, beginning “Conjecture: let b(n) be the number of subsets S of {1,2,...,n}”. The sequence has offset 0 and its recurrence and initial terms appear in FORMULA.

## Definitions and assumptions

    For $N=0$ the underlying set is empty. Subsets have no repetitions, and the two least elements are distinct. The OEIS entry defines the ordinary generating function by
    $$
    \sum_{n\ge 0} a(n)x^n=\frac{1}{(1-x)(1-x-2x^2+2x^3)}.
    $$
    Equivalently, the initial terms are $a(0)=1$, $a(1)=2$, $a(2)=5$, $a(3)=8$, and for every $n\ge0$,
    $$
    a(n+4)=2a(n+3)+a(n+2)+2a(n)-4a(n+1).
    $$
    The Lean target uses this recurrence on natural numbers, subtracting from the sum of the three nonnegative terms, and counts the subsets by the finite powerset of $\{1,\ldots,N\}$.
