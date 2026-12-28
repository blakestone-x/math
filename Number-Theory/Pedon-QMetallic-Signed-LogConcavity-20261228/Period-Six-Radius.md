# Exact eventual period-six nonmonotonicity of q-metallic convergence radii, with two smaller tie transitions

Corrected same-program companion, 28 December 2026. This editorial supersedes the earlier period-three manuscript (phase table error); main Pedon dominant-root/log-concavity theorem unaffected. Dependency: [dominant-root theorem](README.md), independently audited together with this corrected companion. An independent mathematical reviewer detected the actual phase squares have period six, which is corrected below; no order/priority over that correction claimed.

Source Xin Ren, *On radiuses of convergence of q-metallic numbers and related q-rational numbers*, arXiv:2110.14342, https://arxiv.org/pdf/2110.14342, published DOI10.1007/s40993-022-00336-7. Remark3.6 p.9 rendered PDF lines716–718 explicitly reports numerical nonmonotonicity of radius R(n), examples n=20,32,33,45, with Table1 for n≤48. Source radius lower bound in that paper underwent 2023 corrigendum DOI10.1007/s40993-023-00448-8; Etingof–Ovsienko arXiv:2608.06761v1 has since proved the general q-Hurwitz lower bound. Neither issue is claimed here. Pedon arXiv:2604.19898v2 §5 p.24 cites Ren's numeric radii, and our main companion proves root dominance. Exact indexed prior searches for q-metallic radius convergence n-asymptotic, Lambert W and nonmonotonicity located Ren's numeric observations and radius lower bounds, not this exact asymptotic phase. Priority provisional. Same program, not separate named solve.

