# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Svinin’s forward gcd conjecture (§6)

## Original statement

    Consider pairs of positive rational sequences \(x,y\) indexed by \(n=0,1,2,\ldots\), with
    \[
    (x_0,x_1,x_2)=(1,1,2),\qquad
    (y_0,y_1,y_2)=(1,1,3).
    \]
    and satisfying the following coupled recurrences for every \(n\ge 0\).
    \[
    \begin{aligned}
    x_n y_{n+3} &= 4x_{n+1}y_{n+2}+2x_{n+2}y_{n+1},\\
    y_n x_{n+3} &= 4y_{n+1}x_{n+2}+y_{n+2}x_{n+1}.
    \end{aligned}
    \]
    
    Show that such a pair exists and that every such pair has integer terms. The conjecture is that for every such pair there is a function \(\varepsilon:\mathbb{N}\to\mathbb{N}\) such that for all \(n\ge 0\),
    \[
    \gcd(x_n,y_n)=2^{\varepsilon(n)},\qquad
    \varepsilon(n)\le \varepsilon(n+1).
    \]

## Source or original work

    Andrei K. Svinin, On a certain system of discrete equations with the Laurent property, arXiv:2611.02309v1 (2026). Equation (0.2) on p. 1. Section 6 gives the data and the gcd table on p. 9 and states the conjecture in the opening paragraph of p. 10.

## Definitions and assumptions

    The forward index set includes \(0\). The coefficients \((a,b,c,d)=(4,2,1,4)\) in (0.2) and the initial triples are fixed. Positivity makes the divisors \(x_n\) and \(y_n\) nonzero in the updates for \(y_{n+3}\) and \(x_{n+3}\), respectively. In Lean, integrality means that the reduced denominators equal \(1\). For such terms the gcd of the absolute reduced numerators is the ordinary integer gcd.
