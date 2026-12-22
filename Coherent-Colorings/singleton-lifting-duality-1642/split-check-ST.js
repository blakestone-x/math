const text = console.log;
// Exact split-mark 3-sum interface checker, external deficits (1,2).
// Integer bitmask exhaustion only. Definitions and mathematical lemmas in proof note.
const L=[0,1,2],types=[['02'],...L.flatMap(i=>L.filter(j=>j>=i).map(j=>[i,j]))],
T=L.flatMap(l=>L.map(m=>({type:'X',l,m}))).concat(L.map(l=>({type:'Y',l}))),
bit=(a,fn)=>a.reduce((m,x,i)=>fn(x)?m|(1<<i):m,0),
fit=(t,p,q)=>t[0]==='02'?p!==q:(t[0]!==p&&t[1]!==q)||(t[0]!==q&&t[1]!==p),
fit3=(line,p,q,r)=>[[p,q,r],[q,p,r],[r,p,q]].some(([x,a,b])=>x!==line&&a!==b),
comp=(A,B)=>A[0]==='02'?B[0]==='02':B[0]!=='02'&&((A[0]!==B[0]&&A[1]!==B[1])||(A[0]!==B[1]&&A[1]!==B[0]));
const df=(i,j)=>i===j?-1:i===0?(j===1?0:1):j===0?(i===1?0:1):2;
const fitD=(type,ports)=>{if(type[0]==='02')return ports.some((_,i)=>new Set(ports.filter((_,j)=>j!==i)).size===3);for(let i=0;i<4;i++)for(let j=i+1;j<4;j++){let a=df(ports[i],ports[j]),b=df(...ports.filter((_,k)=>k!==i&&k!==j));if(a>=0&&b>=0&&((a!==type[0]&&b!==type[1])||(a!==type[1]&&b!==type[0])))return true}return false};
const fitDA=(line,P)=>P.some((_,i)=>{let d=df(...P.filter((_,j)=>j!==i));return d>=0&&d!==line});
const matchDA=(t,P,m)=>{if(t.type==='X')return P.some((x,i)=>{let a=df(x,m),b=df(...P.filter((_,j)=>j!==i));return a>=0&&b>=0&&a!==t.l&&b!==t.m});return P.some((_,i)=>{let q=P.filter((_,j)=>j!==i),d=df(...q);return d>=0&&d!==t.l&&new Set([...q,m]).size===3})};
let typeSets=[];
for(let S=1;S<128;S++){
 let A=types.filter((_,i)=>S>>i&1);
 // Distinct line pair iff available full+zero (real trace lemma).
 if(A.some(t=>t[0]!=='02'&&t[0]!==t[1])!==!!(S&1))continue;
 // P2 test for an unmarked deficit-two side with p,q,r ports, marks q,r.
 let ok=true;for(let p of L)for(let q of L)for(let r of L){
  if(!A.some(t=>fit(t,p,r))||!A.some(t=>fit(t,p,q)))continue;
  if(!A.some(t=>t[0]==='02'?p!==q&&p!==r:(t[0]!==q&&t[0]!==r&&t[1]!==p)||(t[1]!==q&&t[1]!==r&&t[0]!==p))){ok=false;break}
 }if(ok)typeSets.push({S,A})
}
// Marked projection-exchange closure.
const E=T.map(t=>t.type==='Y'?L.filter(p=>p!==t.l).map(p=>bit(T,x=>x.type==='X'&&x.l!==t.l&&x.m!==p)):t.l!==t.m?[bit(T,x=>x.type==='Y'&&x.l!==t.l)]:[4095]);
const good=a=>E.every((masks,i)=>!(a>>i&1)||masks.every(mask=>mask&a));
const maximal=a=>{while(true){let z=a;for(let i=0;i<12;i++)if((a>>i&1)&&!E[i].every(mask=>mask&a))a^=1<<i;if(z===a)return a}};
// Necessary basis-exchange condition on union contraction on 3 copies each port + mark.
function mc(rank,types,lines){
 let B=[],P=[0,0,0,1,1,1,2,2,2,3];
 for(let m=1;m<1024;m++){let Z=P.filter((_,i)=>m>>i&1);if(Z.length!==rank)continue;
 let ok;if(rank===2){ok=Z.includes(3)?lines.some(l=>l!==Z[0]):types.some(t=>fit(t,...Z))}
 else{ok=Z.includes(3)?types.some(t=>fit(t,Z[0],Z[1])):lines.some(l=>fit3(l,...Z))}
 if(ok)B.push(m)}
 const bs=new Set(B);for(let a of B)for(let b of B){let x=a&~b,y=b&~a;for(let i=0;i<10;i++)if(x>>i&1){let ok=false;for(let j=0;j<10;j++)if((y>>j&1)&&bs.has((a^(1<<i))|(1<<j))){ok=true;break}if(!ok)return false}}
 return B.length>0
}
let AA=[],BB=[];
for(let {S,A} of typeSets)for(let LM of [1,2,4,7]){
 let LS=L.filter(x=>LM>>x&1);
 // For both factor types a transition implies its unmarked and deleted separate-state types.
 let Aallow=bit(T,t=>t.type==='X'?(LM>>t.m&1)&&A.some(a=>a[0]!=='02'&&((a[0]===t.l&&a[1]===t.m)||(a[0]===t.m&&a[1]===t.l))):(LM>>t.l&1)&&(S&1));
 let Ballow=Aallow;let ar=[],br=[];
 // P2 on A + two original ports, marks x and q.
 for(let p of L)for(let q of L)if(LS.some(x=>x!==p)&&A.some(a=>fit(a,p,q)))ar.push(bit(T,t=>t.type==='X'?t.l!==q&&t.m!==p:t.l!==p&&p!==q));
 // P2 on B + three original ports, marks y and r.
 for(let p of L)for(let q of L)for(let r of L)if(A.some(a=>fit(a,p,q))&&LS.some(x=>fit3(x,p,q,r)))br.push(bit(T,t=>t.type==='X'?((p!==t.l&&q!==t.m&&p!==r)||(q!==t.l&&p!==t.m&&q!==r)):(p!==q&&r!==t.l)));
 // P2 on ΔY(A) external + four lifted ports, marks x and m.
 for(let p of L)for(let q of L)for(let r of L)for(let m of L){let P=[p,q,r];if(LS.some(l=>fitDA(l,P))&&A.some(a=>fitD(a,[...P,m])))ar.push(bit(T,t=>matchDA(t,P,m)))}
 Aallow=maximal(Aallow);Ballow=maximal(Ballow);
 if(ar.every(a=>a&Aallow)&&mc(2,A,LS))AA.push({S,A,LM,LS,allow:Aallow,req:ar});
 if(br.every(a=>a&Ballow)&&mc(3,A,LS))BB.push({S,A,LM,LS,allow:Ballow,req:br});
}
// Compatible AX/BX iff both lines differ; AY/BY iff line differs.
const forbidden=T.map(a=>bit(T,b=>a.type===b.type&&(a.type==='X'?a.l!==b.l&&a.m!==b.m:a.l!==b.l)));
let fail=0,tot=0;
for(let A of AA)for(let B of BB)if(A.A.some(a=>B.A.some(b=>comp(a,b)))&&A.LS.some(a=>B.LS.some(b=>a!==b))){
 tot++;
 for(let a=A.allow;;a=(a-1)&A.allow){
  if(good(a)&&A.req.every(q=>q&a)){
   let f=0;for(let i=0;i<12;i++)if(a>>i&1)f|=forbidden[i];
   // Remove all B transitions compatible with selected A. Maximal remaining exchange-closed subset.
   let b=maximal(B.allow&~f);
   if(B.req.every(q=>q&b)){fail++;break}
  }
  if(!a)break;
 }
}
if(AA.length!==41||BB.length!==41||tot!==1570||fail)throw Error("unexpected result");
text({status:"PASS",A:AA.length,B:BB.length,compatibleSeparateStates:tot,fail});
