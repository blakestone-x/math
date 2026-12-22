// Exact BigInt checker for the k>=4 isolated partition construction.
"use strict";
function verify(k) {
 const pairs=[];
 for(let a=0;a<k;a++)for(let b=a+1;b<k;b++)pairs.push([a,b]);
 const N=pairs.length,D=(k-1)*(k-2)/2,d=BigInt(D),A=100n*d;
 const idx=Array.from({length:k},()=>Array(k).fill(-1));
 for(let e=0;e<N;e++){const[a,b]=pairs[e];idx[a][b]=idx[b][a]=e;}
 const get=(p,a,b)=>(a<b?1n:-1n)*p[idx[a][b]];
 function set(p,a,b,x){p[idx[a][b]]=(a<b?1n:-1n)*x;}
 function require(ok,msg){if(!ok)throw new Error(msg);}
 const free=[], classes=[];
 for(let i=0;i<k;i++){
   const others=Array.from({length:k},(_,a)=>a).filter(a=>a!==i), arc=new Set();
   for(let h=0;h<others.length;h++)arc.add(others[h]+","+others[(h+1)%others.length]);
   free[i]=pairs.filter(([a,b])=>a!==i&&b!==i).map(([a,b])=>arc.has(b+","+a)?[b,a]:[a,b]);
   require(free[i].length===D,"D");
   for(let a of others){require(free[i].some(([u,v])=>u===a)&&free[i].some(([u,v])=>v===a),"opponent tournament");}
   classes[i]=[];
   for(let h=0;h<=D;h++){
     const p=Array(N).fill(0n);
     for(let j of others)set(p,i,j,1n);
     free[i].forEach(([u,v],e)=>set(p,u,v,h===0?A:-(A+50n)+(e===h-1?50n*d:0n)));
     classes[i].push(p);
   }
 }
 // Exact pairwise disjointness: all vertices have fixed antisymmetric incident coordinates.
 for(let i=0;i<k;i++)for(let j=0;j<k;j++)if(i!==j){
   require(classes[i].every(p=>get(p,i,j)===1n),"class separation");
 }
 require(new Set(classes.flat().map(p=>p.join(","))).size===k*(D+1),"distinct vertices");
 // Verify relint via rational barycentric coefficients with common denominator W.
 function checkInterior(i,X,den){
   for(let j=0;j<k;j++)if(i!==j)require(get(X,i,j)===den,"incident coordinate");
   const xs=free[i].map(([a,b])=>get(X,a,b));
   require(xs.every(x=>-10n*den<=x&&x<=10n*den),"inner cube");
   const S=xs.reduce((a,b)=>a+b,0n),K=100n*d*d*den,W=2n*d*K;
   const coeff=[d*(K+S),...xs.map(x=>K-S+4n*d*(d*x-S))];
   require(coeff.every(c=>c>0n),"strict barycentric");
   require(coeff.reduce((a,b)=>a+b,0n)===W,"barycentric sum");
   for(let v=0;v<N;v++){
     const total=coeff.reduce((s,c,h)=>s+c*classes[i][h][v],0n);
     require(total*den===W*X[v],"barycentric identity");
   }
 }
 let moves=0;
 for(let i=0;i<k;i++)for(let p of classes[i])for(let j=0;j<k;j++)if(j!==i){
   const m=Array.from({length:k},(_,a)=>a).find(a=>a!==i&&a!==j&&get(p,j,a)<0n);
   require(m!==undefined,"opponent loss");
   const s=-get(p,j,m),H=s+1n,den=H-2n;
   require(H>2n,"t lies (0,1)");
   const Q=Array(N).fill(0n);
   for(let v=0;v<k;v++)if(v!==j)set(Q,j,v,den);
   for(let v=0;v<k;v++)if(v!==j&&v!==m)set(Q,m,v,H-2n*get(p,m,v));
   const R=p.map((x,v)=>2n*x+Q[v]);
   checkInterior(j,Q,den);
   checkInterior(m,R,H);
   // R/H = (2/H)p + ((H-2)/H)(Q/(H-2)) by exact definition.
   moves++;
 }
 require(moves===k*(D+1)*(k-1),"move count");
 return {k,N,D,points:k*(D+1),moves,classes:classes.map(P=>P.map(p=>p.map(Number)))};
}
for(let k=4;k<=9;k++){const v=verify(k);console.log("PASS",k,v.N,v.D,v.points,v.moves);}
