// Exact arithmetic certificate for a Fourier-box Galerkin matrix and full tail.
// No numerical eigensolver or floating-point eigenvalue estimate is used.
const modes=[[1,1],[0,1],[1,2]], amplitudes=[2,4,1], R=4, M=16;
const norm2=([x,y])=>x*x+y*y, infnorm=([x,y])=>Math.max(Math.abs(x),Math.abs(y));
const assert=(x,m)=>{if(!x)throw Error(m)};
const ks=[];
for(let x=-R;x<=R;x++)for(let y=-R;y<=R;y++)if(x||y)ks.push([x,y]);
// 2 B_{kl}=amplitude*(m_x*l_y-m_y*l_x) when m=k-l in ±modes,
// for the streamfunction sum amplitude*cos(m·x).
function twiceB(k,l){
  const a=k[0]-l[0],b=k[1]-l[1];
  for(let i=0;i<modes.length;i++){
    const [p,q]=modes[i];
    if((a===p&&b===q)||(a===-p&&b===-q))
      return amplitudes[i]*(a*l[1]-b*l[0]);
  }
  return 0;
}
// Integer congruence 2*den*D*(num/den I + sgn*S_R)*D,
// D_{kk}=|k|²; S=A^-1 B-B A^-1, hence 2 D S D entries
// twiceB(k,l)*(|l|²-|k|²).
function matrix(num,den,sgn){
  return ks.map((k,i)=>ks.map((l,j)=>{
    const k2=norm2(k),l2=norm2(l);
    return BigInt(i===j?2*num*k2*l2:sgn*den*twiceB(k,l)*(l2-k2));
  }));
}
function certify(A){
  const n=A.length;
  for(let i=0;i<n;i++)for(let j=0;j<n;j++)assert(A[i][j]===A[j][i],"symmetry");
  let last=1n,exact=0;
  for(let k=0;k<n-1;k++){
    const p=A[k][k]; // kth leading principal determinant in Bareiss
    if(p<=0n)return {sign:p===0n?0:-1,index:k,exact};
    for(let i=k+1;i<n;i++){
      for(let j=i;j<n;j++){
        const z=A[i][j]*p-A[i][k]*A[k][j];
        assert(z%last===0n,"nonexact division");
        A[i][j]=A[j][i]=z/last;exact++;
      }
      A[i][k]=0n; // row k is retained for all remaining updates
    }
    last=p;
  }
  const p=A[n-1][n-1];
  return {sign:p===0n?0:p>0n?1:-1,index:n-1,exact};
}
const upper=certify(matrix(101,50,-1)),lower=certify(matrix(11,5,1));
assert(upper.sign===1&&upper.index===79,"upper SPD failed");
assert(lower.sign===-1&&lower.index===41,"negative leading principal minor failed");
// Rational nonnegative row sums, without division or approximation.
const add=(a,b)=>[a[0]*b[1]+b[0]*a[1],a[1]*b[1]];
let scans=0;
for(let x=-M;x<=M;x++)for(let y=-M;y<=M;y++)if(x||y){
  const k=[x,y],k2=norm2(k),cin=infnorm(k)<=R;
  let tt=[0n,1n],ct=[0n,1n],tc=[0n,1n];
  for(const [p,q] of modes)for(const s of [-1,1]){
    const l=[x-s*p,y-s*q],l2=norm2(l);
    if(!l2)continue;
    const lin=infnorm(l)<=R;
    const v=[BigInt(Math.abs(twiceB(k,l)*(l2-k2))),BigInt(2*k2*l2)];
    if(!cin&&!lin)tt=add(tt,v);
    if(cin&&!lin)ct=add(ct,v);
    if(!cin&&lin)tc=add(tc,v);
  }
  assert(3n*tt[0]<=tt[1],"tail row exceeds 1/3");
  assert(4n*ct[0]<=ct[1],"core-to-tail row exceeds 1/4");
  assert(4n*tc[0]<=tc[1],"tail-to-core row exceeds 1/4");
  scans++;
}
// Outside infnorm box16, Euclidean r>=16. Each |m|<3,
// sum amplitude*|m|²=13. Bound all remaining row sums by
// 13(2+3/16)/(16-3)² = 455/2704 < 1/3.
assert(3n*455n<2704n,"analytic tail bound failed");
// Schur determinant for upper2.1: (21/10-101/50)*(21/10-1/3) > (1/4)^2.
assert(4n*53n*16n>50n*30n,"Schur gap failed");
({upper,lower,scans,modes,amplitudes});
