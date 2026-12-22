// Regression, not part of deductive proof. Every labelled graph through order 7
// with central v=0 of degree 2 and neighbors 1,2; all suppressed r!=0 and outside seeds.
"use strict";
const assert=require("node:assert/strict");
function pop(x){let z=0;while(x){x&=x-1;z++}return z}
function fail(adj,r,s){const all=(1<<adj.length)-1;let old;do{old=s;for(let x=s&~(1<<r);x;x&=x-1){let b=x&-x,i=31-Math.clz32(b),w=adj[i]&~s;if(w&&(w&(w-1))===0)s|=w}}while(s!==old);return s!==all}
function contract(adj,groups){let out=groups.map(()=>0);for(let i=0;i<groups.length;i++)for(let j=i+1;j<groups.length;j++){let e=false;for(let v of groups[i])for(let w of groups[j])if(adj[v]&(1<<w))e=true;if(e){out[i]|=1<<j;out[j]|=1<<i}}return out}
function check(n){
 let edges=[];for(let i=1;i<n;i++)for(let j=i+1;j<n;j++)edges.push([i,j]);let cnt=0,profiles=0;
 for(let m=0;m<(1<<edges.length);m++){
  let a=Array(n).fill(0);a[0]=6;a[1]=a[2]=1;
  for(let i=0;i<edges.length;i++)if(m>>i&1){let [x,y]=edges[i];a[x]|=1<<y;a[y]|=1<<x}
  let ext=Array.from({length:n-3},(_,i)=>[i+3]),h=contract(a,[[0,1],[2],...ext]),j=contract(a,[[0,1,2],...ext]);
  for(let r=1;r<n;r++){
   let hr=r-1,jr=r<=2?0:r-2;
   for(let B=0;B<(1<<(n-3));B++){
    let g=[0,0,0,0],hh=[0,0,0,0],jj=[0,0,0,0];
    for(let s=0;s<8;s++)g[pop(s)]+=fail(a,r,(B<<3)|s);
    for(let s=0;s<4;s++)hh[pop(s)]+=fail(h,hr,(B<<2)|s);
    for(let s=0;s<2;s++)jj[pop(s)]+=fail(j,jr,(B<<1)|s);
    for(let z=0;z<=3;z++)assert(g[z]>=hh[z]+(z?jj[z-1]:0),JSON.stringify({n,m,r,B,z,g,hh,jj}));
    profiles++;
   }
  }cnt++;
 }
 return {n,cnt,profiles};
}
const rows=[check(3),check(4),check(5),check(6),check(7)];
assert.equal(rows.reduce((a,b)=>a+b.cnt,0),33866);
assert.equal(rows.reduce((a,b)=>a+b.profiles,0),3187764);
console.log("PASS",rows);
