# Coverage vs the reference symbolic math toolbox

Status of `nelson-symbolic` against the categories of the de-facto symbolic
math toolbox. "Covered" lists what is implemented; "Missing (easy)" are direct
SymPy delegations that could be added quickly; "Missing (hard / out of scope)"
need work that SymPy does not provide directly or that is a separate product.

## Creation and utilities
- Covered: `sym`, `syms`, `syms f(x)`, `symvar`, `children`, `has`, `subs`,
  `double`, `vpa`, `digits`, `char`, `pretty`, `sympref`, constants
  (`sym('pi'|'i'|'Inf'|'NaN'|'eulergamma'|'catalan'|'goldenratio')`).
- Missing (easy): findSymType, mapSymType (str2sym, string, formula, argnames, symType, hasSymType implemented).
- Missing (hard / out of scope): `symmatrix` / `symmatrix2sym` (abstract
  matrix variables), `texlabel`, `mathml`.

## Assumptions
- Covered: `assume`, `assumeAlso`, `assumptions`, `isAlways`, `logical`.
- Missing (easy): clearing assumptions (assume(x,'clear')). in() implemented.

## Simplification and rewriting
- Covered: `simplify`, `simplifyFraction`, `expand`, `factor`, `collect`,
  `combine`, `rewrite`, `horner`, `numden`, `partfrac`, `subexpr`, `coeffs`,
  `sym2poly`, `poly2sym`.
- Missing: none (resultant, gbasis, polynomialReduce implemented).

## Equation solving
- Covered: `solve`, `vpasolve`, `dsolve` (incl. systems), `equationsToMatrix`,
  `finverse`, `isolate`, `odeToVectorField`, `poles`.
- Missing: none (linsolve, eliminate implemented).

## Calculus
- Covered: `diff`, `int`, `limit`, `taylor`, `symsum`, `symprod`, `gradient`,
  `curl`, `divergence`, `laplacian`, `jacobian`, `hessian`,
  `functionalDerivative`, `vpaintegral`, `pade`, `compose`.
- Missing (hard / out of scope): `taylortool`, `rsums` (interactive tools).

## Integral transforms
- Covered: `laplace`, `ilaplace`, `fourier`, `ifourier`, `ztrans`, `iztrans`.

## Linear algebra
- Covered: `det`, `inv`, `trace`, `rank`, `rref`, `diag`, `eig`, `charpoly`,
  `adjoint`, `expm`, `funm`, `kron`, `null`, `norm`, `dot`, `cross`,
  `transpose`, `ctranspose`, `tril`, `triu`, `horzcat`, `vertcat`, `reshape`,
  `repmat`, `flip`/`fliplr`/`flipud`, `rot90`, `circshift`.
- Missing: none (jordan, pinv, cond, svd, orth, colspace implemented).

## Special functions
- Covered: `gamma`, `factorial`, `beta`, `psi`, `zeta`, `harmonic`, `erf`,
  `erfc`, `airy`, `besselj`/`bessely`/`besseli`/`besselk`, `dirac`,
  `heaviside`, `ei`, `sinint`, `cosint`, `polylog`, `dilog`, `hypergeom`,
  `meijerG`, `kummerM`, `kummerU`, `whittakerM`, `whittakerW`,
  `ellipticK`, `ellipticE`.
- Missing: none (all implemented).

## Number theory
- Covered: `factor` (integer), `isprime`, `nchoosek`, `gcd`, `lcm`, `mod`.
- Missing: none (nextprime, prevprime, fibonacci implemented).

## Conversion and code generation
- Covered: `double`, `vpa`, `char`, `matlabFunction`, `ccode`, `fortran`,
  `latex`, `pretty`, `sym2poly`, `poly2sym`.
- Missing (hard / out of scope): `matlabFunctionBlock` (Simulink), `mathml`,
  `texlabel`.

## Plotting
- Covered: `fplot`, `fplot3`, `fsurf`, `fmesh`, `fcontour`, `fimplicit`,
  `fimplicit3`, and the deprecated `ezplot`, `ezplot3`, `ezsurf`, `ezmesh`,
  `ezcontour`.

## Not planned (separate products / interactive)
- Symbolic Units, the MuPAD notebook/interface, `taylortool` / `rsums` GUIs,
  Simulink code blocks, abstract matrix variables (`symmatrix`).

## Summary
Coverage of the reference toolbox is now essentially complete: calculus,
equation and ODE solving (incl. systems), transforms, linear algebra, the
full breadth of named special functions, code generation and 2-D/3-D/implicit
plotting are all implemented. What remains is out of scope for this module:
separate products (Symbolic Units, MuPAD), interactive tools
(`taylortool`, `rsums`), Simulink code blocks (`matlabFunctionBlock`),
abstract matrix variables (`symmatrix`), a couple of markup exporters
(`mathml`, `texlabel`) and a few minor helpers (`findSymType`, `mapSymType`,
`assume(x,'clear')`).
