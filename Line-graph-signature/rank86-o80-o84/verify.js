"use strict";

// Rank 86 O82/O84 cut profiles only. O80 is analytic.
// Bounded integer maximizers for the ordinary Nebesky formula. Each tuple is
// [ordinary order, ambient K-boundary]. No host graph/mark layout is generated.
const cyclicMin={2:14,3:13,4:12,5:11};
function canHaveX(parts,X){
 if(X===0)return true;
 const caps=parts.filter(p=>p.odd).map(p=>p.b);
 if(caps.reduce((a,b)=>a+Math.min(b,caps.length-1),0)<2*X)return false;
 const pairs=[];
 for(let i=0;i<caps.length;i++)for(let j=i+1;j<caps.length;j++)pairs.push([i,j]);
 function rec(i,left){
  if(left===0)return true;
  if(pairs.length-i<left)return false;
  const [a,b]=pairs[i];
  if(caps[a]&&caps[b]){
   caps[a]--;caps[b]--;
   const good=rec(i+1,left-1);
   caps[a]++;caps[b]++;
   if(good)return true;
  }
  return rec(i+1,left);
 }
 return rec(0,X);
}
function obstructions(O,t){
 const n=O-t, cutoff=6-t, out=[];
 function rec(parts,V,B,oMin,bMin){
  if(V===0){
   const p=parts.filter(z=>z.odd).length,F=(3*t+B)/2,X=parts.length+p-F;
   if(F>=t+3&&F%2===(t+1)%2&&X>=0&&canHaveX(parts,X))
    out.push([F,X,parts.map(z=>[z.o,z.b])]);
   return;
  }
  if(B+2*Math.floor(V/14)<cutoff)return;
  for(let o=oMin;o<=V;o++)for(let b=(o===oMin?bMin:2);b<=o+2;b++){
   if((o-b)%2)continue;
   const tree=o===b-2, odd=(1+(o-b)/2)%2;
   if(tree?o<=4:o<(cyclicMin[b]||6))continue;
   if(!odd&&b>3*t)continue; // even parts are unsplit components
   const next=B+2+2*odd-b;
   if(next+2*Math.floor((V-o)/14)<cutoff)continue;
   rec([...parts,{o,b,odd}],V-o,next,o,b);
  }
 }
 rec([],n,0,1,2);return out;
}
const strict={"15":5,"18":6,"19":6,"22":7,"26":8,"29":9,"30":9,"32":10,"33":10,"34":10,"36":11,"37":11,"38":11,"40":12,"41":12,"43":13,"44":13,"45":13,"47":14,"48":14,"49":14,"51":15,"52":15,"53":15,"54":16,"55":16,"56":16,"57":16,"58":17,"59":17,"60":17,"62":18,"63":18,"64":18,"65":19,"66":19,"67":19,"68":19,"69":20,"70":20,"71":20,"72":21,"73":21,"74":21,"75":21,"76":22,"77":22,"78":22,"79":23,"80":23,"81":23,"82":23,"83":24,"84":24,"85":24,"86":24,"87":25,"88":25,"89":25,"90":26,"91":26,"92":26,"93":26,"94":27,"95":27,"96":27,"97":27,"98":28,"99":28,"100":28,"101":29,"102":29,"103":29,"104":29,"105":30,"106":30,"107":30,"108":30,"109":31,"110":31,"111":31,"112":32,"113":32,"114":32,"115":32,"116":33,"117":33,"118":33,"119":33,"120":34,"121":34,"122":34,"123":34,"124":35,"125":35,"126":35,"127":36,"128":36,"129":36,"130":36,"131":37,"132":37,"133":37,"134":38,"135":38,"136":38,"137":38,"138":38,"139":38,"140":38};
function eligible(o,b){return b===2&&[14,18,22,26].includes(o)||b===3&&[15,19,23].includes(o);}
function robust(o,b){return o===6&&b===6 || b===4&&[12,16,20].includes(o) || (o===23||o===27)&&b===3 || b===2&&[30,34,38].includes(o);}

