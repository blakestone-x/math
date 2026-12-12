"use strict";

// Rank 90 O86/O88 abstract cut profiles only. O84 is analytic.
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
const strict={"15":5,"18":6,"19":6,"22":7,"26":8,"29":9,"30":9,"32":10,"33":10,"34":10,"36":11,"37":11,"38":11,"40":12,"41":12,"43":13,"44":13,"45":13,"47":14,"48":14,"49":14,"51":15,"52":15,"53":15,"54":16,"55":16,"56":16,"57":16,"58":17,"59":17,"60":17,"61":18,"62":18,"63":18,"64":18,"65":19,"66":19,"67":19,"68":19,"69":20,"70":20,"71":20,"72":21,"73":21,"74":21,"75":21,"76":22,"77":22,"78":22,"79":23,"80":23,"81":23,"82":23,"83":24,"84":24,"85":24,"86":25,"87":25,"88":25,"89":25,"90":26,"91":26,"92":26,"93":26,"94":27,"95":27,"96":27,"97":28,"98":28,"99":28,"100":28,"101":29,"102":29,"103":29,"104":29,"105":30,"106":30,"107":30,"108":31,"109":31,"110":31,"111":31,"112":32,"113":32,"114":32,"115":32,"116":33,"117":33,"118":33,"119":34,"120":34,"121":34,"122":34,"123":35,"124":35,"125":35,"126":35,"127":36,"128":36,"129":36,"130":36,"131":37,"132":37,"133":37,"134":38,"135":38,"136":38,"137":38,"138":38,"139":38,"140":38};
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







