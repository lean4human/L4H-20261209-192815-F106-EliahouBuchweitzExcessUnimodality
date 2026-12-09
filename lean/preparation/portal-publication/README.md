# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Eliahou et al.’s Question 4.2 on unimodality of the Buchweitz excess

## Original statement

    For $n\ge 1$, define the Buchweitz excess
    $$
    \beta_A(n)=|nA|-(2n-1)(|A|-1)
    $$
    using integer arithmetic. Is $\beta_A$ weakly unimodal for every finite $A\subseteq\mathbb{Z}$? In particular, does weak unimodality always hold when $A$ is the gapset of a numerical semigroup?
    
    Weak unimodality means that there is a positive integer $p$ such that $\beta_A(i)\le\beta_A(j)$ whenever $1\le i\le j\le p$, and $\beta_A(i)\ge\beta_A(j)$ whenever $p\le i\le j$.

## Source or original work

    Shalom Eliahou, Juan Ignacio García-García, Daniel Marín-Aragón and Alberto Vigneron-Tenorio, The Buchweitz set of a numerical semigroup, arXiv:2011.09187v2 (24 November 2020). Journal DOI 10.1007/s00574-022-00322-8. §4, Question 4.2, p. 12. Definition 1.1, p. 2, defines the function on all positive integers. Section 2, p. 3, defines the iterated sumset.

## Definitions and assumptions

    Let $A$ be a finite subset of $\mathbb{Z}$, with the empty set and singletons allowed. For every positive integer $n$, let $nA=\{a_1+\cdots+a_n : a_1,\ldots,a_n\in A\}$, with repetitions allowed. A numerical semigroup is an additive submonoid $S$ of $\mathbb{N}_0=\{0,1,2,\ldots\}$ with finite complement. Its gapset is $\mathbb{N}_0\setminus S$, viewed as a finite subset of $\mathbb{Z}$.
