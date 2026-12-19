"use strict";
function countFiber(p,h,w){
 const hits=[], now=[];
 function dfs(i,H,W){
   if(i===1){
     let x=W/p[1];if(Number.isInteger(x)&&x>=0&&x<=H){now[0]=H-x;now[1]=x;hits.push([...now]);}
     return;
   }
   const hi=Math.min(H,Math.floor(W/p[i]));
   const lo=Math.max(0,Math.ceil((W-p[i-1]*H)/(p[i]-p[i-1])));
   for(let x=lo;x<=hi;x++){now[i]=x;dfs(i-1,H-x,W-p[i]*x);}
 }
 dfs(p.length-1,h,w);return hits;
}
const check=(p,H,W)=>{const q=countFiber(p,H,W);if(q.length!==2||q[0].some((x,i)=>x*q[1][i]))throw Error(JSON.stringify({p,H,W,q}));};
let cusp=0, degree=0,state=671351;
const R=()=>{state=(Math.imul(1664525,state)+1013904223)>>>0;return state/2**32;};
for(let d=3;d<=6;d++)for(let b of [1000000000039,2000000000009,3000000000017])for(let a of [40,45,60,80]){
 const high=Array.from({length:d-3},(_,i)=>Math.round(b*(.91+.02*i+.01*R())));
 const other=high.reduce((x,y)=>x+y,0),h=Math.round(a/4+7/8+other/b),p1=Math.ceil((b*h-other-.89*b)/a),p3=b*h-other-a*p1;
 const p=[0,p1,b-p1,p3,...high,b];
 if(p1*100<24*b||p1*100>26*b||p3*100<86*b||p3*100>89*b)continue;
 for(let n=Math.ceil(-a/2-a/100);n<=-a/2+a/100;n++){
   const z=[a+n,n,1,...high.map(()=>1)],right=-z.reduce((r,x,i)=>r+p[i+1]*x,0)/b;
   if(!Number.isInteger(right))throw Error("integer endpoint");
   const u=[-right-z.reduce((r,x)=>r+x,0),...z,right],H=u.reduce((r,x)=>r+Math.max(x,0),0),W=u.reduce((r,x,i)=>r+p[i]*Math.max(x,0),0);
   check(p,H,W);cusp++;
 }
}
for(let d=3;d<=8;d++)for(let b=d+2;b<=42;b++){
 const k=d-1,p=[0,1,...Array.from({length:k+1},(_,j)=>b-k+j)];
 for(let U=0;U<=Math.floor((b-k-1)/k);U++){
   const H=b-k-(k-1)*U;
   check(p,H,(b-k)*(U+1));degree++;
 }
}
console.log({cusp,degree});