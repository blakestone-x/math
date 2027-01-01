// Exact finite diagnostics; run with node InterlacePolynomialDiagnostic.js.
const assert=require("node:assert/strict");
function rank(A,n=A.length){let a=A.slice(),r=0;for(let j=0;j<n;j++){let k=r;while(k<a.length&&!(a[k]>>j&1))k++;if(k===a.length)continue;[a[r],a[k]]=[a[k],a[r]];for(let i=r+1;i<a.length;i++)if(a[i]>>j&1)a[i]^=a[r];r++}return r}
function sub(A,S){let I=[];for(let i=0;i<A.length;i++)if(S>>i&1)I.push(i);return I.map(i=>I.reduce((z,j,k)=>z+((A[i]>>j&1)<<k),0))}
function pc(x){let n=0;while(x){n++;x&=x-1}return n}
function mul(A,x){return A.reduce((z,row,i)=>z+((pc(row&x)&1)<<i),0)}
function sym(n,loops=true){let E=[];for(let i=0;i<n;i++)for(let j=i+!loops;j<n;j++)E.push([i,j]);return Array.from({length:2**E.length},(_,s)=>{let a=Array(n).fill(0);E.forEach(([i,j],k)=>{if(s>>k&1){a[i]|=1<<j;a[j]|=1<<i}});return a})}
function proxy(D){let e=(1<<D.length)-1;for(let x=0;x<=e;x++)if(mul(D,x)===e)return pc(x)&1?1:0;return 2}
function combine(D,C,b){let m=D.length,n=C.length;return [...D.map(row=>row|(b<<m)),...C.map((row,j)=>(row<<m)|((b>>j&1)?(1<<m)-1:0))]}
function sumP(A){let z=0;for(let S=0;S<2**A.length;S++)z+=(-1)**(pc(S)+rank(sub(A,S)));return z}
let checks=0;
for(let m=0;m<=3;m++)for(let D of sym(m))for(let n=0;n<=3;n++)for(let C of sym(n))for(let b=0;b<2**n;b++){
 let r=rank(D),a=proxy(D),actual=rank(combine(D,C,b)),pred;
 if(a===0)pred=r+rank(C);else pred=r-(a===1?1:0)+rank(combine([a===1?1:0],C,b));
 assert.equal(actual,pred);checks++;
}
console.log("proxy rank cases",checks);
let M=[6,3,1],W=[0,0,0],table=[];
for(let s=0;s<8;s++){let D=sub(M,s),r=rank(D),w=(-1)**(pc(s)+r),h=proxy(D);W[h]+=w;table.push([s,r,w,h])}
assert.deepEqual(W,[3,2,-3]);
console.log("module category weights",W.join(","));
function expanded(base,ks){let offs=[0];for(let k of ks)offs.push(offs.at(-1)+3*k);let A=Array(offs.at(-1)).fill(0);for(let i=0;i<ks.length;i++)for(let k=0;k<ks[i];k++)for(let j=0;j<3;j++)A[offs[i]+3*k+j]=M[j]<<(offs[i]+3*k);for(let i=0;i<ks.length;i++)for(let j=i+1;j<ks.length;j++)if(base[i]>>j&1)for(let u=offs[i];u<offs[i+1];u++)for(let v=offs[j];v<offs[j+1];v++){A[u]|=1<<v;A[v]|=1<<u}return A}
let modChecks=0;
for(let n=1;n<=3;n++)for(let H of sym(n,false))for(let k=1;k<=2;k++){
 if(n*k>5)continue;let K=Array(n).fill(k),weights=[(5**k+1)/2,-(5**k-1)/2,2**k-5**k],z=0;
 for(let u=0;u<3**n;u++){let t=u,S=0,L=0,w=1;for(let i=0;i<n;i++){let h=t%3;t=Math.floor(t/3);w*=weights[h];if(h)S|=1<<i;if(h===1)L|=1<<i}let A=H.map((row,i)=>row|((L>>i&1)<<i));z+=w*(-1)**rank(sub(A,S))}
 assert.equal(z,sumP(expanded(H,K)));modChecks++;
}
console.log("module substitution cases",modChecks);
let easyChecks=0;
for(let n=0;n<=4;n++)for(let A of sym(n)){
 let z=[0,0],delta=A.reduce((x,a,i)=>x+((a>>i&1)<<i),0),all=(1<<n)-1;
 for(let S=0;S<=all;S++){let r=rank(sub(A,S)),s=pc(S);z[0]+=(-1)**s*2**(s-r);z[1]+=(-2)**(s-r)}
 let a=[0,0];for(let x=0;x<=all;x++){let b=mul(A,x)^x;if(b===all)a[0]+=(-1)**pc(x);if(b===(all^delta))a[1]+=(-1)**pc(x&(all^delta))}
 assert.deepEqual(z,a);easyChecks++;
}
console.log("isolated easy affine sums",easyChecks);
function poly(A,U,X){let p=0;for(let s=0;s<2**A.length;s++)p+=X**pc(s)*U**rank(sub(A,s));return p}
let shifts=0;
for(let n=0;n<=2;n++)for(let A of sym(n))for(let u of [-2,-1,1,2])for(let x of [-2,-1,1,2]){
 let t=u*u;
 for(let type=0;type<4;type++){let paths=type===0?1:type===3?3:2,edges=type===0?[[0,1]]:type===1?[[0,1],[1,2],[2,0]]:type===2?[[0,1],[1,2]]:[[0,1],[1,2],[2,3],[3,0]];
 let B=A.concat(Array(n*paths).fill(0));for(let i=0;i<n;i++){let I=[i,...Array.from({length:paths},(_,j)=>n+i*paths+j)];for(let [a,b] of edges){B[I[a]]|=1<<I[b];B[I[b]]|=1<<I[a]}}
 let [p,q]=type===0?[1+x+t*x*x,x]:type===1?[1+2*x+3*t*x*x,x+t*x**3]:type===2?[1+2*x+2*t*x*x,x+x*x+t*x**3]:[1+3*x+(1+4*t)*x*x+2*t*x**3,x+x*x+2*t*x**3+t*x**4];
 let z=0;for(let S=0;S<2**n;S++)z+=p**(n-pc(S))*q**pc(S)*u**rank(sub(A,S));
 assert.equal(poly(B,u,x),z);shifts++;
 }
}
console.log("rooted rank identities",shifts);
let rel=0;
for(let l=1;l<=3;l++)for(let r=1;r<=3;r++){
 let N=l+r,all=(1<<N)-1,d=(1<<0)|(1<<l),ell=(1<<l)-1;
 let L=[ell];for(let h=1;h<=all&&L.length<N;h++)if(!(pc(h&d)&1)&&rank([...L,ell^h],N)>L.length)L.push(ell^h);
 assert.equal(L.length,N);assert.equal(mul(L,d),all);
 let E=[];for(let i=0;i<l;i++)for(let j=l;j<N;j++)E.push((1<<i)|(1<<j));
 for(let J=0;J<2**E.length;J++){
 let D=E.filter((_,i)=>J>>i&1),B=D.map(e=>mul(L,e));
 let C=Array(N+B.length).fill(0);for(let j=0;j<B.length;j++)for(let i=0;i<N;i++)if(B[j]>>i&1){C[i]|=1<<(N+j);C[N+j]|=1<<i}
 let e=(1<<C.length)-1,H=[e<<1|1,...C.map(row=>row<<1|1)];
 let connected=false,z=0;for(let s=0;s<2**D.length;s++){z=0;for(let j=0;j<D.length;j++)if(s>>j&1)z^=D[j];if(z===d){connected=true;break}}
 assert.equal((-1)**rank(H),connected?-1:1);rel++;
 }
}
console.log("reliability rank signs",rel);
console.log("PASS");
