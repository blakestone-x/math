"use strict";

// Rank 92 O88/O90 abstract cut profiles only. O86 is analytic.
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
const strict={"15":5,"18":6,"19":6,"22":7,"26":8,"29":9,"30":9,"32":10,"33":10,"34":10,"36":11,"37":11,"38":11,"40":12,"41":12,"43":13,"44":13,"45":13,"47":14,"48":14,"49":14,"50":15,"51":15,"52":15,"53":15,"54":16,"55":16,"56":16,"57":16,"58":17,"59":17,"60":17,"61":18,"62":18,"63":18,"64":18,"65":19,"66":19,"67":19,"68":20,"69":20,"70":20,"71":20,"72":21,"73":21,"74":21,"75":21,"76":22,"77":22,"78":22,"79":23,"80":23,"81":23,"82":23,"83":24,"84":24,"85":24,"86":25,"87":25,"88":25,"89":25,"90":26,"91":26,"92":26,"93":26,"94":27,"95":27,"96":27,"97":28,"98":28,"99":28,"100":28,"101":29,"102":29,"103":29,"104":29,"105":30,"106":30,"107":30,"108":31,"109":31,"110":31,"111":31,"112":32,"113":32,"114":32,"115":32,"116":33,"117":33,"118":33,"119":34,"120":34,"121":34,"122":34,"123":35,"124":35,"125":35,"126":35,"127":36,"128":36,"129":36,"130":37,"131":37,"132":37,"133":37,"134":38,"135":38,"136":38,"137":39,"138":38,"139":38,"140":38};
function eligible(o,b){return b===2&&[14,18,22,26].includes(o)||b===3&&[15,19,23].includes(o);}
function robust(o,b){return o===6&&b===6 || b===4&&[12,16,20].includes(o) || (o===23||o===27)&&b===3 || b===2&&[30,34,38,42].includes(o);}

