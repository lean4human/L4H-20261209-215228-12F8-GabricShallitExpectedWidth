# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gabric–Shallit Conjecture 5 on the expected width of the largest block palindrome factorization

## Original statement

    Let $k\ge 2$ be an integer, and choose a word $w$ of length $n$ uniformly from the words over $\Sigma_k=\{0,\ldots,k-1\}$. A block palindrome factorization is a decomposition
    $$w=w_m\cdots w_1w_0w_1\cdots w_m$$
    in which $w_1,\ldots,w_m$ are nonempty and the centre block $w_0$ may be empty. The width is the number of nonempty blocks. Let $W(w)$ be the maximum width over these factorizations, and let $E_{n,k}$ be the mean of $W(w)$.
    
    To specify the coefficients, let $T(N,j)$ be the entry of the OEIS A274190 triangle at row $N$ and column $j$, with both indices starting at zero. Set $T(N,0)=1$, set $T(N,j)=0$ for $j>N$, and use
    $$T(N,j)=T(N-1,j-1)+T(N-1,2j)\qquad(1\le j\le N).$$
    The reverse-row limits $b_d=\lim_{N\to\infty}T(N,N-d)$, for $d\ge 0$, give OEIS A274199, starting with $b_0=1$.
    
    Show that these coefficient limits exist and that, for every integer $k\ge 2$, the series below converges and gives the limiting expected width
    $$\lim_{n\to\infty} E_{n,k}=1+\sum_{d=1}^{\infty}\frac{2b_d}{k^d}.$$

## Source or original work

    Daniel Gabric and Jeffrey Shallit. Smallest and Largest Block Palindrome Factorizations. arXiv:2302.13147v2 (13 April 2023), WORDS 2023, DOI 10.1007/978-3-031-33180-0_14. arXiv:2302.13147v2, §3, Conjecture 5, p. 5. Section 1, pp. 1–2, defines the alphabet, the factorization and its width. Section 3, p. 5, defines the expected width and displays the first coefficients.

## Definitions and assumptions

    The alphabet size $k$ stays fixed as $n\to\infty$. The word has the uniform distribution on $\Sigma_k^n$. The empty word is assigned width zero. For a fixed offset $d$, the coefficient limit uses rows $N\ge d$. The series starts with $d=1$, so its first terms are $2/k$, $4/k^2$, and $6/k^3$.
