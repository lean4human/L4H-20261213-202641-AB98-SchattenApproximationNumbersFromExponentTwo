# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Prochno–Strzelecki conjecture on approximation numbers of Schatten embeddings with exponents at least two

## Original statement

    Does there exist an absolute constant $c\in(0,1)$ such that for every $2\le p\le q\le\infty$ there is a constant $C_{p,q}>0$ with the following property? For all positive integers $N$ and $n$ with $1\le n\le N^2$ and
    $$
    (1-c)N^2\le n\le N^2-cN^{1+2/q}+1,
    $$
    the identity embedding $I^N_{p,q}\colon S_p^N\hookrightarrow S_q^N$ satisfies
    $$
    c_n(I^N_{p,q}) \le a_n(I^N_{p,q}) \le C_{p,q}\,\Phi_{p,q}(N,n),
    $$
    where
    $$
    \Phi_{p,q}(N,n)=
    \begin{cases}
    \left(\sqrt{\dfrac{N^2-n+1}{N^2}}\right)^{\frac{1/p-1/q}{1/2-1/q}}, & 2<q\le \infty,\\[6pt]
    1, & p=q=2.
    \end{cases}
    $$

## Source or original work

    Joscha Prochno and Michał Strzelecki, Approximation, Gelfand, and Kolmogorov numbers of Schatten class embeddings, March 2021 preprint, arXiv:2103.13050v1. Page ten, Section one point three, Missing cases and conjectures, Conjecture one point three.

## Definitions and assumptions

    Let $S_r^N$ be the space of real $N\times N$ matrices with the unnormalized Schatten norm. For finite $r\ge 2$ this is $\|A\|_{S_r}=(\sum_{j=1}^N\sigma_j(A)^r)^{1/r}$, where the $\sigma_j(A)$ are the singular values of $A$. For $r=\infty$ use the Euclidean operator norm and put $1/\infty=0$.
    
    The approximation and Gelfand numbers of the identity embedding are
    $$
    \begin{aligned}
    a_n(I^N_{p,q}) &=
    \inf_{\operatorname{rank}R<n}\ \sup_{\|A\|_{S_p}\le 1}\|A-R(A)\|_{S_q},\\
    c_n(I^N_{p,q}) &=
    \inf_{\operatorname{codim}F<n}\ \sup_{\substack{A\in F\\\|A\|_{S_p}\le 1}}\|A\|_{S_q}.
    \end{aligned}
    $$
    Here $R$ ranges over real linear maps on the matrix space and $F$ over its real linear subspaces.
    
    The paper uses the absolute cutoff from Lemma 2.5 of its reference 24. The statement uses the equivalent formulation with a single absolute cutoff, common to both ends of the interval and to all exponents. At $p=q=2$ the displayed quotient of exponents in the paper is $0/0$. Lemma 2.1 gives $c_n(I^N_{2,2})=a_n(I^N_{2,2})=1$ for $1\le n\le N^2$, so the scale is set to $1$ on the stated interval.
