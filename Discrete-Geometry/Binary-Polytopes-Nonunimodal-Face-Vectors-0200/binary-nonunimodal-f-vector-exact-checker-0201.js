// Exact checker for Binary Polytopes with Nonunimodal Face Vectors.
// node binary-face-vector-checker.js
const assert = require('node:assert/strict');
function choose(n,k){if(k<0||k>n)return 0n;let v=1n;for(let i=1;i<=k;i++)v=v*BigInt(n-i+1)/BigInt(i);return v}
function formula(n,R){
  const f=Array.from({length:n+1},(_,j)=>(1n<<BigInt(n-j))*choose(n,j)+R*choose(n,j+1));
  f[0]-=R*BigInt(n+1);f[1]-=R*BigInt(n);
  return f;
}
function pc(x){let k=0;while(x){x&=x-1;k++}return k}
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a}
function rank(A,n){A=A.map(a=>a.map(BigInt));let r=0;
  for(let j=0;j<n&&r<A.length;j++){
    let i=r;while(i<A.length&&A[i][j]===0n)i++;
    if(i===A.length)continue;[A[r],A[i]]=[A[i],A[r]];
    for(i=r+1;i<A.length;i++){
      const a=A[r][j],b=A[i][j];if(b===0n)continue;
      for(let h=j;h<n;h++)A[i][h]=a*A[i][h]-b*A[r][h];
      let g=0n;for(let h=j;h<n;h++)g=gcd(g,A[i][h]);
      if(g>1n)for(let h=j;h<n;h++)A[i][h]/=g;
    }r++;
  }return r;
}
function enumerateFaces(n,C){
  const V=Array.from({length:1<<n},(_,i)=>i).filter(v=>!C.includes(v));
  for(let i=0;i<C.length;i++)for(let j=0;j<i;j++)assert(pc(C[i]^C[j])>=3);
  const tight=[];
  for(let j=0;j<n;j++){tight.push(V.map(v=>!(v>>j&1)));tight.push(V.map(v=>!!(v>>j&1)));}
  for(let c of C)tight.push(V.map(v=>pc(v^c)===1));
  const masks=tight.map(row=>row.reduce((m,v,j)=>m|(v?(1n<<BigInt(j)):0n),0n));
  const faces=new Set([(1n<<BigInt(V.length))-1n]);
  for(const h of masks)for(const f of [...faces]){let m=h&f;if(m)faces.add(m);}
  let counts=Array(n+1).fill(0n);
  for(const s of faces){
    let W=V.filter((v,j)=>!!((s>>BigInt(j))&1n));
    let A=W.slice(1).map(v=>Array.from({length:n},(_,i)=>(v>>i&1)-(W[0]>>i&1)));
    counts[rank(A,n)]++;
  }return counts;
}
const cases=[[3,[]],[3,[0]],[3,[0,7]],[4,[0,7]],
 [5,[0,7,25,30]],[6,[0,7,25,30,42,45,51,52]]];
for(const [n,C]of cases){
  const f=enumerateFaces(n,C);assert.deepEqual(f,formula(n,BigInt(C.length)));
  console.log('Small exact face enumeration PASS',n,C.length,f.map(String).join(','));
}
// The concrete code has pivot columns 1,2,4,8,16,32. All columns
// are distinct nonzero; this certifies rank 6 and distance at least 3.
const cols=Array.from({length:46},(_,i)=>i+1), piv=[1,2,4,8,16,32];
assert(new Set(cols).size===46 && cols.every(x=>x!==0));
assert(piv.every(x=>cols.includes(x)));
const free=cols.filter(x=>!piv.includes(x));assert.equal(free.length,40);
function encode(a){
  let word=0n,syndrome=0;
  free.forEach((col,j)=>{if(a>>BigInt(j)&1n){word|=1n<<BigInt(col-1);syndrome^=col}});
  for(const p of piv)if(syndrome&p)word|=1n<<BigInt(p-1);
  return word;
}
for(const a of [0n,1n,2n,100n,135999999n]){
  const w=encode(a);let syn=0;for(const col of cols)if(w>>BigInt(col-1)&1n)syn^=col;
  assert.equal(syn,0);
}
const R=136000000n;
assert(R<1n<<40n);
const f=formula(46,R), expected={16:'1302566937084111722496',17:'1322737986233072696320',18:'1321684507913604116480',19:'1320293238833888506880',20:'1320681761074407942144',21:'1306076561975263583232'};
for(const [j,x]of Object.entries(expected))assert.equal(String(f[+j]),x);
assert(f[17]>f[16]&&f[17]>f[18]&&f[20]>f[19]&&f[20]>f[21]);
console.log('46-dimensional strict peaks PASS',JSON.stringify(expected));
// Product examples are checks only; arbitrary peaks are proved analytically.
function mul(a,b){let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c}
function countPeaks(a){let p=[];for(let i=0;i<a.length;){let j=i;while(j+1<a.length&&a[j+1]===a[i])j++;if((i===0||a[i]>a[i-1])&&(j+1===a.length||a[j]>a[j+1]))p.push([i,j]);i=j+1}return p}
for(const [m,n]of [[2,200],[3,400],[4,400],[5,600]]){
 const rn=3n**BigInt(n)/2n**BigInt(n);
 assert(rn*(1n+BigInt(n)+choose(n,2))<=1n<<BigInt(n));
 const fn=formula(n,rn);let a=[1n];for(let j=0;j<m;j++)a=mul(a,fn);
 const peaks=countPeaks(a);assert(peaks.length>=m+1);
 console.log('Product exact peak count PASS',m,n,JSON.stringify(peaks));
}
