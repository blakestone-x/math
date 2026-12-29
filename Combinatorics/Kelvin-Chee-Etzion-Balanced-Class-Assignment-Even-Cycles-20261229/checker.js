"use strict";
const assert=(b)=>{if(!b)throw Error("failure")};
function* parts(n,k=n){if(!n){yield [];return}for(let i=Math.min(n,k);i>=1;--i)for(const a of parts(n-i,i))yield [i,...a]}
const pop=a=>{let n=0;for(;a;a&=a-1)n++;return n};
function setup(p){
 const all=(1<<p)-1, mul=(a,h,t=0)=>{let b=0;for(let i=0;i<p;i++)if(a>>i&1)b|=1<<((h*i+t)%p);return b};
 const tr=a=>Array.from({length:p},(_,t)=>mul(a,1,t)); 
 const norm=a=>Math.min(...tr(a)); const R=Array.from({length:p+1},()=>[]);
 for(let a=1;a<all;a++)if(a===norm(a))R[pop(a)].push(a);
 const group=(k,H)=>{const orbs=new Map();for(const a of R[k]){const id=Math.min(...H.map(h=>norm(mul(a,h))));if(!orbs.has(id))orbs.set(id,[]);orbs.get(id).push(a)}return [...orbs.values()]};
 const compat=(A,B)=>tr(B).some(b=>!(A&b));
 return {R,group,tr,compat};
}
let shapes=0,states=0,matched=0,windows=0;
for(const p of [5,7,11]){
 const {R,compat}=setup(p);
 for(const sh of parts(p)){
 const kinds=sh.filter(k=>k>1&&k<p-1);if(kinds.length!==2)continue;shapes++;
 const X=R[kinds[0]],Y=R[kinds[1]],a=X.length,b=Y.length,S=a*b;states+=S;
 const W=X.map(x=>Y.map(y=>compat(x,y)));
 const P=new Array(S).fill(-1);
 function augment(s,seen){let x=Math.floor(s/b),y=s%b;for(let xp=0;xp<a;xp++)if(W[xp][y])for(let yp=0;yp<b;yp++)if(W[x][yp]){let t=xp*b+yp;if(seen[t])continue;seen[t]=1;if(P[t]<0||augment(P[t],seen)){P[t]=s;return true}}return false}
 for(let s=0;s<S;s++){assert(augment(s,new Uint8Array(S)));matched++}
 const F=[];for(let t=0;t<S;t++)F[P[t]]=t;
 for(let m=2;m<=16;m++)for(let d=1;d<m;d++){let L=1,j=d;while(j){L++;j=(j+d)%m}if(L%2)continue;
 const c=Array(m).fill(-1);
 for(let y=0;y<m;y++)if(c[y]<0){let j=y,z=0;do{c[j]=z;z^=1;j=(j+d)%m}while(j!==y)}
 for(let y=0;y<m;y++){const seen=new Uint8Array(S);for(let s=0;s<S;s++){let t=F[s],x=Math.floor(s/b),u=s%b,xp=Math.floor(t/b),up=t%b;assert(W[x][up]&&W[xp][u]);let out=c[y]===0?x*b+u:xp*b+up;assert(!seen[out]);seen[out]=1;windows++}}
 }
 }
}
console.log({shapes,states,matched,windows});
const p=11,{R,group,tr}=setup(p),all=(1<<p)-1;
const groups=[[1,3,4,5,9],Array.from({length:10},(_,i)=>i+1)];
let totalShapes=0,checks=0,unresolved=[];
for(const sh of parts(p)){
 const kinds=sh.filter(k=>k>1&&k<p-1);
 if(kinds.length<=1)continue;totalShapes++;
 let success=false,diagnostics=[];
 for(const H of groups){
 const G=kinds.map(k=>group(k,H));let bad=0,unsafe=0,total=0;
 const tuple=[];
 function visit(i){if(i<G.length){for(const g of G[i]){tuple.push(g);visit(i+1);tuple.pop()}return}
 total++;if(tuple.filter(g=>g.length%2===0).length>2){unsafe++;return}
 function pack(i,mask){if(i===tuple.length)return true;for(const a of tuple[i])for(const z of tr(a))if(!(mask&z)&&pack(i+1,mask|z))return true;return false}
 if(!pack(0,0))bad++;
 }
 visit(0);checks+=total;diagnostics.push({order:H.length,total,bad,unsafe});
 if(!bad&&!unsafe)success=true;
 }
 // Equal-size alphabets in two nontrivial roles admit a common-label matching.
 if(kinds.length===2&&R[kinds[0]].length===R[kinds[1]].length)success=true;
 if(!success)unresolved.push({sh,diagnostics});
}
console.log(JSON.stringify({totalShapes,checks,unresolved}));