**Theorem.** Let ρ_n be the convergence radius of the q-deformation of the nth metallic ratio. Then
```
 lim_{n→∞, n≡r mod6} n(log n)^2 (ρ_{n+1}−ρ_n) =
   {  2π²/9,   r=0;
      0,       r=1;
     −2π²/9,   r=2;
     −π²/9,    r=3;
      0,       r=4;
      π²/9,    r=5. }
```
At the two zero-leading transitions r=1,4, the sharp smaller asymptotic is
```
  ρ_{n+1}−ρ_n ∼ (log n)/n².
```
Thus beyond some finite n_0, the radius decreases precisely on transitions n→n+1 with n≡2 or 3 mod6 and strictly increases on the other four classes. There are infinitely many decreases, with exact first-order sizes. No claim about the smallest n_0 (finite exceptions in Ren's data are consistent).

## Proof: leading six phases

For n≥100 the analytic root theorem gives radius ρ_n=exp(−x_n/n), with z_n=x_n+i v_n solving
```
z_n + Log(z_n) + H(z_n/(2n)) = L_n+iφ_n,
L_n=log(4n/√3),
φ_n ≡ −π/2−πn/3 mod2π in (−π,π).
```
H analytic near 0, H(0)=0, |H'|≤1.5 in the relevant small disk, Re z_n>0 and |z_n|≤L_n. Uniformly over the six phases, |v_n|≤2.68 and x_n=L_n−log L_n+o(1). Imaginary parts give v_n=φ_n+O(1/L_n) since x_n∼L_n, arg z_n=O(1/L_n), and H=O(L_n/n). Let u_n>0 solve u_n+log u_n=L_n, so u_n∼L_n∼log n. Real parts yield
```
x_n+log x_n = L_n −(1/2)log(1+v_n²/x_n²) −Re H(z_n/(2n)).
```
RHS differs from L_n by O(L_n^-2) (H=O(L_n/n)), so derivative 1+1/x≥1 implies x_n−u_n=O(L_n^-2). Refining,
```
(1/2)log(1+v_n²/x_n²)=φ_n²/(2u_n²)+O(u_n^-3),
Re H(z_n/(2n))=O(L_n/n)=o(u_n^-3),
x_n=u_n−φ_n²/(2u_n²)+O(u_n^-3).
```
Last line follows by expanding x+log x about u_n with derivative 1+1/u_n. Thus
```
ρ_n = exp(−u_n/n) + φ_n²/(2n u_n²) + O(1/(n u_n³)).
```
Factor exp(−u_n/n) in correction differs from one by O(u_n/n), negligible at displayed error. Continuous u(t) solving u+log u=log(4t/√3) obeys u'(t)=1/[t(1+1/u(t))]. Therefore derivative of exp(−u(t)/t) is O(log t/t²), negligible at 1/[n(log n)²]. Since u_{n+1}/u_n→1 and both ∼log n, subtraction yields
```
n(log n)^2 (ρ_{n+1}−ρ_n)=(φ_{n+1}²−φ_n²)/2+o(1).
```
**Correct phase table** for r=0,1,2,3,4,5: φ_r=−π/2,−5π/6,+5π/6,+π/2,+π/6,−π/6; squares = (9,25,25,9,1,1)π²/36. Their adjacent differences divided by two give the stated limits, not period three.

## Resolving the two zero transitions

For real L sufficiently large and any of the six fixed phases φ, let w(L,φ) be the unique solution in the disk centered L−log L+iφ of radius 1.5 to
```
w+Log w = L+iφ.
```
The same contraction used in the main manuscript works here (delete H), and the implicit derivative exists with dw/dL=1/(1+1/w). Its real part a(L,φ) is identical for ±φ by conjugation and has derivative in modulus ≤1 since Re w>0. Also w has Re w∼L, bounded Im w, by its exact equation (same estimates as main). Write w_n=w(L_n,φ_n), a_n=Re w_n. For n increasing with φ_{n+1}=−φ_n, we have |a_{n+1}−a_n|=O(1/n) by this derivative bound and L_{n+1}−L_n=O(1/n).

We compare the actual root z_n from the main theorem with this reference w_n. Both lie in the same contraction disk and satisfy
```
(z_n−w_n)+(Log z_n−Log w_n)=−H(z_n/(2n)).
```
Since the segment joining them has Re z∼L_n and the derivative of Log there is O(1/L_n), integration gives |z_n−w_n|=O(L_n/n). More precisely H'(0)=2i/√3 by the explicit derivative
```
H'(s)=1/sinh(s)−1/s−1/sinh(2iπ/3−s),
```
so H(s)=2i s/√3+O(s²). As v_n bounded, |z_n|=O(L_n), this gives Re H(z_n/(2n))=O(1/n)+O(L_n²/n²)=O(1/n). Let δx=x_n−a_n and δv=v_n−Im w_n. Along their segment real coordinates are ∼L_n and imaginary coordinates bounded. Thus derivative of log|z| with respect to its real coordinate is O(1/L_n), and that with respect to imaginary coordinate O(1/L_n²). Taking real parts of the difference equation gives
```
|δx| ≤ O(1/n) + O(1/L_n)|δx| + O(1/L_n²)|δv|
      = O(1/n) + O(1/L_n)|δx|,
```
since |δv|=O(L_n/n). Absorb the last term, proving δx=O(1/n). Consequently
```
ρ_n = exp(−a_n/n)+O(n^-2).
```
Both tied leading-square transitions, r=1→2 and r=4→5, have φ_{n+1}=−φ_n. There |a_{n+1}−a_n|=O(1/n) as above and a_n∼log n, so
```
a_n/n − a_{n+1}/(n+1)
 = a_n/[n(n+1)] − (a_{n+1}−a_n)/(n+1)
 ∼ (log n)/n².
```
The mean value theorem for exp, with a_n/n→0, proves the same equivalent for exp(−a_{n+1}/(n+1))−exp(−a_n/n). Replacing these by ρ_{n+1},ρ_n costs O(n^-2)=o(log n/n²), giving the two exact positive tie constants. This completes all eventual transition signs and scales. QED.

No further numerical assumption, uniform coefficient-index claim, branch ambiguity, or exact finite cutoff. The conclusion depends only on main analytic dominance proof for n≥100; finite Rouché certificate not needed. All prior and scope caveats above remain. Do not release the superseded period-three note.
