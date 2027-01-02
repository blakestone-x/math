// Node.js exact BigInt diagnostic of top identity, both hyperedge conventions, and fast join algebra.
const assert=(b,m)=>{if(!b)throw Error(m)};
const pc=x=>{let n=0;while(x){x&=x-1;n++}return n};
function sign(a,b){let v=0;for(let i=0;(1<<i)<=a;i++)if(a>>i&1)v^=pc(b&((1<<i)-1))&1;return v?-1n:1n}
function plus(A,B,c=1n){let C=new Map(A);for(let [i,b] of B)C.set(i,(C.get(i)||0n)+c*b);return new Map([...C].filter(x=>x[1]))}
function mul(A,B){let C=new Map;for(let [a,x] of A)for(let [b,y] of B)if(!(a&b)){let k=a|b;C.set(k,(C.get(k)||0n)+x*y*sign(a,b))}return new Map([...C].filter(x=>x[1]))}
const one=new Map([[0,1n]]),mon=(m,c=1n)=>new Map([[m,c]]);
const tau=v=>3<<(2*v);
function Q(A){let v=A[0],P=one;for(let j=1;j<A.length;j++){let w=A[j],a=mon(1<<(2*v)),b=mon(1<<(2*v+1)),c=mon(1<<(2*w)),d=mon(1<<(2*w+1));P=mul(P,mul(plus(a,c,-1n),plus(b,d,-1n)))}return plus(P,mon(A.reduce((m,v)=>m|tau(v),0)),BigInt(1-A.length))}
function extract(P,v){let m=tau(v),R=new Map;for(let [k,w] of P)if((k&m)===m)R.set(k^m,w);return R}
function project(P,vs){for(let v of vs)P=extract(mul(P,plus(one,mon(tau(v)))),v);return P}
function edgesOf(E,S,weak){return E.flatMap(A=>{let B=A.filter(x=>S>>x&1);return B.length&&(weak||B.length===A.length)?[B]:[]})}
function forest(n,E){let a=Array.from({length:n},(_,i)=>i),f=i=>a[i]===i?i:(a[i]=f(a[i]));for(let A of E)for(let j=1;j<A.length;j++){let u=f(A[0]),v=f(A[j]);if(u===v)return false;a[u]=v}return true}
let seed=123456;const rnd=n=>(seed=(Math.imul(seed,1664525)+1013904223)>>>0)%n;
let count=0,joins=0;
for(let i=0;i<220;i++){
 let n=5,B=[0,2],parts=[[0,1,2],[0,2,3,4]],Es=parts.map(V=>Array.from({length:2+rnd(5)},()=>V.filter(()=>rnd(2))));let E=Es.flat(),Smax=(1<<n)-1;
 for(let S=0;S<=Smax;S++)for(let weak of [false,true]){
 let vs=Array.from({length:n},(_,v)=>v).filter(v=>S>>v&1),F=edgesOf(E,S,weak),P=one;for(let A of F)P=mul(P,Q(A));
 let exact=project(P,vs).get(0)||0n;assert(exact===(forest(n,F)?1n:0n),'top formula');count++;
 let Ps=Es.map((E,i)=>{let P=one;for(let A of edgesOf(E,S,weak))P=mul(P,Q(A));return project(P,vs.filter(v=>parts[i].includes(v)&&!B.includes(v)))});
 let got=project(mul(Ps[0],Ps[1]),vs.filter(v=>B.includes(v))).get(0)||0n;assert(got===exact,'early projected join');joins++;
 }
}
console.log('PASS exact mandatory hyperforest top and projected joins',count,joins);
function pauli(J,r){let a=0,b=0,h=1n;for(let j=0;j<2*r;j++)if(J>>j&1){let i=j>>1,c=1<<i,d=(1<<i)-1;if(j&1)d|=1<<i;if(pc(b&c)&1)h=-h;a^=c;b^=d}return [a,b,h]}
function walsh(A){let a=A.slice();for(let d=1;d<a.length;d*=2)for(let i=0;i<a.length;i+=2*d)for(let j=0;j<d;j++){let x=a[i+j],y=a[i+j+d];a[i+j]=x+y;a[i+j+d]=x-y}return a}
function matrix(P,r){let N=1<<r,D=2*r,M=Array.from({length:D+1},()=>Array.from({length:N},()=>Array(N).fill(0n)));
 let C=Array.from({length:D+1},()=>Array.from({length:N},()=>Array(N).fill(0n)));
 for(let [J,x] of P){let [a,b,h]=pauli(J,r);C[pc(J)][a][b]+=h*x}
 for(let d=0;d<=D;d++)for(let a=0;a<N;a++){let W=walsh(C[d][a]);for(let t=0;t<N;t++)M[d][t^a][t]=W[t]}return M}
function mm(A,B){let n=A.length;if(n===1)return [[A[0][0]*B[0][0]]];
 const sub=(A,i,j)=>A.slice(i,i+n/2).map(r=>r.slice(j,j+n/2)),h=n/2;
 const add=(A,B,s=1n)=>A.map((r,i)=>r.map((x,j)=>x+s*B[i][j]));
 let a=sub(A,0,0),b=sub(A,0,h),c=sub(A,h,0),d=sub(A,h,h),e=sub(B,0,0),f=sub(B,0,h),g=sub(B,h,0),h0=sub(B,h,h);
 let M1=mm(add(a,d),add(e,h0)),M2=mm(add(c,d),e),M3=mm(a,add(f,h0,-1n)),M4=mm(d,add(g,e,-1n)),M5=mm(add(a,b),h0),M6=mm(add(c,a,-1n),add(e,f)),M7=mm(add(b,d,-1n),add(g,h0));
 let C11=add(add(add(M1,M4),M5,-1n),M7),C12=add(M3,M5),C21=add(M2,M4),C22=add(add(add(M1,M2,-1n),M3),M6);
 return C11.map((r,i)=>r.concat(C12[i])).concat(C21.map((r,i)=>r.concat(C22[i])));
}
function fast(A,B,r){let N=1<<r,D=2*r,U=matrix(A,r),V=matrix(B,r),W=Array.from({length:2*D+1},()=>Array.from({length:N},()=>Array(N).fill(0n)));
 for(let i=0;i<=D;i++)for(let j=0;j<=D;j++){let M=mm(U[i],V[j]);for(let a=0;a<N;a++)for(let b=0;b<N;b++)W[i+j][a][b]+=M[a][b]}
 let C=new Map;for(let J=0;J<(1<<(2*r));J++){let [a,b,h]=pauli(J,r),d=pc(J),z=walsh(Array.from({length:N},(_,t)=>W[d][t^a][t]))[b]*h;assert(z%BigInt(N)===0n,'Walsh inverse integral');if(z)C.set(J,z/BigInt(N))}return C}
let products=0;
for(let r=0;r<=4;r++)for(let i=0;i<12;i++){
 let A=new Map,B=new Map;for(let J=0;J<(1<<(2*r));J++){let a=BigInt(rnd(7)-3),b=BigInt(rnd(7)-3);if(a)A.set(J,a);if(b)B.set(J,b)}
 let F=fast(A,B,r),E=mul(A,B);assert([...new Set([...F.keys(),...E.keys()])].every(k=>(F.get(k)||0n)===(E.get(k)||0n)),'Clifford product');products++;
}
console.log('PASS exact Clifford Walsh Strassen exterior products',products);
