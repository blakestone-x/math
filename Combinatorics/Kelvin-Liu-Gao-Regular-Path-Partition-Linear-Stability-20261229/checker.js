"use strict";
const assert=(b,msg)=>{if(!b)throw Error(msg||"failed")};
const pop=a=>{let n=0;for(;a;a&=a-1)n++;return n};
let counts={graphs:0,steps:0,rotations:0,reachableForests:0,slackIdentities:0,goodT1:0,goodT2:0,chargedHigh:0,low:0,stability:0};
function assess(n,edges,target=null){
 const d=Array(n).fill(0);for(const [u,v] of edges){d[u]++;d[v]++}
 if(!d.every(x=>x===d[0])||d[0]<2)return;
 const Dg=d[0],M=edges.length,ALL=(1<<M)-1,ALLV=(1<<n)-1;
 const G=Array.from({length:n},()=>[]);edges.forEach(([u,v],i)=>{G[u].push([v,i]);G[v].push([u,i])});
 const nb=G.map(a=>a.reduce((s,[v])=>s|(1<<v),0));
 const degY=(v,Y)=>pop(nb[v]&Y);
 function forest(mask){
  const par=Array.from({length:n},(_,i)=>i),deg=Array(n).fill(0),N=Array(n).fill(0);
  function root(x){while(par[x]!==x)x=par[x];return x}
  for(let e=0;e<M;e++)if(mask>>e&1){let [u,v]=edges[e];if(++deg[u]>2||++deg[v]>2||root(u)===root(v))return null;par[root(u)]=root(v);N[u]|=1<<v;N[v]|=1<<u}
  return {deg,N,root}
 }
 let best=-1,F=0;
 for(let mask=0;mask<=ALL;mask++){let k=pop(mask);if(k>best&&(target===null||k===target)&&forest(mask)){best=k;F=mask;if(target!==null)break}}
 const mu=n-best, deficit=n-(Dg+1)*mu;
 assert(deficit>=0);
 let un=ALLV,Q=0;
 while(un){let a=un&-un,S=0;while(a){let b=a&-a;a^=b;if(S&b)continue;S|=b;let v=31-Math.clz32(b);a|=nb[v]&~S}if(pop(S)===Dg+1)Q++;un&=~S}
 assert(n-(Dg+1)*Q<=(Dg+1)**3*deficit);counts.stability++;counts.graphs++;
 function reach(F,X){
  let C=0;const states=[F],seen=new Set(states);
  for(let i=0;i<states.length;i++){
   let mask=states[i],f=forest(mask);assert(f);
   for(let x=0;x<n;x++)if(2-f.deg[x]>X[x]){
    C|=1<<x;
    for(const [u,add] of G[x])if(!(mask>>add&1))for(const [y,del] of G[u])if(mask>>del&1){
     const f2=forest(mask^(1<<del));assert(f2);
     if(f2.root(u)===f2.root(x))continue;
     let k=(mask^(1<<del))|(1<<add);counts.rotations++;
     if(!seen.has(k)){let ff=forest(k);assert(ff&&ff.deg.every((dg,v)=>2-dg>=X[v]));seen.add(k);states.push(k)}
    }
   }
  }
  counts.reachableForests+=states.length;return {C,states}
 }
 const vlist=mask=>Array.from({length:n},(_,i)=>i).filter(i=>mask>>i&1);
 const phi2=(mask,A,B)=>{let ans=0;for(let e=0;e<M;e++){let [u,v]=edges[e];if(((A>>u&1)&&(B>>v&1))||((A>>v&1)&&(B>>u&1)))ans+=(mask>>e&1?Dg:0)-2}return ans};
 const eF=(mask,A,B)=>{let ans=0;for(let e=0;e<M;e++){let [u,v]=edges[e];if((mask>>e&1)&&(((A>>u&1)&&(B>>v&1))||((A>>v&1)&&(B>>u&1))))ans++}return ans};
 let X=Array(n).fill(0),ell=2*mu,reach0=reach(F,X),C=reach0.C;
 let Y=C;for(let b of vlist(ALLV^C))if(pop(forest(F).N[b]&C)===1)Y|=1<<b;
 let c=0,charged=0,E2total=0;
 while(ell){
  counts.steps++;
  const a=Math.max(...vlist(C).map(v=>degY(v,Y)));let v=vlist(C).find(v=>degY(v,Y)===a),N=nb[v]|(1<<v),t=0,H=-1;
  for(let mask of reach0.states){let f=forest(mask);if(2-f.deg[v]<=X[v])continue;let free=vlist(N).reduce((z,u)=>z+2-f.deg[u]-X[u],0);if(free>t){t=free;H=mask}}
  assert(t===1||t===2);
  let Xp=X.slice(),hf=forest(H);for(let u of vlist(N))Xp[u]=2-hf.deg[u];
  let rp=reach(H,Xp),Cp=rp.C,Sp=C&~Cp,m=pop(Sp),Z=Y&~C,Yp=Cp;
  for(let b of vlist(Y&~Cp))if(pop(hf.N[b]&Cp)===1)Yp|=1<<b;
  let ep=ell-t,ap=Cp?Math.max(...vlist(Cp).map(u=>degY(u,Yp))):0;
  assert(!(Cp&~C)&&!(Cp&N)&&ap<=a&&!(Yp&~Y));
  let s2=2*pop(C)-Dg*ell,sp2=2*pop(Cp)-Dg*ep;
  let E2=Dg*(2*m-t*(a+1)-eF(H,Sp,ALLV^Y))+2*vlist(Sp).reduce((z,u)=>z+a-degY(u,Y),0);
  let J2=phi2(H,Cp,Y&~Yp),psi2=a*s2-phi2(F,C,ALLV^Y)-Dg*ell,psip2=ap*sp2-phi2(H,Cp,ALLV^Yp)-Dg*ep;
  assert(s2>=ell&&sp2>=ep&&E2>=0&&J2>=0&&psi2>=0&&psip2>=0);
  assert(psi2-psip2===(a-ap)*sp2+E2+J2);counts.slackIdentities++;
  if(a===Dg){
   if(E2+J2){charged++;counts.chargedHigh++;assert(E2+J2>=2);assert(4*m<=2*t*(Dg+1)+E2);E2total+=E2}
   else if(t===1){counts.goodT1++;assert(2*m===Dg+1&&pop(Yp&~Cp)<=pop(Z)-1)}
   else {counts.goodT2++;c++;assert(m===Dg+1);for(let u of vlist(Sp))assert((nb[u]|(1<<u))===Sp);assert(pop(Yp&~Cp)<=pop(Z))}
  }else{counts.low++;assert(ell<=2*Dg*deficit)}
  X=Xp;F=H;C=Cp;Y=Yp;ell=ep;reach0=rp;
 }
 assert(c<=Q&&charged<=Dg*deficit&&E2total<=2*Dg*deficit)
}
// Every labeled regular graph through six vertices (degree>=2).
for(let n=3;n<=6;n++){
 const ed=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)ed.push([i,j]);
 for(let m=0;m<(1<<ed.length);m++)assess(n,ed.filter((_,i)=>m>>i&1));
}
// Reproducible cyclic and switched regular graphs through eight vertices.
let seed=831,rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n};
for(let n=7;n<=8;n++)for(let d=2;d<=4;d++)if(n*d%2===0){
 let ed=[],key=(u,v)=>Math.min(u,v)*n+Math.max(u,v);
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(Math.min(j-i,n-(j-i))<=Math.floor(d/2)||(d%2&&j-i===n/2))ed.push([i,j]);
 for(let trial=0;trial<20;trial++){
  assess(n,ed);
  for(let k=0;k<5;k++){let i=rand(ed.length),j=rand(ed.length);if(i===j)continue;let [a,b]=ed[i],[c,d]=ed[j];if(new Set([a,b,c,d]).size!==4)continue;
   let A=key(a,c),B=key(b,d),keys=new Set(ed.map(([u,v])=>key(u,v)));if(keys.has(A)||keys.has(B))continue;ed[i]=[a,c];ed[j]=[b,d]}
 }
}
// Three five-vertex lobes (subdivide one edge of K4), joined at one
// degree-three center; a Hamilton path cannot visit three lobes, and
// each lobe has a spanning path ending at its port, hence mu=2.
const bridge=[];
for(let z=0;z<3;z++){let a=1+5*z;for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)if(i!==0||j!==1)bridge.push([a+i,a+j]);bridge.push([a,a+4],[a+1,a+4],[0,a+4])}
assess(16,bridge,14);
console.log(counts);