function macros(P,X,t,callback){
 const k=P.length,cap=P.map(([,b])=>b),degree=P.map(()=>0);
 const odd=P.map(([o,b])=>(1+(o-b)/2)%2===1),all=[],taken=[];
 const hex=P.map(([o,b],i)=>o===6&&b===6?i:-1).filter(i=>i>=0);
 for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)if(odd[i]&&odd[j])all.push([i,j]);
 const p=new Int32Array(k),def=new Int32Array(k);
 function root(a){while(p[a]!==a){p[a]=p[p[a]];a=p[a];}return a;}
 function scan(i){
  if(taken.length===X){
   for(const j of hex)if(t+degree[j]<6)return;
   let c=k;for(let i=0;i<k;i++)p[i]=i;
   for(const [u,v] of taken){const a=root(u),b=root(v);if(a!==b){p[b]=a;c--;}}
   if(t<=1&&c!==1)return;
   if(t>0){
    def.fill(0);for(let i=0;i<k;i++)def[root(i)]+=cap[i]-degree[i];
    for(let i=0;i<k;i++)if(root(i)===i&&def[i]<2)return;
   }
   callback(X-k+c,taken);
   return;
  }
  if(all.length-i<X-taken.length)return;
  const [a,b]=all[i];scan(i+1);
  if(degree[a]<cap[a]&&degree[b]<cap[b]){
   taken.push([a,b]);degree[a]++;degree[b]++;scan(i+1);degree[a]--;degree[b]--;taken.pop();
  }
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








const specs=[[88,[1,3,5,7,9,11,13,15]],[90,[0,2,4,6,8,10,12,14]]];
const rows=[],groups=[],residual=[];
for(const [O,ts] of specs)for(const t of ts){
 const R=91-O/2,L=(O/2+1-t)/2,raw=obstructions(O,t);
 let feasible=0,layouts=0,need=0,nGroups=0,nAlloc=0,nCyclic=0;
 for(const [F,X,P] of raw){
  if(P.some(([o,b])=>o===6&&b===6&&t+Math.min(P.length-1,X)<6))continue;
  let num=0;const family=new Map(),d=(F-t-1)/2,e=P.filter(p=>eligible(...p)).length;
  macros(P,X,t,(rho,E)=>{
   num++;if(e-rho>=d||e>=d&&score(P,E,rho)>=d)return;need++;if(rho)nCyclic++;
   const G=grouped(P,E), key=JSON.stringify(G);
   if(!family.has(key))family.set(key,[G,E.slice(),rho]);
  });
  if(num){feasible++;layouts+=num;}
  for(const [G,E,rho] of family.values()){
   const [N,bad]=pl(G,L,R);nGroups++;nAlloc+=N;groups.push([O,t,F,X,P,E,G,N,bad.length]);
   for(const A of bad)residual.push([O,t,F,X,P,E,G,A,rho]);
  }
 }
 rows.push([O,t,raw.length,feasible,layouts,need,nGroups,nAlloc,nCyclic]);
}


const repairs=[],alternate=[],seen=new Set();
for(const line of residual){
 const [O,t,F,X,P,E,G,A,rho]=line,L=(O/2+1-t)/2,R=91-O/2;
 const gap=A.reduce((s,u)=>s+u[1],0)-L;
 if((F-t-1)/2!==1||gap!==1&&!(gap===2&&O===90&&t===0&&rho===1&&P.every(v=>v.join()==="30,2")))throw Error("unexpected deficit");
 let label;
 if(O===90&&t===0&&X>3){
  const hub=P.map(([o,b],i)=>({o,b,i,deg:E.filter(e=>e.includes(i)).length})).filter(v=>v.deg>2);
  if(hub.length!==2||P.filter(p=>eligible(...p)).length!==rho||
    !hub.some(v=>(v.o===10&&v.b===6)||(v.o===24&&v.b===4)||([13,17].includes(v.o)&&v.b===5)||(v.o===31&&v.b===3)))
   throw Error("unknown perfect hub");
  label="hub";
 }else{
  if(!E.length||E.some(edge=>edge.some(i=>!robust(...P[i]))))throw Error("unrepaired flexible endpoint");
  if(rho&&(rho!==1||X!==3))throw Error("not a triangle");
  label=rho?"triangle":"forest-OO";
  const key=JSON.stringify([O,t,P,E]);
  if(!seen.has(key)){
   seen.add(key);const [N,bad]=pl(grouped(P,[]),L,R);
   if(bad.length)throw Error(JSON.stringify(["unrepaired no-OO",line,bad]));
   alternate.push([O,t,P,E,N,label]);
  }
 }
 repairs.push([...line,label]);
}
const wantRows=[[88,1,807,557,30372,3,1,1,0],[88,3,3483,3411,700047,88,49,3454,0],[88,5,6641,6474,1653526,409,135,36839,0],[88,7,5519,5519,979873,654,120,79423,0],[88,9,1881,1881,95230,463,43,37065,0],[88,11,279,279,3732,6,6,4871,0],[88,13,21,21,21,0,0,0,0],[88,15,0,0,0,0,0,0,0],[90,0,242,242,1230,9,9,9,9],[90,2,2566,2310,414437,99,65,1517,29],[90,4,6968,6841,2987541,740,237,35373,61],[90,6,9570,9570,3590881,22730,341,145362,7064],[90,8,5312,5312,938392,3128,182,145646,73],[90,10,905,905,57999,175,43,37135,0],[90,12,51,51,7885,28,3,1458,0],[90,14,1,1,36,0,0,0,0]],wantResidue=[[88,1,4,2,[[27,3],[30,2],[30,2]],[[0,2],[1,2]],[[87,3,23]],[[47,23,158]],0,"forest-OO"],[90,0,3,11,[[10,6],[10,6],[14,2],[14,2],[14,2],[14,2],[14,2]],[[0,1],[0,2],[0,3],[0,4],[0,5],[0,6],[1,2],[1,3],[1,4],[1,5],[1,6]],[[90,0,24]],[[46,24,158]],5,"hub"],[90,0,3,9,[[13,5],[13,5],[14,2],[14,2],[14,2],[22,2]],[[0,1],[0,2],[0,3],[0,4],[0,5],[1,2],[1,3],[1,4],[1,5]],[[90,0,24]],[[46,24,158]],4,"hub"],[90,0,3,9,[[13,5],[13,5],[14,2],[14,2],[18,2],[18,2]],[[0,1],[0,2],[0,3],[0,4],[0,5],[1,2],[1,3],[1,4],[1,5]],[[90,0,24]],[[46,24,158]],4,"hub"],[90,0,3,9,[[13,5],[14,2],[14,2],[14,2],[14,2],[21,5]],[[0,1],[0,2],[0,3],[0,4],[0,5],[1,5],[2,5],[3,5],[4,5]],[[90,0,24]],[[46,24,158]],4,"hub"],[90,0,3,9,[[13,5],[14,2],[14,2],[14,2],[17,5],[18,2]],[[0,1],[0,2],[0,3],[0,4],[0,5],[1,4],[2,4],[3,4],[4,5]],[[90,0,24]],[[46,24,158]],4,"hub"],[90,0,3,9,[[14,2],[14,2],[14,2],[14,2],[17,5],[17,5]],[[0,4],[0,5],[1,4],[1,5],[2,4],[2,5],[3,4],[3,5],[4,5]],[[90,0,24]],[[46,24,158]],4,"hub"],[90,0,3,7,[[14,2],[14,2],[14,2],[24,4],[24,4]],[[0,3],[0,4],[1,3],[1,4],[2,3],[2,4],[3,4]],[[90,0,24]],[[46,24,158]],3,"hub"],[90,0,3,5,[[14,2],[14,2],[31,3],[31,3]],[[0,2],[0,3],[1,2],[1,3],[2,3]],[[90,0,24]],[[46,24,158]],2,"hub"],[90,0,3,3,[[30,2],[30,2],[30,2]],[[0,1],[0,2],[1,2]],[[90,0,25]],[[46,25,158]],1,"triangle"],[90,2,5,3,[[12,4],[12,4],[30,2],[34,2]],[[1,2],[1,3],[2,3]],[[12,4,3],[76,2,21]],[[2,2,16],[44,21,142]],1,"triangle"],[90,2,5,3,[[12,4],[12,4],[30,2],[34,2]],[[1,2],[1,3],[2,3]],[[12,4,3],[76,2,21]],[[4,2,19],[42,21,139]],1,"triangle"],[90,2,5,3,[[12,4],[12,4],[30,2],[34,2]],[[0,3],[1,2],[2,3]],[[88,6,23]],[[46,23,159]],0,"forest-OO"],[90,2,5,3,[[12,4],[16,4],[30,2],[30,2]],[[1,2],[1,3],[2,3]],[[12,4,3],[76,2,21]],[[2,2,16],[44,21,142]],1,"triangle"],[90,2,5,3,[[12,4],[16,4],[30,2],[30,2]],[[1,2],[1,3],[2,3]],[[12,4,3],[76,2,21]],[[4,2,19],[42,21,139]],1,"triangle"],[90,2,5,3,[[12,4],[16,4],[30,2],[30,2]],[[0,3],[1,2],[2,3]],[[88,6,23]],[[46,23,159]],0,"forest-OO"],[90,2,5,3,[[12,4],[16,4],[30,2],[30,2]],[[0,2],[0,3],[2,3]],[[16,4,4],[72,2,20]],[[0,3,17],[46,20,141]],1,"triangle"],[90,2,5,3,[[12,4],[16,4],[30,2],[30,2]],[[0,2],[0,3],[2,3]],[[16,4,4],[72,2,20]],[[2,3,20],[44,20,138]],1,"triangle"]],wantAlternate=[[88,1,[[27,3],[30,2],[30,2]],[[0,2],[1,2]],90,"forest-OO"],[90,0,[[30,2],[30,2],[30,2]],[[0,1],[0,2],[1,2]],36,"triangle"],[90,2,[[12,4],[12,4],[30,2],[34,2]],[[1,2],[1,3],[2,3]],310,"triangle"],[90,2,[[12,4],[12,4],[30,2],[34,2]],[[0,3],[1,2],[2,3]],310,"forest-OO"],[90,2,[[12,4],[16,4],[30,2],[30,2]],[[1,2],[1,3],[2,3]],376,"triangle"],[90,2,[[12,4],[16,4],[30,2],[30,2]],[[0,3],[1,2],[2,3]],376,"forest-OO"],[90,2,[[12,4],[16,4],[30,2],[30,2]],[[0,2],[0,3],[2,3]],376,"triangle"]];
if(JSON.stringify(rows)!==JSON.stringify(wantRows)||JSON.stringify(repairs)!==JSON.stringify(wantResidue)||
 JSON.stringify(alternate)!==JSON.stringify(wantAlternate)||
 groups.length!==1234||groups.reduce((n,g)=>n+g[7],0)!==528153)throw Error("unexpected rank92 low replay");
for(const [label,seq] of [["row",rows],["group",groups.map(g=>[...g.slice(0,5),...g.slice(6,9)])],["residual",repairs],["separate",alternate]])
 for(const x of seq)console.log(label,JSON.stringify(x));
