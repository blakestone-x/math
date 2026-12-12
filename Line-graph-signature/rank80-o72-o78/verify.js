"use strict";

// Rank 80 O76/O78 cut profiles only. O72/O74 are analytic.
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
const strict={"15":5,"18":6,"19":6,"22":7,"26":8,"29":9,"30":9,"33":10,"34":10,"36":11,"37":11,"38":11,"40":12,"41":12,"44":13,"45":13,"47":14,"48":14,"49":14,"51":15,"52":15,"53":15,"54":16,"55":16,"56":16,"57":16,"58":17,"59":17,"60":17,"62":18,"63":18,"64":18,"66":19,"67":19,"68":19,"69":20,"70":20,"71":20,"72":20,"73":21,"74":21,"75":21,"76":22,"77":22,"78":22,"79":22,"80":23,"81":23,"82":23,"83":23,"84":24,"85":24,"86":24,"87":25,"88":25,"89":25,"90":25,"91":26,"92":26,"93":26,"94":26,"95":27,"96":27,"97":27,"98":28,"99":28,"100":28,"101":28,"102":29,"103":29,"104":29,"105":29,"106":30,"107":30,"108":30,"109":31,"110":31,"111":31,"112":31,"113":32,"114":32,"115":32,"116":32,"117":33,"118":33,"119":33,"120":34,"121":34,"122":34,"123":34,"124":35,"125":35,"126":35,"127":36,"128":36,"129":36,"130":36,"131":37,"132":37,"133":37,"134":38,"135":38,"136":38,"137":38,"138":38,"139":38,"140":38};
function eligible(o,b){return b===2&&[14,18,22,26].includes(o)||b===3&&[15,19].includes(o);}
function robust(o,b){return o===6&&b===6 || b===4&&[12,16,20].includes(o) || o===23&&b===3 || b===2&&[30,34].includes(o);}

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
   sum[1]-=2*E.filter(([a,b])=>lab[a]===x).length;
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


const specs=[[76,[1,3,5,7,9,11,13]],[78,[0,2,4,6,8,10,12]]];
const rows=[],groups=[],residual=[],specials=[];
for(const [O,ts] of specs)for(const t of ts){
 const R=79-O/2,L=(O/2+1-t)/2,raw=obstructions(O,t);
 let feasible=0,layouts=0,need=0,nGroups=0,nAlloc=0,nTri=0;
 for(const [F,X,P] of raw){
  // A bare six-cycle part needs six distinct ordinary exterior neighbors.
  if(P.some(([o,b])=>o===6&&b===6&&t+Math.min(P.length-1,X)<6))continue;
  let num=0;const family=new Map();
  macros(P,X,t,(rho,E)=>{
   num++;const d=(F-t-1)/2;
   if(score(P,E,rho)>=d)return;
   need++;
   if(rho){
    if(O!==78||t!==6||F!==9||X!==3||rho!==1||P.length!==6||P.some(([o,b])=>o!==12||b!==4))
     throw Error(JSON.stringify(["uncovered cyclic macro",O,t,F,X,P,E]));
    nTri++;return;
   }
   const G=grouped(P,E), key=JSON.stringify(G);
   if(!family.has(key))family.set(key,[G,E]);
  });
  if(num){feasible++;layouts+=num;}
  for(const [G,E] of family.values()){
   const [N,bad]=pl(G,L,R);nGroups++;nAlloc+=N;
   groups.push([O,t,F,X,P,E,G,N,bad.length]);
   for(const A of bad){
    const support=G.some(([o,b],i)=>o===23&&b===3&&A[i][0]<=13);
    const bridge=O===78&&t===2&&JSON.stringify(P)==="[[16,4],[30,2],[30,2]]"&&JSON.stringify(E)==="[[1,2]]";
    if(!support&&!bridge)throw Error(JSON.stringify(["uncertified grouping",O,t,P,E,G,A]));
    if(A.reduce((sum,[s,loss])=>sum+loss,0)!==L+1)throw Error("wrong residual deficit");
    residual.push([O,t,P,E,G,A,support?"deep23":"30-bridge"]);
    if(bridge){const [n,rem]=pl(grouped(P,[]),L,R);if(rem.length)throw Error("bridge no-OO packing");specials.push(["30-bridge",n]);}
   }
  }
 }
 if(nTri){
  const P=Array.from({length:6},()=>[12,4]),[n,bad]=pl(grouped(P,[]),L,R);
  if(bad.length)throw Error("triangle no-OO packing");
  specials.push(["12-triangle",n,nTri]);
 }
 rows.push([O,t,raw.length,feasible,layouts,need,nGroups,nAlloc,nTri]);
}

const wantRows=[[76,1,180,127,1885,0,0,0,0],[76,3,689,673,23190,8,8,678,0],[76,5,965,902,30099,56,15,2587,0],[76,7,481,481,5033,7,7,2121,0],[76,9,80,80,498,2,2,292,0],[76,11,3,3,3,0,0,0,0],[76,13,0,0,0,0,0,0,0],[78,0,54,54,99,0,0,0,0],[78,2,560,518,17879,10,8,157,0],[78,4,1282,1222,74834,40,26,2714,0],[78,6,1124,1124,47559,510,25,5165,20],[78,8,223,223,5588,31,7,1789,0],[78,10,10,10,170,0,0,0,0],[78,12,0,0,0,0,0,0,0]];
const wantResidual=[[76,3,[[12,4],[23,3],[38,2]],[],[[12,4,3],[23,3,6],[38,2,10]],[[10,3,28],[13,6,43],[18,10,65]],"deep23"],[76,3,[[16,4],[23,3],[34,2]],[],[[16,4,4],[23,3,6],[34,2,9]],[[10,4,32],[13,6,43],[18,9,61]],"deep23"],[76,3,[[23,3],[23,3],[27,3]],[],[[23,3,6],[23,3,6],[27,3,7]],[[13,6,43],[13,6,43],[15,7,50]],"deep23"],[78,2,[[16,4],[30,2],[30,2]],[[1,2]],[[16,4,4],[60,2,16]],[[10,4,32],[30,16,105]],"30-bridge"],[78,2,[[23,3],[23,3],[30,2]],[[1,2]],[[23,3,6],[53,3,14]],[[13,6,43],[27,14,94]],"deep23"]];
const wantSpecials=[["30-bridge",64],["12-triangle",32,20]];
if(JSON.stringify(rows)!==JSON.stringify(wantRows)||JSON.stringify(residual)!==JSON.stringify(wantResidual)||
 JSON.stringify(specials)!==JSON.stringify(wantSpecials)) throw Error("unexpected replay");
if(groups.length!==98||groups.reduce((sum,x)=>sum+x[7],0)!==15503)throw Error("unexpected grouped profiles");
for(const [label,sequence] of [["row",rows],["group",groups],["residual",residual],["special",specials]])
 for(const x of sequence)console.log(label,JSON.stringify(x));