function macros(P,X,t,callback){
 const k=P.length, cap=P.map(([,b])=>b), degree=P.map(()=>0);
 const odd=P.map(([o,b])=>(1+(o-b)/2)%2===1), all=[],taken=[];
 for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)if(odd[i]&&odd[j])all.push([i,j]);
 const indices=P.map((_,i)=>i);
 function comps(edges){
  const lab=indices.slice();
  for(const [a,b] of edges){const f=lab[a],g=lab[b];for(const i of indices)if(lab[i]===g)lab[i]=f;}
  return lab;
 }
 function scan(i){
  if(taken.length===X){
   const lab=comps(taken),c=new Set(lab).size;
   if(t<=1&&c!==1)return;
   if(t>0&&[...new Set(lab)].some(x=>indices.reduce((a,i)=>a+(lab[i]===x?cap[i]-degree[i]:0),0)<2))return;
   if(indices.some(i=>P[i][0]===6&&P[i][1]===6&&t+degree[i]<6))return;
   callback(X-k+c,taken.slice());
   return;
  }
  if(all.length-i<X-taken.length)return;
  const [a,b]=all[i];scan(i+1);
  if(degree[a]<cap[a]&&degree[b]<cap[b]){taken.push([a,b]);degree[a]++;degree[b]++;scan(i+1);degree[a]--;degree[b]--;taken.pop();}
 }
 scan(0);
}



function isDeep(o,b){return eligible(o,b);}
function isRob(o,b){return robust(o,b);}
function score(P,E,rho){
  const D=P.map(([o,b])=>isDeep(o,b)),W=P.map(([o,b])=>isRob(o,b)),k=P.length;
  let best=-100;
  function sub(i,L){
   if(L.length===rho){
    const lab=P.map((_,i)=>i);
    for(let j=0;j<E.length;j++)if(!L.includes(j)){const [a,b]=E[j];if(lab[a]===lab[b])return;const p=lab[a],q=lab[b];for(let h=0;h<k;h++)if(lab[h]===q)lab[h]=p;}
    function assign(j,used,val){
     if(j===L.length){best=Math.max(best,val);return;}
     assign(j+1,used,val);
     for(const v of E[L[j]])if(W[v]&&!D[v]&&!(used>>v&1)) assign(j+1,used|1<<v,val+1);
    }
    assign(0,0,0);return;
   }
   if(E.length-i<rho-L.length)return;
   if(i>=E.length)return;
   sub(i+1,L);sub(i+1,[...L,i]);
  }
  sub(0,[]); return D.filter(Boolean).length+best-rho;
}

function grouped(P,E){
 const lab=P.map((_,i)=>i);
 for(const [a,b] of E){const p=lab[a],q=lab[b];for(let h=0;h<P.length;h++)if(lab[h]===q)lab[h]=p;}
 return [...new Set(lab)].map(x=>{
   const ids=lab.map((v,i)=>v===x?i:-1).filter(i=>i>=0), sum=ids.reduce(([o,b,L],i)=>[o+P[i][0],b+P[i][1],L+Math.ceil((1+(P[i][0]-P[i][1])/2)/2)-Number(eligible(...P[i]))], [0,0,0]);
   const m=E.filter(([a,b])=>lab[a]===x).length;
   sum[1]-=2*m;
   sum[2]+=m-ids.length+1; // Pay the group compression cycle rank.
   return sum;
 }).sort((a,b)=>a[0]-b[0]||a[1]-b[1]||a[2]-b[2]);
}
function pl(P,L,R){
 const bad=[];let N=0;
 function step(i,S,ell,A){
  if(i===P.length){if(!S){N++;if(ell>L)bad.push(A);}return;}
  const [o,b,cap]=P[i];
  for(let s=o%2;s<=Math.min(o,S);s+=2){
   if(i&&P[i-1].join()===P[i].join()&&s<A.at(-1)[0])continue;
   const n=(o+s)/2,m=(2*o+s-b)/2,a=4*n-m-1;
   if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
   const f=Math.min(cap,n-Math.max(Math.ceil((a+1)/4),Math.ceil(5*a/19),strict[a]||0,a===25&&n>=10?8:0));
   step(i+1,S-s,ell+f,[...A,[s,f,a]]);
  }
 }
 step(0,R,0,[]);return [N,bad];
}





const specs=[[82,[0,2,4,6,8,10,12,14]],[84,[1,3,5,7,9,11,13]]];
const rows=[],groups=[],residual=[];
for(const [O,ts] of specs)for(const t of ts){
 const R=85-O/2,L=(O/2+1-t)/2,raw=obstructions(O,t);
 let feasible=0,layouts=0,need=0,nGroups=0,nAlloc=0,nCyclic=0;
 for(const [F,X,P] of raw){
  if(P.some(([o,b])=>o===6&&b===6&&t+Math.min(P.length-1,X)<6))continue;
  let num=0;const family=new Map();
  macros(P,X,t,(rho,E)=>{
   num++;if(score(P,E,rho)>=(F-t-1)/2)return;need++;if(rho)nCyclic++;
   const G=grouped(P,E), key=JSON.stringify(G);
   if(!family.has(key))family.set(key,[G,E,rho]);
  });
  if(num){feasible++;layouts+=num;}
  for(const [G,E,rho] of family.values()){
   const [N,bad]=pl(G,L,R);nGroups++;nAlloc+=N;groups.push([O,t,F,X,P,E,G,N,bad.length]);
   for(const A of bad)residual.push([O,t,F,X,P,E,G,A,rho]);
  }
 }
 rows.push([O,t,raw.length,feasible,layouts,need,nGroups,nAlloc,nCyclic]);
}


