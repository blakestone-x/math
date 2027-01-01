
"use strict";
const assert=(x,msg)=>{if(!x)throw Error(msg||"assertion failed")};
function graphs(n,maxm){let es=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)es.push([i,j]);let out=[];for(let m=0;m<1<<es.length;m++){let E=es.filter((_,i)=>(m>>>i)&1);if(E.length<=maxm)out.push({n,E});}return out;}
function comps(G,mask){const a=Array.from({length:G.n},(_,i)=>i);const f=x=>{while(a[x]!==x)x=a[x];return x};for(let k=0;k<G.E.length;k++)if((mask>>>k)&1){let[u,v]=G.E[k];a[f(u)]=f(v);}return a.map((_,i)=>f(i));}
const K=(c,e)=>c+","+e, parse=k=>k.split(",").map(Number);
function put(P,k,v){let n=(P.get(k)||0n)+v;if(n)P.set(k,n);else P.delete(k);}
function mon(c,e,v=1n){return new Map([[K(c,e),v]])}
function add(P,Q,sgn=1n){let R=new Map(P);for(const[k,v]of Q)put(R,k,sgn*v);return R}
function mul(P,Q){let R=new Map;for(const[k,v]of P)for(const[l,w]of Q){let[a,b]=parse(k),[c,d]=parse(l);put(R,K(a+c,b+d),v*w)}return R}
function pow(P,n){let R=mon(0,0);for(let k=0;k<n;k++)R=mul(R,P);return R}
function binom(n,k){let x=1n;for(let i=1;i<=k;i++)x=x*BigInt(n-k+i)/BigInt(i);return x}
function canon(P){return [...P.entries()].sort((a,b)=>a[0].localeCompare(b[0])).map(([k,v])=>k+":"+v).join(";")}
function pc(x){let n=0;for(;x;x&=x-1)n++;return n}
function direct(G){let P=new Map;for(let m=0;m<1<<G.E.length;m++){let C=comps(G,m),ok=true;for(let i=0;i<G.E.length;i++){let[u,v]=G.E[i];if(!((m>>>i)&1)&&C[u]===C[v]){ok=false;break}}if(ok)put(P,K(new Set(C).size,pc(m)),1n);}return P}
function lift(G,l,t){let n=G.n,E=[];for(const[u,v]of G.E)for(let j=0;j<t;j++){let w=u;for(let k=1;k<l;k++){let z=n++;E.push([w,z]);w=z}E.push([w,v]);}return {n,E}}
function formula(G,l,t){let X=new Map;for(let h=1;h<=l;h++)put(X,K(h-1,l-h),binom(l,h));let Y=add(X,mon(0,l-1,BigInt(l)),-1n);let active=add(pow(add(mon(0,l),Y),t),pow(Y,t),-1n),inside=pow(Y,t),outside=pow(X,t);let P=new Map;
 for(let m=0;m<1<<G.E.length;m++){let C=comps(G,m),a=pc(m),i=0,j=0;for(let k=0;k<G.E.length;k++)if(!((m>>>k)&1)){let[u,v]=G.E[k];if(C[u]===C[v])i++;else j++;}
 P=add(P,mul(mon(new Set(C).size,0),mul(pow(active,a),mul(pow(inside,i),pow(outside,j)))));}
 return P}
function val(P,x,y){let z=0n;for(const[k,v]of P){let[a,b]=parse(k);z+=v*x**BigInt(a)*y**BigInt(b)}return z}
function resonant(G,l,t,y){let a0=BigInt(1-l),b0=y+a0,s=0n;for(let m=0;m<1<<G.E.length;m++){let C=comps(G,m),i=0;for(let k=0;k<G.E.length;k++)if(!((m>>>k)&1)){let[u,v]=G.E[k];if(C[u]===C[v])i++}s+=(-y)**BigInt(new Set(C).size)*(b0**BigInt(t)-a0**BigInt(t))**BigInt(pc(m))*a0**BigInt(t*i)}return y**BigInt((l-1)*t*G.E.length)*s}
let checks=0,res=0,root=0;
const gs=[...Array.from({length:5},(_,i)=>graphs(i,3)).flat(),{n:2,E:[[0,1],[0,1]]},{n:3,E:[[0,1],[0,1],[1,2]]}];
for(const G of gs)for(const[l,t] of [[2,1],[2,2],[3,1],[3,2],[4,1]]){
 let P=direct(lift(G,l,t)),F=formula(G,l,t);assert(canon(P)===canon(F),"bivariate bundle identity");checks++;
 for(const y of [-3n,-2n,-1n,1n,2n,3n]){assert(val(P,-y,y)===resonant(G,l,t,y),"resonant line");res++;}
 if(t===1&&l%2===0&&G.n>0&&new Set(comps(G,(1<<G.E.length)-1)).size===1){
   for(const y of [-2n,-1n,1n,2n]){let x=-2n*y,s=0n;for(let m=0;m<1<<G.E.length;m++)if(new Set(comps(G,m)).size===1)s+=(-BigInt(l)/1n)**BigInt(G.E.length-pc(m))*y**BigInt(l*G.E.length-(G.E.length-pc(m)));assert(val(P,x,y)===x*s,"root-of-unity normalization");root++;}
 }
}
for(const[a,b,d,p,q]of [[-5n,-3n,1n,5n,3n],[-3n,-4n,1n,3n,2n],[-39n,1519n,2n,3n,7n]]){let A=a**d;assert(A%p===0n&&b%p!==0n&&A%q!==0n&&b%q===0n,"norm valuations");}
console.log("PASS bivariate bundles",checks,"resonant evaluations",res,"root-of-unity evaluations",root,"norm fixtures",3);
