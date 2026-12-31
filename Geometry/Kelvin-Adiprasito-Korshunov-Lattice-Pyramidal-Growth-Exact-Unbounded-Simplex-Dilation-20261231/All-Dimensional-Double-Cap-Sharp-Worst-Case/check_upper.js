'use strict';
const A=(x,m)=>{if(!x)throw Error(m)};
function det(M){M=M.map(r=>r.slice());let n=M.length,sg=1n,last=1n;for(let c=0;c<n-1;c++){let j=c;while(j<n&&M[j][c]===0n)j++;if(j===n)return 0n;if(j!==c){[M[j],M[c]]=[M[c],M[j]];sg=-sg}let p=M[c][c];for(let i=c+1;i<n;i++)for(let j=c+1;j<n;j++)M[i][j]=(M[i][j]*p-M[i][c]*M[c][j])/last;for(let i=c+1;i<n;i++)M[i][c]=0n;last=p}return sg*M[n-1][n-1]}
const evalFacet=(H,I,x)=>det(I.slice(1).map(i=>H[i].map((v,j)=>v-H[I[0]][j])).concat([x.map((v,j)=>v-H[I[0]][j])]));
function* comb(n,k,s=0,a=[]){if(k===0){yield a.slice();return}for(let i=s;i<=n-k;i++){a.push(i);yield*comb(n,k-1,i+1,a);a.pop()}}
function facetData(H,x){let d=x.length,seen=new Set(),visible=0;for(let I of comb(H.length,d)){let V=H.map(p=>evalFacet(H,I,p));let bits=V.map(v=>v===0n?0:v>0n?1:-1),sg=bits.find(t=>t!==0);if(!sg||bits.some(t=>t===-sg))continue;let K=bits.map((t,i)=>t===0?i:-1).filter(i=>i>=0).join(',');if(seen.has(K))continue;seen.add(K);let e=evalFacet(H,I,x);if(e!==0n&&(e>0n?1:-1)!==sg)visible++;}return [seen.size,visible]}
function* compositions(n,k){if(k===1){yield [n];return}for(let i=0;i<=n;i++)for(let a of compositions(n-i,k-1))yield [i,...a]}
const sPrime=n=>{for(let p=2;p*p<=n;p++)if(n%p===0)return p;return n};
const scale=(a,k)=>a.map(x=>x*BigInt(k)),sum=(a,b)=>a.map((x,i)=>x+b[i]),vec=(d,i)=>Array.from({length:d},(_,j)=>i===j?1n:0n);
let instances=0,originalFacets=0,capDets=0,upperAttachments=0,upperFacets=0,primes=0,nontrivial=0,counts={};
for(let d=3;d<=4;d++)for(let N=1;N<=(d===3?25:10);N++){
  let p=sPrime(N+2),h=p-1,k=(N+2)*h/p;
  for(let L of compositions(N+2,d-1)){
    let R=[Array(d).fill(0n),...Array.from({length:d-2},(_,i)=>vec(d,i))],a=vec(d,d-2),q=vec(d,d-1),b=Array.from({length:d},(_,i)=>i<d-2?BigInt(L[i+1]):i===d-2?-1n:-BigInt(N));
    let K=R.concat([a,b]);
    for(let z of [a,b]){let M=R.slice(1).concat([z,q]);A(det(M)===1n||det(M)===-1n,'unimodular');capDets++}
    let f=facetData(K,q);A(f[1]===2,'two facets');originalFacets+=f[0];
    let U=sum(a,scale(q,k-1)),V=sum(scale(b,h),scale(q,k-h)),H=K.map(x=>scale(x,k));
    for(let x of h===k?[U,scale(q,k)]:[U,V,scale(q,k)]){let f=facetData(H,x);A(f[1]===1,'upper one facet d='+d+' N='+N+' L='+L+' facets='+f);upperFacets+=f[0];upperAttachments++;H.push(x)}
    instances++;counts[d]=(counts[d]||0)+1;if(h===k)primes++;if(L.filter(x=>x!==0).length>1)nontrivial++;
  }
}
console.log(JSON.stringify({instances,counts,capDets,originalFacets,upperAttachments,upperFacets,primes,nontrivial,pass:true}));

