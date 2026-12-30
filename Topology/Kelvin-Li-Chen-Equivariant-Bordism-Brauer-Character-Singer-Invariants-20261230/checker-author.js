// Exact small-rank chain-label comparison; 12 representatives, 135 comparisons.
function rank(v,k){let b=Array(k).fill(0),r=0;for(let x of v){for(let i=k-1;i>=0;i--)if((x>>i)&1){if(b[i])x^=b[i];else{b[i]=x;r++;break}}}return r}
function apply(cols,x){let y=0;for(let i=0;i<cols.length;i++)if(x>>i&1)y^=cols[i];return y}
function eq(a,b){return a.join(",")==b.join(",")}
function key(v){return v.slice().sort((a,b)=>a-b).join(",")}
function canon(v){let p=[0,...v];return p.map(z=>key(p.filter(x=>x!==z).map(x=>x^z))).sort()[0]}
function subsets(k){let out=[];function rec(a,start){out.push(a);if(a.length===k)return;for(let x=start;x<(1<<k);x++)if(rank([...a,x],k)===a.length+1)rec([...a,x],x+1)}rec([],1);return out}
function degree(a){return 31-Math.clz32(a)}
function rem(a,b){while(a&&degree(a)>=degree(b))a^=b<<(degree(a)-degree(b));return a}
function factors(m){let p=(1<<m)|1,fac=[];for(let f=2;f<=p;f++){if(rem(p,f)===0){fac.push(f);let q=0,x=p;while(x&&degree(x)>=degree(f)){let j=degree(x)-degree(f);q^=1<<j;x^=f<<j}p=q;if(p===1)break}}return fac}
function nullity(cols,f,k){let a=[];for(let x=0;x<k;x++){let u=1<<x,y=0;for(let i=0;i<=degree(f);i++){if(f>>i&1)y^=u;u=apply(cols,u)}a.push(y)}return k-rank(a,k)}
function order(cols){let I=cols.map((_,i)=>1<<i),a=I,m=0;do{a=a.map(x=>apply(cols,x));m++;if(m>100)throw Error("order")}while(!eq(a,I));return m}
function alltypes(m,k){let ds=Array.from({length:m},(_,i)=>i+1).filter(d=>m%d===0),ret=[];function rec(i,n,a,c){if(i===ds.length){ret.push({n,a,c});return}let d=ds[i],mul=1n;for(let x=0;n+x*d<=k;x++){if(x)mul*=BigInt(d*x);rec(i+1,n+x*d,[...a,x],c*mul)}}rec(0,0,[],1n);return {ds,types:ret}}
function inj(B,A,Fs){let r=1n;for(let i=0;i<B.length;i++){if(B[i]>A[i])return 0n;for(let j=0;j<B[i];j++)r*=(1n<<BigInt(degree(Fs[i])*A[i]))-(1n<<BigInt(degree(Fs[i])*j))}return r}
let fixture=[[1],[1,2],[2,3],[1,2,4],[2,3,4],[2,4,3],[1,2,4,8],[2,3,4,8],[2,3,8,12],[2,4,3,8],[2,4,8,15],[2,4,8,3]];
let tests=0,results=[];
for(let cols of fixture){let k=cols.length,m=order(cols);if(!(m%2))continue;let Fs=factors(m),A=Fs.map(f=>nullity(cols,f,k)/degree(f)),{ds,types}=alltypes(m,k+1);for(let S of types) S.b=Fs.map(f=>ds.reduce((sum,d,i)=>sum+(rem((1<<d)|1,f)===0?S.a[i]:0),0));let sets=subsets(k),Sstable=sets.filter(S=>key(S)===key(S.map(x=>apply(cols,x)))),classes=new Map();for(let v of sets)if(v.length>=2)classes.set(canon(v),v);
let L=Array(k+1).fill(0),B=Array(k).fill(0),C={};
for(let S of Sstable){L[S.length]++;for(let a=1;a<(1<<k);a++)if(apply(cols,a)===a&&rank([a,...S],k)===1+S.length)B[S.length]++}
for(let [q,v] of classes)if(canon(v.map(x=>apply(cols,x)))===q){let t=v.length+1;for(let S of Sstable)if(rank([...v,...S],k)===v.length+S.length){let z=t+","+S.length;C[z]=(C[z]||0)+1}}
let l2=Array(k+1).fill(0n),b2=Array(k).fill(0n),c2={};
for(let S of types){let s=S.n,bb=S.b.slice();if(s<=k)l2[s]+=inj(bb,A,Fs)/S.c;if(s<k){bb[Fs.indexOf(3)]++;b2[s]+=inj(bb,A,Fs)/S.c}for(let T of types)if(T.n>=3&&T.n+s<=k+1){let n=T.n+","+s,b=Fs.map((f,i)=>S.b[i]+T.b[i]-(f===3?1:0));c2[n]=(c2[n]||0n)+inj(b,A,Fs)/(S.c*T.c)}}
for(let i=0;i<L.length;i++){tests++;if(BigInt(L[i])!==l2[i])throw Error("L")}
for(let i=0;i<B.length;i++){tests++;if(BigInt(B[i])!==b2[i])throw Error("B")}
for(let t=3;t<=k+1;t++)for(let s=0;t+s<=k+1;s++){tests++;let q=t+","+s;if(BigInt(C[q]||0)!==(c2[q]||0n))throw Error("C")}
results.push({cols,m,k,L,B,C});
}
console.log(JSON.stringify({tests,results}));if(tests!==135||results.length!==12)throw Error("fixture count");

