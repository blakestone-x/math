# CCT even-dimensional MUB: independent cold mathematical audit PASS
Exact frozen input 8102 UTF-8 bytes, SHA256 82914e6b6a08c821ebf0c0f351ddea23f1373cd4095ce8280725e0c44e925b89. This audit is not a priority claim.

Direct primary arXiv:1904.09451 Theorem 1 and Eq. (13), printed p. 6, give absence of eigenvalue -1 together with both noise parameters nonzero on Gamma_d. Section 5.2 printed p. 10 explicitly asks existence for even dimension. The final Discussion contains apparent reversed wording, but the theorem and open problem themselves unambiguously require absence. The original L14A^(0) appears in Lampio–Szollosi–Ostergard arXiv:1204.5164 §7 printed p. 12; its prior classification and isolation are credited. The displayed exponents agree with source entries. No minimality or new Hadamard classification asserted.

Independent exact computation built K with exponent E_xy+E_zt−E_xt−E_zy from the primary formula, opposite orientation to author's code, then column-eliminated over GF(107) rather than row-eliminating modulo author's primes. All 91 complex row inner products vanished using integer real/imaginary sums; determinant residue 41, hence nonsingular. Distinct algorithm:
```js
// E is 14x14 displayed exponent matrix, d=14, n=d*d.
let p=107;
let A=Array.from({length:d*d},(_,i)=>Array.from({length:d*d},(_,j)=>{
  let x=Math.floor(i/d),y=i%d,z=Math.floor(j/d),t=j%d;
  let a=(E[x][y]+E[z][t]-E[x][t]-E[z][y]+16)%4;
  return ((i===j?d:0)+[1,0,-1,0][a]+p)%p;
}));
let inv=Array.from({length:p},(_,x)=>Array.from({length:p},(_,y)=>y).find(y=>x*y%p===1));
let det=1;
for(let r=0;r<A.length;r++){
  let c=r;while(c<A.length&&!A[r][c])c++;
  if(c===A.length){det=0;break;}
  if(c!==r){for(let j=0;j<A.length;j++)[A[j][r],A[j][c]]=[A[j][c],A[j][r]];det=(p-det)%p;}
  let pivot=A[r][r];det=det*pivot%p;
  for(let j=r+1;j<A.length;j++){let q=A[r][j]*inv[pivot]%p;
    for(let i=r+1;i<A.length;i++)A[i][j]=(A[i][j]-q*A[i][r]+p*p)%p;
    A[r][j]=0;
  }
}
if(det!==41)throw Error('det');
```
Tensor argument independently checked: normalized complex cross-ratio U has orthonormal rows because row inner products factor into H column and row orthogonality; symmetric by interchange of x,y with z,t. Hence real part equals (U+U*)/2, and normal/unitary spectral theorem gives -1 in real part exactly -1 in U. Tensor entries factor under index regrouping. Fourier factor kernel exp(−2pi i ab/m)/m (with sign convention) gives every character eigenvalue an mth root of unity by one finite geometric sum. U_H entries Q(i), 196-dimensional characteristic polynomial, degree over Q at most 392. A nontrivial root order dividing m with prime factor >393 has phi(order)>392. Therefore no product uv=-1 for admissible m. All even d=14m claimed are valid, no need d=14 minimal. The positive noise example follows Eq. (12b). Mathematical PASS, no flaw found. Specialist prior not settled.