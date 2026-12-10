# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lichtenfelz–Modin–Preston Conjecture 2 on averaged Zeitlin Ricci curvature

## Original statement

    Fix an integer $\ell\ge 2$. For integers $N>\ell$, let $\widetilde r_\ell(N)$ be the averaged Ricci curvature of the Zeitlin metric on $\mathrm{SU}(N)$ in the eigenspace $V_\ell$, as defined below. Prove that $\widetilde r_\ell(N)<0$ for all sufficiently large $N$ and that
    
    $$\lim_{N\to\infty}\widetilde r_\ell(N)=-\frac{H_\ell-1}{2},$$
    
    where $H_\ell$ is the $\ell$th harmonic number.

## Source or original work

    Leandro Lichtenfelz, Klas Modin, and Stephen C. Preston, Ricci curvature for hydrodynamics on the sphere, arXiv:2508.09833v1, 13 August 2025. Section 2.2, page 8, Conjecture 2, equation (2.16).

## Definitions and assumptions

    For $N>\ell\ge 2$, let $V_\ell$ be the eigenspace of the quantized Laplacian on $\mathfrak{su}(N)$ with eigenvalue $-\ell(\ell+1)$. On $V_\ell$, the Ricci tensor is $r_\ell(N)$ times the Zeitlin metric. As in equations (2.4) and (2.15), write $r_\ell(N)=r_\ell(N)^+-r_\ell(N)^-$ and divide by $\dim\mathrm{SU}(N)=N^2-1$ to obtain the averaged curvature.
    
    Set $s=(N-1)/2$, $\lambda_j=j(j+1)$, $\hbar_N=2/\sqrt{N^2-1}$, and $H_\ell=\sum_{j=1}^{\ell}1/j$. Use the Wigner six-j symbol
    
    $$
    W_N(\ell,k,k')=\left\{\begin{matrix}\ell&k&k'\\s&s&s\end{matrix}\right\}.
    $$
    
    Let $I_{\ell,N}$ consist of the integer pairs $(k,k')$ with $1\le k,k'<N$ and $k+k'+\ell$ odd. Write
    
    $$
    A_{\ell,k,k'}(N)=
      \frac{(2k+1)(2k'+1)}{\lambda_k\lambda_{k'}}W_N(\ell,k,k')^2.
    $$
    
    The curvature contributions and their normalization are
    
    $$
    \begin{aligned}
    r_\ell(N)^+ &= \frac{N}{\hbar_N^2}
      \sum_{(k,k')\in I_{\ell,N}}\lambda_\ell A_{\ell,k,k'}(N),\\
    r_\ell(N)^- &= \frac{N}{\hbar_N^2}
      \sum_{(k,k')\in I_{\ell,N}}
        \frac{(\lambda_k-\lambda_{k'})^2}{\lambda_\ell}A_{\ell,k,k'}(N),\\
    \widetilde r_\ell(N) &= \frac{r_\ell(N)^+-r_\ell(N)^-}{N^2-1}.
    \end{aligned}
    $$
