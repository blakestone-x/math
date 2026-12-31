// Exact arithmetic verification of central Hilbert coefficients, no external dependencies.
function run(log) {
  function binom(n,k) { if(k<0||k>n)return 0n; let x=1n;for(let j=1;j<=k;j++) x=x*BigInt(n-j+1)/BigInt(j);return x; }
  function conv(a,b){ const c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c; }
  let cases=0, central=0, sym=0;
  for(let s=8;s<=32;s++) for(let m=s+1;m<=s+20;m++) {
    const q=m+1,p=s-2,r=m+s,B=Array.from({length:r+1},(_,i)=>binom(r,i));
    const Q=Array(q).fill(1n);
    const Y=Array((p-1)*m+1).fill(0n);for(let j=0;j<p;j++)Y[j*m]=1n;
    const H=conv(conv(conv(B,Q),Q),Y);
    if(H.length!==s*q+1)throw Error("degree");
    const hv=Array.from({length:s+1},(_,i)=>H[i*q]);
    if(hv[0]!==1n||hv[s]!==1n)throw Error("ends");
    for(let i=0;i<=s;i++){if(hv[i]!==hv[s-i])throw Error("symmetry");sym++;}
    for(let i=3;i<=s-3;i++){
      const ex=BigInt(m+2)*(2n**BigInt(r))+binom(r,i)+binom(r,s-i);
      if(hv[i]!==ex)throw Error("formula "+s+","+m+","+i);central++;
    }
    const g=Math.floor(s/2);
    if(hv[g-1]<=hv[g])throw Error("dip "+s+","+m);
    if(s===8&&hv[3]-hv[4]!==binom(r,3)*BigInt(r*r-17*r+62)/20n)throw Error("degree8 dip");
    cases++;
  }
  log("PASS "+cases+" families, "+central+" central coefficients, "+sym+" symmetry comparisons");
}
if(typeof module!=="undefined")run(console.log);
