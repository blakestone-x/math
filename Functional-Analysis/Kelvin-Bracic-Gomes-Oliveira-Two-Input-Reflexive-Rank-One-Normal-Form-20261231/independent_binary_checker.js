const subs=n=>{let out=[[0]], seen=new Set(["0"]);for(let j=0;j<out.length;j++){let s=out[j];for(let v=1;v<(1<<n);v++)if(!s.includes(v)){let t=s.concat(s.map(w=>w^v)).sort((a,b)=>a-b),k=t.join();if(!seen.has(k)){seen.add(k);out.push(t)}}}return out};
let rows=[];
for(let d=1;d<=3;d++){let N=1<<d, mask=N-1, all=N*N, spaces=subs(2*d), refl=0,strong=0,nonGenerated=0,lengthChecks=0;let rank=a=>{let x=a&mask,y=a>>d;return !a?0:!x||!y||x===y?1:2},ev=(a,i)=>i===1?a&mask:i===2?a>>d:(a&mask)^(a>>d);
for(let S of spaces){let B=[null,...[1,2,3].map(i=>new Set(S.map(a=>ev(a,i))))],R=Array.from({length:all},(_,a)=>a).filter(a=>[1,2,3].every(i=>B[i].has(ev(a,i))));if(S.length!==R.length)continue;refl++;
let W=[...B[1]].filter(y=>B[2].has(y)&&B[3].has(y)),V=[1,2,3].map(i=>[...B[i===1?2:1]].filter(y=>[1,2,3].filter(j=>j!==i).every(j=>B[j].has(y)))),T=new Set([0]),rank1=S.filter(a=>rank(a)===1); for(let a of rank1){for(let b of [...T])T.add(a^b)}
let dimT=2*Math.log2(W.length)+V.reduce((s,v)=>s+Math.log2(v.length/W.length),0);if(T.size!==2**dimT)throw Error("dimension");
let BT=[null,...[1,2,3].map(i=>new Set([...T].map(a=>ev(a,i))))];if(Array.from({length:all},(_,a)=>a).filter(a=>[1,2,3].every(i=>BT[i].has(ev(a,i)))).length!==T.size)throw Error("T reflexive");
let lengths=new Map([[0,0]]),queue=[0];for(let j=0;j<queue.length;j++)for(let b of rank1){let a=queue[j]^b;if(!lengths.has(a)){lengths.set(a,lengths.get(queue[j])+1);queue.push(a)}}
for(let a of T){let H=V.filter((v,k)=>{let i=k+1;return [1,2,3].filter(j=>j!==i).some(j=>!BT[j].has(ev(a,j))) }).length; // active directions recovered from output modulo E_i
H=0;for(let i=1;i<=3;i++){let j=i===1?2:1;if(!BT[i].has(ev(a,j)))H++} // E_i = T orbit at kernel i 
if(lengths.get(a)!==Math.max(rank(a),H))throw Error("length");lengthChecks++}
let lattice=[0,1,2,3,4], points=k=>k===0?[0]:k===4?[0,1,2,3]:[0,k],images=lattice.map(k=>new Set(S.flatMap(a=>points(k).map(i=>i?ev(a,i):0))));
let regular=lattice.filter(k=>[0,1,2,3].every(i=>points(k).includes(i)==S.every(a=>images[k].has(i?ev(a,i):0))));
let ok=true;for(let k of regular){let sh=new Set([0,1,2,3]);for(let y=0;y<N;y++)if(!images[k].has(y)){let miss=regular.filter(l=>!images[l].has(y)),join=new Set(miss.flatMap(points));if(join.size===3)join.add(1^2^3); // span two nonzero lines is full
if(join.size>=3)join=new Set([0,1,2,3]);sh=new Set([...sh].filter(i=>join.has(i)))}if(sh.size!==points(k).length)ok=false}
if(ok)strong++;if(T.size!==S.length)nonGenerated++;
if(ok!==(T.size===S.length||V.every(v=>v.length>W.length)))throw Error("strong");
}
rows.push({d,spaces:spaces.length,refl,strong,nonGenerated,lengthChecks})}console.log(JSON.stringify(rows));