"use strict";
// Bounded exterior quotient stencil: no reached graph, ordinary host, or marked orders are generated.
const minV=[0,10,12,14,16,17,18,19,20,21];
const cases=[[32,7,0],[32,9,0],[32,9,1],[32,9,2],[34,8,0],[34,8,1],[34,10,1],[34,10,2],[34,10,3]];
function certificate(O,d,t,v,k){
 const R=47-O/2,j=d-t,H=(O+R-d)/2,p=H-v,x=H-R+d-t;
 const sum=O+R/2-3*d/2-t-v-k, delta=v-2*j-2*k;
 const T=23-v+Math.max(1,k-1),bonus=Number(k<=1);
 const cntMin=Math.max(0,delta-3*t),cntMax=delta;
 if(T<=0)return null;
 if(p<0||p>9||T>p)throw Error("bad scope");
 const mn=Math.max(0,sum-cntMax),mx=Math.min(Math.floor(p*p/4),sum-cntMin);
 if(mn>mx)return [O,d,t,v,k,0,0];
 let computed=0,states=0;const adj=Array(p).fill(0),deg=Array(p).fill(0),weights=Array(p).fill(0);
 const pc=A=>{let z=0;for(;A;A&=A-1)z++;return z;};
 function inspect(E){
  const c=sum-E;if(c<cntMin||c>cntMax)return;
  const forced=deg.filter(x=>x===4).length;
  if(forced>x||deg.reduce((z,a)=>z+4-a,0)<c)return;
  computed++;
  const forests=[];
  for(let B=0;B<1<<p;B++)if(pc(B)===T){
   let parts=[],used=0,good=true;
   while(used!==B){
    let cur=(B^used)&-(B^used),part=cur,edge=0;used|=cur;
    while(cur){let bit=cur&-cur,i=31-Math.clz32(bit);cur^=bit;
      const N=adj[i]&B;edge+=pc(N);const more=N&~used;cur|=more;used|=more;part|=more;
    }
    if(edge!==2*(pc(part)-1)){good=false;break;}
    parts.push(part);
   }
   if(good)forests.push(parts);
  }
  function put(i,left,full){
   if(full>x)return;
   if(i===p){if(left)return;states++;
    for(const F of forests){let loss=0;
      for(let P of F){let a=0;for(;P;P&=P-1)a+=weights[31-Math.clz32(P&-P)];loss+=Math.max(0,a-1);if(loss>bonus)break;}
      if(loss<=bonus)return;
    }
    throw Error(JSON.stringify({O,d,t,v,k,p,T,c,adj,weights}));
   }
   const cap=4-deg[i];for(let j=0;j<=Math.min(left,cap);j++){weights[i]=j;put(i+1,left-j,full+Number(cap>0&&j===cap));}
  }
  put(0,c,forced);
 }
 function row(u,E){
   if(u===p){if(E>=mn&&E<=mx)inspect(E);return;}
   const rem=p-u; if(E+rem*(rem-1)/2<mn)return;
   const spare=deg.slice(u).reduce((z,a)=>z+4-a,0);
   if(E+Math.floor(spare/2)<mn)return;
   function links(w,M,prior){
     if(w===p){row(u+1,M);return;}
     const priorMask=(1<<u)-1;
     const same=w>u+1&&(adj[w]&priorMask)===(adj[w-1]&priorMask);
     links(w+1,M,0);
     if(M<mx&&deg[u]<4&&deg[w]<4&&!(adj[u]&adj[w])&&(!same||prior)){
       adj[u]|=1<<w;adj[w]|=1<<u;deg[u]++;deg[w]++;
       links(w+1,M+1,1);
       adj[u]^=1<<w;adj[w]^=1<<u;deg[u]--;deg[w]--;
     }
   }
   links(u+1,E,0);
 }
 row(0,0);
 return [O,d,t,v,k,computed,states];
}
const result=[];
for(const [O,d,t] of cases){const j=d-t;for(let v=minV[j];v<=47-O/2-j;v++)for(let k=0;v-2*j-2*k>=2;k++){
 const r=certificate(O,d,t,v,k);if(r)result.push(r);
}}
const expected=[[32,7,0,19,0,6995,155005],[32,7,0,19,1,3059,28269],[32,7,0,20,0,863,24370],[32,7,0,20,1,346,5554],[32,7,0,20,2,100,540],[32,7,0,21,0,128,3055],[32,7,0,21,1,44,855],[32,7,0,21,2,9,90],[32,7,0,22,0,28,380],[32,7,0,22,1,6,72],[32,7,0,22,2,1,15],[32,7,0,22,3,0,0],[32,7,0,23,0,8,40],[32,7,0,23,1,2,10],[32,7,0,23,2,0,0],[32,7,0,23,3,0,0],[32,7,0,24,3,0,0],[32,7,0,24,4,0,0],[32,9,0,21,0,0,0],[32,9,0,22,0,0,0],[32,9,0,22,1,0,0],[32,9,1,20,0,183,9407],[32,9,1,20,1,55,768],[32,9,1,21,0,35,1864],[32,9,1,21,1,7,167],[32,9,1,22,0,10,362],[32,9,1,22,1,2,52],[32,9,1,22,2,0,0],[32,9,1,23,0,6,96],[32,9,1,23,1,1,16],[32,9,1,23,2,0,0],[32,9,2,19,0,5819,805977],[32,9,2,19,1,4305,164513],[32,9,2,20,0,931,158552],[32,9,2,20,1,693,47028],[32,9,2,20,2,411,6127],[32,9,2,21,0,188,28644],[32,9,2,21,1,143,12043],[32,9,2,21,2,85,2572],[32,9,2,22,0,49,4667],[32,9,2,22,1,40,2820],[32,9,2,22,2,26,995],[32,9,2,22,3,10,123],[32,9,2,23,0,15,571],[32,9,2,23,1,14,535],[32,9,2,23,2,11,323],[32,9,2,23,3,6,96],[32,9,2,24,3,4,44],[32,9,2,24,4,2,12],[34,8,0,20,0,100,960],[34,8,0,20,1,23,96],[34,8,0,21,0,9,45],[34,8,0,21,1,2,8],[34,8,0,22,0,1,1],[34,8,0,22,1,0,0],[34,8,0,22,2,0,0],[34,8,1,19,0,21942,2465998],[34,8,1,19,1,11165,394893],[34,8,1,20,0,2746,326750],[34,8,1,20,1,1332,71755],[34,8,1,20,2,469,6228],[34,8,1,21,0,420,39440],[34,8,1,21,1,183,10839],[34,8,1,21,2,55,1360],[34,8,1,22,0,85,4573],[34,8,1,22,1,35,1627],[34,8,1,22,2,7,202],[34,8,1,22,3,1,15],[34,8,1,23,0,26,585],[34,8,1,23,1,10,245],[34,8,1,23,2,2,44],[34,8,1,23,3,0,0],[34,10,1,21,0,1,20],[34,10,2,20,0,422,27817],[34,10,2,20,1,181,2798],[34,10,2,21,0,85,6377],[34,10,2,21,1,35,1074],[34,10,2,22,0,26,1497],[34,10,2,22,1,10,362],[34,10,2,22,2,2,26],[34,10,3,19,0,6771,842889],[34,10,3,19,1,5412,178979],[34,10,3,20,0,1087,176641],[34,10,3,20,1,920,55338],[34,10,3,20,2,640,8181],[34,10,3,21,0,216,33665],[34,10,3,21,1,188,14845],[34,10,3,21,2,142,3732],[34,10,3,22,0,53,5321],[34,10,3,22,1,49,3414],[34,10,3,22,2,40,1385],[34,10,3,22,3,26,264],[34,10,3,23,0,15,620],[34,10,3,23,1,15,571],[34,10,3,23,2,14,381],[34,10,3,23,3,11,148]];
if(JSON.stringify(result)!==JSON.stringify(expected))throw Error("unexpected exterior counts");
for(const line of result)console.log(line.join(" "));
