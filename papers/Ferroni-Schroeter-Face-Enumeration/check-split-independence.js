// Exact independent check for Ferroni-Schroeter Problem 3.1 examples.
// node split-independence-checker.js
const C=(n,k)=>{if(k<0||k>n)return 0n;let v=1n;for(let j=1;j<=k;j++)v=v*BigInt(n+1-j)/BigInt(j);return v};
function B(n,k,h=null,r=null){
  let f=Array(n+1).fill(0n);
  if(h===null){for(let a=0;a<k;a++)for(let p=0;p<=n-a;p++)f[p]+=C(n,a)*C(n-a,p);return f;}
  for(let a=0;a<=h;a++)for(let b=0;b<=n-h;b++)
  for(let p=0;p<=h-a;p++)for(let q=0;q<=n-h-b;q++){
    const w=C(h,a)*C(h-a,p)*C(n-h,b)*C(n-h-b,q);
    if(a+b<k&&(a<r||(a===r&&p===0)))f[p+q]+=w;
    if(a<r&&r<a+p&&r+b<k)f[p+q-1]+=w;
  }
  return f;
}
function pc(x){let n=0;for(;x;x&=x-1)n++;return n}
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a;}
function exactRank(A,n){
  A=A.map(row=>row.map(BigInt));let r=0;
  for(let j=0;j<n&&r<A.length;j++){
    let i=r;while(i<A.length&&A[i][j]===0n)i++;
    if(i===A.length)continue;
    [A[r],A[i]]=[A[i],A[r]];
    for(i=r+1;i<A.length;i++){
      const a=A[r][j],b=A[i][j];
      if(b===0n)continue;
      for(let k=j;k<n;k++)A[i][k]=a*A[i][k]-b*A[r][k];
      let g=0n;for(let k=j;k<n;k++)g=gcd(g,A[i][k]);
      if(g>1n)for(let k=j;k<n;k++)A[i][k]/=g;
    }
    r++;
  }return r;
}
function enumerate(n,k,H){
  const V=[];for(let m=0;m<(1<<n);m++)if(pc(m)<=k&&H.every(([h,r])=>pc(h&m)<=r))V.push(m);
  const Q=[];for(let i=0;i<n;i++){Q.push(V.map(v=>!(v>>i&1)));Q.push(V.map(v=>!!(v>>i&1)));}
  Q.push(V.map(v=>pc(v)===k));
  for(const [h,r]of H)Q.push(V.map(v=>pc(v&h)===r));
  const bits=Q.map(a=>a.reduce((s,v,i)=>s|(v?(1n<<BigInt(i)):0n),0n));
  const seen=new Set([(1n<<BigInt(V.length))-1n]);
  for(const b of bits)for(const s of [...seen]){const u=s&b;if(u)seen.add(u);}
  const F=Array(n+1).fill(0n),P=Array(n+1).fill(0n);
  for(const s of seen){
    const W=V.filter((v,i)=>(s>>BigInt(i))&1n);
    const A=W.slice(1).map(v=>Array.from({length:n},(_,i)=>(v>>i&1)-(W[0]>>i&1)));
    const d=exactRank(A,n);F[d]++;
    if(W.every(v=>pc(v)===k))P[d]++;
  }return {F,P,B:F.map((v,i)=>v-P[i])};
}
const cases=[
  {n:6,k:3,H:[[7,2],[56,2]]}, {n:6,k:3,H:[[7,2],[28,2]]},
  {n:5,k:2,H:[[3,1],[12,1]]}, {n:5,k:3,H:[[7,2]]},
  {n:4,k:2,H:[]}, {n:6,k:4,H:[[15,3],[60,3]]},
  {n:5,k:3,H:[[7,2],[28,2]]}
];
for(const {n,k,H} of cases){
  for(let i=0;i<H.length;i++)for(let j=0;j<i;j++)if(pc(H[i][0]&H[j][0])>H[i][1]+H[j][1]-k)throw Error('incompatible example');
  const BU=B(n,k),calc=BU.slice();
  for(const [mask,r]of H){const BH=B(n,k,pc(mask),r);for(let j=0;j<=n;j++)calc[j]+=BH[j]-BU[j];}
  const E=enumerate(n,k,H);
  if(calc.some((x,j)=>x!==E.B[j]))throw Error('mismatch');
  console.log('PASS',n,k,JSON.stringify(H),'F',E.F.join(','),'B',E.B.join(','));
}