const specs=[[86,[0,2,4,6,8,10,12,14]],[88,[1,3,5,7,9,11,13,15]]];
const rows=[],groups=[],residual=[];
for(const [O,ts] of specs)for(const t of ts){
 const R=89-O/2,L=(O/2+1-t)/2,raw=obstructions(O,t);
 let feasible=0,layouts=0,need=0,nGroups=0,nAlloc=0,nCyclic=0;
 for(const [F,X,P] of raw){
  if(P.some(([o,b])=>o===6&&b===6&&t+Math.min(P.length-1,X)<6))continue;
  let num=0;const family=new Map();
  macros(P,X,t,(rho,E)=>{
   num++;const d=(F-t-1)/2,e=P.filter(p=>eligible(...p)).length;if(e-rho>=d||e>=d&&score(P,E,rho)>=d)return;need++;if(rho)nCyclic++;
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


function h13(P,E,rho){
 const count=P.filter(p=>eligible(...p)).length;
 if(!rho||count!==rho)return false;
 return P.some(([o,b],i)=>{
  if(o!==13||b!==5)return false;
  let seen=0;
  for(let j=0;j<E.length;j++){
   const [a,b]=E[j];if(a!==i&&b!==i)continue;
   const net=new Set([a]);let n=-1;
   while(n!==net.size){n=net.size;E.forEach(([v,w],k)=>{if(k!==j){if(net.has(v))net.add(w);if(net.has(w))net.add(v);}});}
   if(net.has(b))seen++;
  }
  return seen>=3;
 });
}
const repairs=[],alternate=[];
for(const row of residual){
 const [O,t,F,X,P,E,G,A,rho]=row,L=(O/2+1-t)/2,R=89-O/2;
 if(A.reduce((z,[s,c])=>z+c,0)!==L+1||(F-t-1)/2!==1)throw Error("unexpected saving demand");
 let tag;
 if(h13(P,E,rho))tag="hub13";
 else if(!E.length&&G.some(([o,b],i)=>o===30&&b===2&&A[i][0]===18))tag="30-cactus";
 else{
  if(E.some(edge=>edge.some(i=>!robust(...P[i])&&P[i].join()!=="42,2")))throw Error("unrepaired macro flex");
  if(rho&&(rho!==1||E.length!==3))throw Error("not a triangle");
  if(!E.length)throw Error("unrepaired split");
  tag=rho?"triangle":"forest-OO";
  const [N,bad]=pl(grouped(P,[]),L,R);
  if(bad.length)throw Error(JSON.stringify(["unrepaired separate ledger",row,bad]));
  alternate.push([O,t,P,E,N,tag]);
 }
 repairs.push([...row,tag]);
}
const wantRows=[[86,0,145,145,503,2,2,2,2],[86,2,1566,1421,135757,48,30,769,9],[86,4,4051,3951,785957,357,102,13276,25],[86,6,4937,4937,1075091,1211,138,45858,43],[86,8,2144,2144,177867,1493,67,37723,35],[86,10,236,236,12099,43,10,5382,0],[86,12,10,10,226,0,0,0,0],[86,14,0,0,0,0,0,0,0],[88,1,807,557,30372,3,1,1,0],[88,3,3483,3411,700047,88,49,3515,0],[88,5,6641,6474,1653526,409,135,37694,0],[88,7,5519,5519,979873,654,120,81878,0],[88,9,1881,1881,95230,463,43,38427,0],[88,11,279,279,3732,6,6,5008,0],[88,13,21,21,21,0,0,0,0],[88,15,0,0,0,0,0,0,0]],wantResidual=[[86,0,3,9,[[13,5],[13,5],[14,2],[14,2],[14,2],[18,2]],[[0,1],[0,2],[0,3],[0,4],[0,5],[1,2],[1,3],[1,4],[1,5]],[[86,0,23]],[[46,23,154]],4,"hub13"],[86,0,3,9,[[13,5],[14,2],[14,2],[14,2],[14,2],[17,5]],[[0,1],[0,2],[0,3],[0,4],[0,5],[1,5],[2,5],[3,5],[4,5]],[[86,0,23]],[[46,23,154]],4,"hub13"],[86,2,5,3,[[12,4],[12,4],[30,2],[30,2]],[[1,2],[1,3],[2,3]],[[12,4,3],[72,2,20]],[[2,2,16],[44,20,138]],1,"triangle"],[86,2,5,3,[[12,4],[12,4],[30,2],[30,2]],[[1,2],[1,3],[2,3]],[[12,4,3],[72,2,20]],[[10,3,28],[36,19,126]],1,"triangle"],[86,2,5,3,[[12,4],[12,4],[30,2],[30,2]],[[0,3],[1,2],[2,3]],[[84,6,22]],[[46,22,155]],0,"forest-OO"],[86,2,5,3,[[12,4],[12,4],[30,2],[30,2]],[[0,1],[0,3],[1,3]],[[30,2,8],[54,4,15]],[[6,7,39],[40,15,115]],1,"triangle"],[86,2,5,7,[[12,4],[13,5],[13,5],[14,2],[14,2],[18,2]],[[1,2],[1,3],[1,4],[1,5],[2,3],[2,4],[2,5]],[[12,4,3],[72,2,19]],[[10,3,28],[36,19,126]],3,"hub13"],[86,2,5,7,[[12,4],[13,5],[14,2],[14,2],[14,2],[17,5]],[[1,2],[1,3],[1,4],[1,5],[2,5],[3,5],[4,5]],[[12,4,3],[72,2,19]],[[10,3,28],[36,19,126]],3,"hub13"],[86,2,5,5,[[12,4],[13,5],[14,2],[14,2],[31,3]],[[1,2],[1,3],[1,4],[2,4],[3,4]],[[12,4,3],[72,2,19]],[[10,3,28],[36,19,126]],2,"hub13"],[86,2,5,1,[[12,4],[30,2],[42,2]],[[1,2]],[[12,4,3],[72,2,19]],[[10,3,28],[36,19,126]],0,"forest-OO"],[86,2,5,1,[[12,4],[34,2],[38,2]],[[1,2]],[[12,4,3],[72,2,19]],[[10,3,28],[36,19,126]],0,"forest-OO"],[86,2,5,0,[[16,2],[30,2],[38,2]],[],[[16,2,4],[30,2,8],[38,2,10]],[[8,4,28],[18,8,57],[20,10,68]],0,"30-cactus"],[86,2,5,1,[[20,4],[30,2],[34,2]],[[1,2]],[[20,4,5],[64,2,17]],[[12,5,39],[34,17,115]],0,"forest-OO"],[86,2,5,0,[[24,2],[30,2],[30,2]],[],[[24,2,6],[30,2,8],[30,2,8]],[[10,6,39],[18,8,57],[18,8,57]],0,"30-cactus"],[86,2,5,1,[[27,3],[27,3],[30,2]],[[1,2]],[[27,3,7],[57,3,15]],[[15,7,50],[31,15,104]],0,"forest-OO"],[88,1,4,2,[[27,3],[30,2],[30,2]],[[0,2],[1,2]],[[87,3,23]],[[45,23,155]],0,"forest-OO"]],wantAlternate=[[86,2,[[12,4],[12,4],[30,2],[30,2]],[[1,2],[1,3],[2,3]],149,"triangle"],[86,2,[[12,4],[12,4],[30,2],[30,2]],[[1,2],[1,3],[2,3]],149,"triangle"],[86,2,[[12,4],[12,4],[30,2],[30,2]],[[0,3],[1,2],[2,3]],149,"forest-OO"],[86,2,[[12,4],[12,4],[30,2],[30,2]],[[0,1],[0,3],[1,3]],149,"triangle"],[86,2,[[12,4],[30,2],[42,2]],[[1,2]],95,"forest-OO"],[86,2,[[12,4],[34,2],[38,2]],[[1,2]],102,"forest-OO"],[86,2,[[20,4],[30,2],[34,2]],[[1,2]],152,"forest-OO"],[86,2,[[27,3],[27,3],[30,2]],[[1,2]],83,"forest-OO"],[88,1,[[27,3],[30,2],[30,2]],[[0,2],[1,2]],91,"forest-OO"]];
if(JSON.stringify(rows)!==JSON.stringify(wantRows)||JSON.stringify(repairs)!==JSON.stringify(wantResidual)||
 JSON.stringify(alternate)!==JSON.stringify(wantAlternate)||groups.length!==703||
 groups.reduce((n,g)=>n+g[7],0)!==269533)throw Error("unexpected rank90 low replay");
for(const [label,seq] of [["row",rows],["group",groups.map(g=>[...g.slice(0,5),...g.slice(6,9)])],["residual",repairs],["separate",alternate]])
 for(const x of seq)console.log(label,JSON.stringify(x));
