// Exact finite diagnostic only; not a proof of Theorem 1.
let id=0, fd=0;
for (const p of [3,5,7,11,13,17,19,23,29,31,37,41,43,47]) {
  const M=x=>((x%p)+p)%p;
  const pw=(a,n)=>{let x=1;for(let i=0;i<n;i++)x=M(x*a);return x};
  const inv=x=>pw(x,p-2);
  for(let s=2;s<=p-2;s++){
    const m=p-s;let sum=0n;
    for(let x=1;x<p;x++)sum+=BigInt(x)**BigInt(m);
    if(sum%BigInt(p))throw Error("sum");
    const c=M(Number(sum/BigInt(p)%BigInt(p))*inv(m));
    for(let j=1;j<p;j++){
      let v=0;
      for(let x=1;x<p;x++)v=M(v+pw(x,p-1-s)*Math.floor(j*x/p));
      if(v!==M(c*(j-pw(j,s))))throw Error("floor identity");
      id++;
    }
  }
  const N=p-1;
  const conv=(a,b)=>{let c=Array(N).fill(0);for(let i=0;i<N;i++)for(let j=0;j<N-i;j++)c[i+j]=M(c[i+j]+a[i]*b[j]);return c};
  const choose=(n,k)=>{if(k>n)return 0;let a=1;for(let i=1;i<=k;i++)a=M(a*(n-i+1)*inv(i));return a};
  for(let seed=1;seed<=3;seed++){
    const seq=[];
    for(let j=0;j<p;j++){
      const f=Array.from({length:N},(_,l)=>M(choose(j,l)*pw(seed+1,l)));
      const E=Array(N).fill(0);
      for(let l=2;l<N;l++)E[l]=M((j-pw(j,l))*(seed+l+1));
      const e=Array(N).fill(0);let pow=Array(N).fill(0);e[0]=pow[0]=1;let fact=1;
      for(let k=1;k<N;k++){pow=conv(pow,E);fact=M(fact*k);for(let l=0;l<N;l++)e[l]=M(e[l]+pow[l]*inv(fact))}
      seq[j]=conv(f,e);
    }
    for(let d=1;d<p;d++)for(let r=0;r<d;r++){
      let v=0;for(let j=0;j<=d;j++)v=M(v+((d-j)%2?-1:1)*choose(d,j)*seq[j][r]);
      if(v)throw Error("finite difference");fd++;
    }
  }
}
console.log(JSON.stringify({floor_moment_checks:id,finite_difference_checks:fd,status:"PASS"}));
