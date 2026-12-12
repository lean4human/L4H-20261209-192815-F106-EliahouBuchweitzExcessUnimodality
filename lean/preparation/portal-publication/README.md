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

## Source attribution

Authors: Shalom Eliahou, Juan Ignacio García-García, Daniel Marín-Aragón, Alberto Vigneron-Tenorio

Location: §4, Question 4.2, p. 12. Definition 1.1, p. 2, defines the function on all positive integers. Section 2, p. 3, defines the iterated sumset.

Shalom Eliahou, Juan Ignacio García-García, Daniel Marín-Aragón and Alberto Vigneron-Tenorio posed Question 4.2. Setting the parameter to one in the same preprint's proof of Proposition Three point Seven gives a numerical semigroup gapset whose second, third and ninth excess values are minus two, minus four and two. A mode at or after the third index violates weak increase between the second and third indices. A mode at or before the third index violates weak decrease between the third and ninth indices. This gapset refutes both the gapset assertion and the assertion for all finite integer sets. The Trureturing theorem for Question 4.3 also supplies a counterexample by realizing a gapset with positive excess exactly at the second and fourth indices.

Previous manuscript commit: `541a89828d85b4ff8c2751bf2bb3c8b15abec706`

## 中文题面

对 $n\ge 1$，在整数中定义 Buchweitz 超额函数
$$
\beta_A(n)=|nA|-(2n-1)(|A|-1)
$$
对每个有限集 $A\subseteq\mathbb{Z}$，$\beta_A$ 都是弱单峰的吗？特别地，当 $A$ 是数值半群的缺集时，弱单峰性是否总成立？

弱单峰性指存在正整数 $p$，使得当 $1\le i\le j\le p$ 时，$\beta_A(i)\le\beta_A(j)$，且当 $p\le i\le j$ 时，$\beta_A(i)\ge\beta_A(j)$。