const alternate=[];
for(const [O,t,F,X,P,E,G,A,rho] of residual){
 const L=(O/2+1-t)/2,R=85-O/2;
 if(A.reduce((sum,[s,loss])=>sum+loss,0)!==L+1)throw Error("not exactly a one-pair deficit");
 if(X===1&&rho===0){
  if(E.length!==1||!E[0].every(j=>robust(...P[j])))throw Error("unrepaired bridge port");
  const [N,bad]=pl(grouped(P,[]),L,R);
  if(bad.length)throw Error("unrepaired bridge no-OO allocation");
  alternate.push([O,t,P,E,N]);
 }
}
const wantRows=[[82,0,90,90,216,1,1,1,1],[82,2,941,861,48829,15,13,343,1],[82,4,2310,2232,235028,172,43,4954,11],[82,6,2428,2428,206734,600,55,13561,21],[82,8,765,765,25344,80,23,8985,0],[82,10,51,51,3860,21,3,706,0],[82,12,1,1,28,0,0,0,0],[82,14,0,0,0,0,0,0,0],[84,1,495,344,11668,0,0,0,0],[84,3,2064,2024,224340,30,20,1665,0],[84,5,3616,3492,468778,174,51,12130,0],[84,7,2546,2546,160581,268,46,23533,0],[84,9,730,730,9970,13,13,8595,0],[84,11,82,82,836,2,2,662,0],[84,13,3,3,3,0,0,0,0]];
const wantResidual=[[82,0,3,9,[[13,5],[13,5],[14,2],[14,2],[14,2],[14,2]],[[0,1],[0,2],[0,3],[0,4],[0,5],[1,2],[1,3],[1,4],[1,5]],[[82,0,22]],[[44,22,147]],4],[82,2,5,7,[[12,4],[13,5],[13,5],[14,2],[14,2],[14,2]],[[1,2],[1,3],[1,4],[1,5],[2,3],[2,4],[2,5]],[[12,4,3],[68,2,18]],[[10,3,28],[34,18,119]],3],[82,2,5,1,[[12,4],[30,2],[38,2]],[[1,2]],[[12,4,3],[68,2,18]],[[10,3,28],[34,18,119]],0],[82,2,5,1,[[12,4],[34,2],[34,2]],[[1,2]],[[12,4,3],[68,2,18]],[[10,3,28],[34,18,119]],0],[82,2,5,1,[[12,4],[34,2],[34,2]],[[0,2]],[[34,2,9],[46,4,12]],[[18,9,61],[26,12,86]],0],[82,2,5,0,[[16,2],[30,2],[34,2]],[],[[16,2,4],[30,2,8],[34,2,9]],[[8,4,28],[18,8,57],[18,9,61]],0],[82,2,5,1,[[16,4],[30,2],[34,2]],[[0,1]],[[34,2,9],[46,4,12]],[[18,9,61],[26,12,86]],0],[82,2,5,1,[[20,4],[30,2],[30,2]],[[1,2]],[[20,4,5],[60,2,16]],[[12,5,39],[32,16,108]],0]];
const wantAlternate=[[82,2,[[12,4],[30,2],[38,2]],[[1,2]],93],[82,2,[[12,4],[34,2],[34,2]],[[1,2]],50],[82,2,[[12,4],[34,2],[34,2]],[[0,2]],50],[82,2,[[16,4],[30,2],[34,2]],[[0,1]],128],[82,2,[[20,4],[30,2],[30,2]],[[1,2]],74]];
if(JSON.stringify(rows)!==JSON.stringify(wantRows)||JSON.stringify(residual)!==JSON.stringify(wantResidual)||
 JSON.stringify(alternate)!==JSON.stringify(wantAlternate)||
 groups.length!==270||groups.reduce((n,g)=>n+g[7],0)!==75135)throw Error("unexpected replay");
for(const [label,seq] of [["row",rows],["group",groups],["residual",residual],["separate",alternate]])
 for(const x of seq)console.log(label,JSON.stringify(x));
