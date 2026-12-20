PASS WITH CORRECTIONS

I compared all five Paper B v6.7 TeX files with the v6.6 freeze. The abstract and Theorem A correctly use geometric genus over $\Qbar$ on the minimal resolution. In the midpoint chart, $t=(x_+-x_-)/2=v/u$. Coordinatewise doubling on $E_1^3$ has degree $64$, with degree $4$ on each of the $16$ components above a coset. The branch characters over $3x_0+t=1$ give geometric genera $5$ on the cover and $1$ on the quotient. The strict-centre pullback in S121 and the coefficient in its height formula agree with the D12 audit.

- **`paper-v6.7.tex`, lines 197–198, Theorem A domain in the introduction.** Replace with:

  ```tex
  with no common square factor greater than one. Theorem~A (\ref{thm:lowgenus})
  classifies the irreducible curves of geometric genus at most one over
  $\Qbar$ on the minimal resolution $Y$ of the signed surface $V$.
  ```

- **`paper-v6.7.tex`, lines 367–369, field in the Faltings conclusion.** Replace with:

  ```tex
  Every irreducible curve meeting the nondegenerate locus has geometric genus
  at least two and has finitely many points over any fixed number field of
  definition by Faltings. There are infinitely many such curves, so
  Theorem~A gives no bound for $Y(\Q)$.
  ```

- **`audited-limits.tex`, lines 41–48, common model for the intersection.** Replace with:

  ```tex
  Let $X$ be a fixed smooth projective model of a generically finite cover of
  the signed axial surface, of degree $N$ over the parameter plane, and let
  $A$ be a fixed divisor on $X$ defined over a number field. On a common
  smooth resolution where the parameter map and the six axial maps $f_\ell$
  are morphisms, use the pullback of $A$ in the intersection below. For
  integral rows $b$ set $f_b=\sum_\ell[b_\ell]f_\ell$ and let $D_w$ be the
  quadratic numerical extension of $f_b^*[O]$ to the unit row $w$.
  Along lifts $P$ of distinct primitive proper mixed grids, S121 gives
  \[
   \frac{h_A(P)}{H}=\frac{A\cdot D_w}{N/2}+o(1).
  \]
  ```

- **`midpoint.tex`, lines 111–117, direction of the degree-two map.** Replace with:

  ```tex
  Above $3x_0\pm t=\pm1$ the rank-one quotients of model $960\mathrm{l}4$
  lift to curves of geometric genus five on $W$. On $3x_0+t=1$, a rational
  multiple on the quotient has parameter $a=p/q$ in lowest terms, with
  $x_0=(1-a^2)/(a^2+2)$ and $t=1-3x_0$. The quadratic lift $P$ has field
  squareclass represented by $3\eta(p^2-q^2)(p^2+2q^2)$, $\eta\in\{1,6\}$,
  so $d(P)\le2h(a)+O(1)$. The map $a\mapsto(x_0,t)$ has degree two onto
  the plane line, which misses all three blowup centres at infinity.
  Thus $h_{K_W}(P)=4h(a)+O(1)\ge2d(P)-O(1)$.
  ```

- **`rank-and-corner.tex`, lines 347–351, rank of the quotient in S90–S92.** Replace with:

  ```tex
  For some absolute $\delta>0$, outside a finite set of primitive proper
  grids, $h(\lambda)\le\delta\log e$ forces the common elliptic quotient
  in each of eight symmetry orbits to have rational rank at least four.
  In that range the Legendre curve has rational rank at least five and its $-1$ twist
  at least two (S90--92). These conditions apply to the $(3,3)$
  small-remainder case. Writing $\lambda=(a/b)^2$ in lowest terms
  ```

- **`rank-and-corner.tex`, lines 417–420, degree measured by the D1 caps.** Replace with:

  ```tex
  studied $237$ progression pencil on $012357$. For the seventh-root
  pullbacks adding cells $e,g,i$, the caps on canonical degree on $X_7$
  for a $\Q$-defined component over a section are $(36,42)$, $(56,62)$
  and $(60,66)$, respectively, with each pair ordered by geometric
  genus $0,1$. The earlier search boxes leave exhaustion below these caps open.
  ```
