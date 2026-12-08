# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Permutative lifts of minimal and strictly ergodic subshifts (Kang–Jäger, Question 1.10)

## Original statement

    Does every minimal two-sided subshift $Y$ over a finite alphabet admit a same-alphabet bipermutative sliding block code of length $\ell\ge 2$ whose full inverse image is minimal? Does every strictly ergodic $Y$ admit such a code whose full inverse image is strictly ergodic?
    
    The parenthetical Toeplitz variant of Question 1.10 asks each of these two questions with $Y$ additionally assumed to be a Toeplitz subshift. The code and length may depend on the base and on the branch.

## Source or original work

    Zeyu Kang and Tobias Jäger, On lifts of strictly ergodic subshifts by permutative sliding block codes, arXiv:2609.01140v1, 1 September 2026. DOI 10.48550/arXiv.2609.01140. §1.2, Question 1.10. Sections 1.2 and 2.2 define the local rule and its two-sided sliding block code. Section 3, equations (3.1)–(3.2), defines the endpoint permutations. Sections 2.3 and 6.1 define strict ergodicity and Toeplitz subshifts.

## Definitions and assumptions

    Let $A=\{0,\ldots,\kappa-1\}$ be a finite discrete alphabet. Equip $A^{\mathbb Z}$ with the product topology and use the left shift $\sigma(x)_i=x_{i+1}$. A subshift $Y$ is a closed, shift-invariant subset. A minimal system is nonempty and every integer orbit is dense. Strict ergodicity means minimality together with uniqueness of the shift-invariant Borel probability measure. A Toeplitz subshift is the orbit closure of an aperiodic sequence $y$ such that for each $i\in\mathbb Z$ some $p>0$ satisfies $y_{i+mp}=y_i$ for all $m\in\mathbb Z$.
    
    For $\ell\ge 2$, the paper's $\mathcal F(\kappa,\ell)$ is the set of all local rules $h:A^\ell\to A$. Bipermutativity means that $a\mapsto h(ua)$ and $a\mapsto h(au)$ are both permutations of $A$ for every $u\in A^{\ell-1}$. The induced code is $(\eta_h(x))_i=h(x_i,\ldots,x_{i+\ell-1})$ for all signed indices. The lift is the entire set $\{x\in A^{\mathbb Z}:\eta_h(x)\in Y\}$, with the restricted shift.
