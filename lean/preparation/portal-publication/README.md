# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Karttunen’s conjecture on the differing positions of OEIS A129598 and A050399

## Original statement

    For every integer $n>1$, do OEIS A129598 and A050399 differ at index $n$ if and only if $n$ belongs to A089966? In the notation below, the conjecture is
    $$
    a(n)\ne b(n) \quad\Longleftrightarrow\quad \omega(n)=P^+(n)\bmod P^-(n)
    \qquad (n>1).
    $$

## Source or original work

    Antti Karttunen, OEIS A129598, entry dated 1 May 2007. The first conjecture appears at the start of COMMENTS (%C).

## Definitions and assumptions

    Let $\varphi$ be Euler’s totient function. For $n>1$, let $P^+(n)$ and $P^-(n)$ be the largest and smallest prime factors of $n$, and let $\omega(n)$ count its distinct prime factors. Define $g(m)=\gcd(m,\varphi(m))$ and $a(n)=nP^+(n)$, the A129598 term for $n>1$. The A050399 term $b(n)$ is the least positive integer $m$ such that $g(m)=n$. The Lean definition assigns $0$ if the set of positive preimages is empty. A089966 contains $1$ and precisely the integers $n>1$ satisfying the displayed prime-factor condition. At $n=1$, $a(1)=2$ and $b(1)=1$, so the biconditional already holds there.
