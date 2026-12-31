// Exact integer Hilbert coefficients, no dependencies; run with Node.js.
function choose(n,k){if(k<0||k>n)return 0n;let z=1n;for(let i=1;i<=k;i++)z=z*BigInt(n-i+1)/BigInt(i);return z;}
function window(a,d){let b=[],z=0n;for(let i=0;i<a.length+d-1;i++){if(i<a.length)z+=a[i];if(i>=d&&i-d<a.length)z-=a[i-d];b.push(z);}return b;}
let families=0,central=0,sym=0;
for(const characteristic of [0,2,3,5,7,11])for(let s=8;s<=18;s++)for(let ell=3;ell<=11;ell++){
  let ds=[];for(let d=s+1;ds.length<ell;d++)if(!characteristic||d%characteristic)ds.push(d);
  let m=ds.reduce((a,d)=>a+d-1,0)-s,q=m+1,product=ds.reduce((a,d)=>a*BigInt(d),1n);
  let B=[1n];for(const d of ds)B=window(B,d);let C=window(window(B,q),q);
  let h=[];for(let i=0;i<=s;i++){let z=0n;for(let j=0;j<s-2;j++){let k=i*q-j*m;if(k>=0&&k<C.length)z+=C[k];}h.push(z);}
  if(h[s]!==1n)throw Error('degree');
  for(let i=0;i<=s;i++){if(h[i]!==h[s-i])throw Error('symmetry');sym++;}
  for(let i=3;i<=s-3;i++){let x=BigInt(m+2)*product+choose(ell+i-1,i)+choose(ell+s-i-1,s-i);if(h[i]!==x)throw Error('central');central++;}
  let g=Math.floor(s/2),dip=choose(ell+g-2,g+1)+(s%2?choose(ell+g-1,g+2):0n);
  if(h[g-1]-h[g]!==dip||dip<=0n)throw Error('dip');families++;
}
console.log('PASS',families,'families;',central,'central coefficients;',sym,'symmetry comparisons.');
