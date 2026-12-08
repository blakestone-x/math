"use strict";
const assert=require("node:assert/strict");
const pc=x=>{let c=0;for(;x;x&=x-1)c++;return c;};
function profile(B,n,E){
 const d=Array(n).fill(0);for(const [u,v] of E){d[u]|=1<<v;d[v]|=1<<u;}
 const S=Array.from({length:1<<B},()=>new Map),seen=new Uint8Array(1<<n),C=B*(B-1)/2,pm=(1<<B)-1;
 function go(f,u){
  if(f){const x=f&-f,i=31-Math.clz32(x);f^=x;go(f,u);
    for(let t=f&d[i];t;t&=t-1){const y=t&-t;go(f^y,u|x|y);}
    return;}
  if(seen[u])return;seen[u]=1;
  const k=pc(u)/2,pms=u&pm,bound=pm&~u;
  for(let ex=bound;;ex=(ex-1)&bound){
   const sel=ex|u,p=Array.from({length:n},(_,i)=>i);
   function rt(v){return p[v]===v?v:rt(p[v]);}
   let forest=true;
   for(let[a,b]of E)if((sel>>a&1)&&(sel>>b&1)){let x=rt(a),y=rt(b);if(x===y){forest=false;break;}p[x]=y;}
   if(forest){
    let key=pms<<C,i=0;
    for(let a=0;a<B;a++)for(let b=a+1;b<B;b++){
     if((sel>>a&1)&&(sel>>b&1)&&rt(a)===rt(b))key|=1<<i;i++;
    }
    S[ex].set(key,Math.max(S[ex].get(key)??-1,k));
   }
   if(ex===0)break;
  }
 }
 go((1<<n)-1,0);return S.map(m=>[...m]);
}
function gains(A,N){
 for(let ex=0;ex<A.length;ex++)for(const[a,x]of A[ex])if(!N[ex].some(([b,y])=>(b&~a)===0&&y>=x+1))return false;
 return true;
}
function decor(B,E,n,v){
 let F=[];
 for(let i=0;i<E.length;i++){let[a,b]=E[i];for(let j=0;j<v[i];j++){F.push([a,n]);a=n++;}F.push([a,b]);}
 return profile(B,n,F);
}
function parts(n,k,p,f){
 if(k===1){f([...p,n]);return;}
 for(let j=0;j<=n;j++)parts(n-j,k-1,[...p,j],f);
}
const trees=new Map;
function tree(q){
 if(trees.has(q))return trees.get(q);
 const out=[];
 for(let x=0;x<5;x++){
   let rem=[0,1,2,3,4].filter(i=>i!==x),a=rem.shift();
   for(let b of rem){
     const E=[[5,6],[6,7],[x,6],[a,5],[b,5],...rem.filter(i=>i!==b).map(i=>[i,7])];
     parts(q,E.length,[],v=>out.push(decor(5,E,8,v)));
   }
 }
 trees.set(q,out);return out;
}

const E=[[5,6],[6,7],[7,8],[8,9],[9,5],[5,0],[6,1],[7,2],[8,3],[9,4]], cases=[];
for(let mask=0;mask<32;mask++){
 const s=pc(mask);
 const N=decor(5,E,10,Array.from({length:10},(_,i)=>mask>>i&1));
 let pass=0;
 for(let r of[14,15]){
  const q=s+r-15;if(q<0)continue;
  if(tree(q).some(T=>gains(T,N))){pass=r;break;}
 }
 cases.push({mask,pass});
}
console.log({tested:cases.length,rank14:cases.filter(x=>x.pass===14).length,rank15:cases.filter(x=>x.pass===15).length,fail:cases.filter(x=>!x.pass)});

assert.deepEqual(cases.filter(c=>!c.pass).map(c=>c.mask),[0,1,2,4,8,16]);
