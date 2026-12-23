// Exact reproduction for the sparse paving counterexamples to FS Question 3.4.
// Run: node matroid-nonunimodal-f-vector-exact-checker.js
const assert=require('node:assert/strict');
function bin(n){let a=[1n];for(let j=1;j<=n;j++)a.push(a[j-1]*BigInt(n-j+1)/BigInt(j));return a}
function C(n,k){if(k<0||k>n)return 0n;return bin(n)[k]}
function fVec(n,k,R){
  const cache=new Map(), b=n-k;
  const C=(n,j)=>{if(j<0||j>n)return 0n;if(!cache.has(n))cache.set(n,bin(n));return cache.get(n)[j]};
  const f=[C(n,k)-R];
  for(let j=1;j<n;j++){
    let u=0n;for(let l=1;l<=j;l++)u+=C(n-j-1,k-l);
    const gain=C(n,j+2)-C(k,j+2)-C(b,j+2)-BigInt(k)*C(b,j+1)-BigInt(b)*C(k,j+1);
    const loss=BigInt(k)*C(b,j)+BigInt(b)*C(k,j)-(j===1?BigInt(k*b):0n);
    f.push(C(n,j+1)*u+R*(gain-loss));
    // Independent formula from FS Corollary 2.10, no distance-two pairs:
    const deltaU=(j===1?-BigInt(k*b):0n)
      +BigInt(b)*C(k+1,j+1)+BigInt(k)*C(b+1,j+1)
      +C(k,j+2)+C(b,j+2)-C(n,j+2);
    assert.equal(gain-loss,-deltaU);
  }
  assert.equal(f[n-1],1n);return f;
}
function pc(x){let s=0;while(x){x&=x-1;s++}return s}
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a}
function rank(A,n){A=A.map(a=>a.map(BigInt));let r=0;for(let j=0;j<n&&r<A.length;j++){
 let i=r;while(i<A.length&&A[i][j]===0n)i++;if(i===A.length)continue;[A[r],A[i]]=[A[i],A[r]];
 for(i=r+1;i<A.length;i++){let a=A[r][j],b=A[i][j];if(b===0n)continue;
  for(let h=j;h<n;h++)A[i][h]=a*A[i][h]-b*A[r][h];let g=0n;
  for(let h=j;h<n;h++)g=gcd(g,A[i][h]);if(g>1n)for(let h=j;h<n;h++)A[i][h]/=g;}
 r++;}return r}
function enumerate(n,k,Cm){
  const V=Array.from({length:1<<n},(_,i)=>i).filter(i=>pc(i)===k&&!Cm.includes(i));
  for(let i=0;i<Cm.length;i++){assert.equal(pc(Cm[i]),k);for(let j=0;j<i;j++)assert(pc(Cm[i]^Cm[j])>=6);}
  let tight=[];for(let i=0;i<n;i++){tight.push(V.map(v=>!(v>>i&1)));tight.push(V.map(v=>!!(v>>i&1)));}
  for(const c of Cm)tight.push(V.map(v=>pc(v&c)===k-1));
  const masks=tight.map(row=>row.reduce((s,v,j)=>s|(v?1n<<BigInt(j):0n),0n));
  const faces=new Set([(1n<<BigInt(V.length))-1n]);
  for(let m of masks)for(let a of [...faces]){const b=a&m;if(b)faces.add(b);}
  const f=Array(n).fill(0n);
  for(let s of faces){const W=V.filter((_,j)=>!!((s>>BigInt(j))&1n));
    const A=W.slice(1).map(v=>Array.from({length:n},(_,i)=>(v>>i&1)-(W[0]>>i&1)));
    f[rank(A,n)]++;
  } return f;
}
for(const [n,k,Cm] of [[6,3,[]],[6,3,[7]],[6,3,[7,56]],[7,3,[7,56]],[7,4,[15,113]],[8,4,[15,240]],[9,4,[15,113,450]]]){
 const f=enumerate(n,k,Cm);assert.deepEqual(f,fVec(n,k,BigInt(Cm.length)));
 console.log('Independent small full face enumeration PASS',n,k,Cm.length,f.map(String).join(','));
}
// Dynamic programming on size, sum and sum of squares, over F47.
function colorSize(n,k,p){
 const L=p*p, dp=Array.from({length:k+1},()=>Array(L).fill(0n)); dp[0][0]=1n;
 for(let x=0;x<n;x++)for(let i=Math.min(k,x+1);i>=1;i--){
    let prev=dp[i-1],next=dp[i];
    for(let s=0;s<p;s++)for(let q=0;q<p;q++){
      let v=prev[s*p+q];if(v)next[((s+x)%p)*p+((q+x*x)%p)]+=v;
    }
 }
 assert.equal(dp[k].reduce((a,b)=>a+b,0n),C(n,k));
 return dp[k][0];
}
for(const [n,k,R,expected]of [
 [46,21,134821592n,[1308029923760884612600n,1312029343842853058650n,1312029299426582368240n,1312029339903502573470n,1296672222651956821020n]],
 [47,22,203000000n,[3846541682753816676300n,3858228860036525240750n,3850127891393479900050n,3857308586939500706090n,3853390223018676219570n]]
]){
 const sz=colorSize(n,k,47);assert.equal(sz,n===46?3143289651n:6715209375n);assert(sz>=R);
 const f=fVec(n,k,R);assert.deepEqual(f.slice(16,21),expected);assert(f[17]>f[16]&&f[17]>f[18]&&f[19]>f[18]&&f[19]>f[20]);
 console.log('Sparse paving strict peaks PASS',n,k,String(R),'color',String(sz),'f16..20',expected.map(String).join(','));
}
function mul(a,b){let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c}
function peaks(a){let p=[];for(let i=0;i<a.length;){let j=i;while(j+1<a.length&&a[j+1]===a[i])j++;if((i===0||a[i]>a[i-1])&&(j+1===a.length||a[j]>a[j+1]))p.push([i,j]);i=j+1}return p}
for(const [m,n] of [[1,100],[2,200],[3,400],[4,400],[5,600]]){
 const k=n/2,R=3n**BigInt(n)/2n**BigInt(n);
 assert(R*(1n+BigInt(k*k)+C(k,2)**2n)<=C(n,k));
 const f=fVec(n,k,R);let a=[1n];for(let i=0;i<m;i++)a=mul(a,f);
 const p=peaks(a);assert(p.length>=m+1);console.log('Exact direct sum peak examples PASS',m,n,JSON.stringify(p));
}
