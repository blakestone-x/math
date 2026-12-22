// Exact certificate for optimized Q4 counterexample. Run standalone Node.
const H=[[0,2],[2,3],[3,5],[5,4],[4,0],[1,2]];
const S=[0,3,5,4,1,2],T=[3,4,0,1,1,5],s=6,t=7;
const matchedIndices=[0,1,2,5],matchedMask=39; // bits 0,1,2,5
function tree(n,E,deleted){
 if(E.length!==n-2)return false;
 let p=Array.from({length:n},(_,i)=>i);
 function root(a){while(p[a]!==a)a=p[a];return a}
 for(let [a,b] of E){if(a===deleted||b===deleted)return false;let x=root(a),y=root(b);if(x===y)return false;p[x]=y}
 return true;
}
function partitionOK(n,E,C,deleted){let A=[],B=[];for(let i=0;i<E.length;i++){if(E[i].includes(deleted))continue;(C[i]?A:B).push(E[i])}return tree(n,A,deleted)&&tree(n,B,deleted)}
const E0=H.concat(S.map(v=>[s,v]),T.map(v=>[t,v]));
let NS=0,NT=0,coherent=0,matched=0,witnessS,witnessT;
let mismatchMasks=new Set();
for(let h=0;h<64;h++){
 let xs=[],ys=[];
 for(let q=0;q<64;q++){
  let hc=H.map((_,i)=>h>>i&1),qc=S.map((_,i)=>q>>i&1);
  if(partitionOK(8,E0,hc.concat(qc,Array(6).fill(0)),t)){NS++;xs.push(q);witnessS={h,q}}
  if(partitionOK(8,E0,hc.concat(Array(6).fill(0),qc),s)){NT++;ys.push(q);witnessT={h,q}}
 }
 for(let x of xs)for(let y of ys){coherent++;mismatchMasks.add(x^y);if(((x^y)&matchedMask)===0)matched++}
}
if(NS!==120||NT!==120||coherent!==240||matched!==0)throw Error("base counts");
let forbiddenMasks=[];for(let a=1;a<64;a++)if([...mismatchMasks].every(x=>x&a))forbiddenMasks.push(a);
let min=Math.min(...forbiddenMasks.map(x=>x.toString(2).split("1").length-1));
if(min!==4||forbiddenMasks.filter(x=>x.toString(2).split("1").length-1===min).join()!==String(matchedMask))throw Error("minimal equality set check");
let E=[],C0=[],C1=[],n=8,blocks=[1];
function edge(a,b,c0,c1){E.push([a,b]);C0.push(c0);C1.push(c1)}
for(let j=0;j<6;j++)edge(...H[j],witnessS.h>>j&1,witnessT.h>>j&1);
for(let i=0;i<6;i++){
 let a=S[i],b=T[i],cs=witnessS.q>>i&1,ct=witnessT.q>>i&1;
 if(!matchedIndices.includes(i)){edge(s,a,cs,0);edge(t,b,0,ct);continue}
 let w=n++,z=n++;blocks.push(w,z);
 edge(s,w,cs,0);edge(s,w,1-cs,0);
 edge(t,z,0,ct);edge(t,z,0,1-ct);
 edge(w,a,cs,ct);edge(z,b,cs,ct);edge(w,z,1-cs,1-ct);
}
if(!partitionOK(n,E,C0,t)||!partitionOK(n,E,C1,s))throw Error("multigraph packing");
function describe(n,E){return {vertices:n,edges:E.length,terminalDegreeS:E.filter(e=>e.includes(s)).length,terminalDegreeT:E.filter(e=>e.includes(t)).length,separatePackings:"PASS"}}
let multigraph=describe(n,E);
if(n!==16||E.length!==38)throw Error("multigraph size");
let EE=[],D0=[],D1=[],label=new Map(),blockLabel=new Map(),slot=new Map(),nn=0;
for(let v=0;v<n;v++)if(blocks.includes(v)){blockLabel.set(v,Array.from({length:4},()=>nn++));slot.set(v,0)}else label.set(v,nn++);
function endpoint(v){if(!blockLabel.has(v))return label.get(v);let j=slot.get(v);if(j>=4)throw Error("too many incidences");slot.set(v,j+1);return blockLabel.get(v)[j]}
function e2(a,b,c0,c1){EE.push([a,b]);D0.push(c0);D1.push(c1)}
for(let i=0;i<E.length;i++)e2(endpoint(E[i][0]),endpoint(E[i][1]),C0[i],C1[i]);
for(let q of blocks){if(slot.get(q)!==4)throw Error("degree not 4");let B=blockLabel.get(q);for(let a=0;a<4;a++)for(let b=a+1;b<4;b++)e2(B[a],B[b],+(b===a+1),+(b===a+1))}
let ss=label.get(s),tt=label.get(t);
if(nn!==43||EE.length!==92)throw Error("simple size");
if(new Set(EE.map(e=>e.slice().sort((a,b)=>a-b).join(","))).size!==EE.length||EE.some(([a,b])=>a===b))throw Error("not simple");
if(!partitionOK(nn,EE,D0,tt)||!partitionOK(nn,EE,D1,ss))throw Error("simple packing");
let simple={vertices:nn,edges:EE.length,terminalDegreeS:EE.filter(e=>e.includes(ss)).length,terminalDegreeT:EE.filter(e=>e.includes(tt)).length,separatePackings:"PASS"};
console.log(JSON.stringify({base:{separateS:NS,separateT:NT,coherent,matched,necessaryEqualities:min},multigraph,simple,status:"PASS"},null,2));
