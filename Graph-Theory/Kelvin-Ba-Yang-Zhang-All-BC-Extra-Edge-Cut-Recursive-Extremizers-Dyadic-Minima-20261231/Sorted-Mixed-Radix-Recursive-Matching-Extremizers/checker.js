let seed=123456789;function rnd(max){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%max}
function makeProfile(rad){let P=[1],D=[0];for(let q of rad){P.push(P.at(-1)*q);D.push(D.at(-1)+q-1)}let N=P.at(-1),deg=D.at(-1),G=[0],E=[0];for(let x=0;x<N;x++){let z=x,s=0;for(let q of rad){s+=z%q;z=Math.floor(z/q)}G.push(G.at(-1)+deg-2*s);E.push(E.at(-1)+s)}return {P,D,N,deg,G,E}}
function candidates(rad,prof,L,R){
 let {P,D,deg}=prof,out=new Map();
 function rec(a,k,G0,H,L,R){
  if(L===R){ // at integer point evaluate by descending to leaf; special full boundary
   if(L===a){out.set(L,G0);return}
   if(L===a+P[k]){out.set(L,G0+(deg-2*H-D[k])*P[k]);return}
  }
  if(L===a&&R===a+P[k]){out.set(a,G0);out.set(R,G0+(deg-2*H-D[k])*P[k]);return}
  if(k===0)throw Error('leaf');
  let p=P[k-1],q=rad[k-1],lo=Math.floor((L-a)/p),hi=Math.ceil((R-a)/p)-1;
  if(L===R){lo=hi=Math.floor((L-a)/p)}
  if(lo>=q||hi<0)throw Error('range');
  let at=j=>G0+p*(j*(deg-2*H-D[k-1])-j*(j-1));
  if(lo===hi){rec(a+lo*p,k-1,at(lo),H+lo,L,R);return}
  let first=Math.ceil((L-a)/p),last=Math.floor((R-a)/p)-1;
  if(first<=last){out.set(a+first*p,at(first));out.set(a+(last+1)*p,at(last+1))}
  if(L>a+lo*p)rec(a+lo*p,k-1,at(lo),H+lo,L,a+(lo+1)*p);
  if(R<a+(hi+1)*p)rec(a+hi*p,k-1,at(hi),H+hi,a+hi*p,R);
 }
 rec(0,rad.length,0,0,L,R);return out;
}
let sequences=0,intervals=0,compares=0,graphCases=0,masks=0,extremizers=0;
for(let i=0;i<180;i++){
 let len=1+rnd(5),rad=Array.from({length:len},()=>2+rnd(5)).sort((a,b)=>b-a),P=makeProfile(rad);
 if(P.N>4000)continue;sequences++;
 for(let j=0;j<100;j++){let L=rnd(P.N+1),R=rnd(P.N+1);if(L>R)[L,R]=[R,L];
 let c=candidates(rad,P,L,R);if(!c.size||c.size>4*rad.length+2)throw Error('bound');
 let B=Infinity,bl=[];for(let r=L;r<=R;r++){if(P.G[r]<B){B=P.G[r];bl=[r]}else if(P.G[r]===B)bl.push(r)}
 let A=Infinity,al=[];for(let [r,v] of [...c].sort((a,b)=>a[0]-b[0])){if(v!==P.G[r])throw Error('value');if(v<A){A=v;al=[r]}else if(v===A)al.push(r);compares++}
 if(A!==B||al.join()!=bl.join())throw Error('argmin');intervals++;
 }}
function makeGraph(rad,start=0){
 if(!rad.length)return {N:1,start,children:[],edges:[],cross:[],rad};
 let q=rad.at(-1),sub=rad.slice(0,-1),s=sub.reduce((a,b)=>a*b,1),children=[],edges=[],cross=[];
 for(let i=0;i<q;i++){let a=makeGraph(sub,start+i*s);children.push(a);edges.push(...a.edges)}
 for(let i=0;i<q;i++)for(let j=i+1;j<q;j++){let perm=Array.from({length:s},(_,k)=>k);for(let k=s-1;k>0;k--){let l=rnd(k+1);[perm[k],perm[l]]=[perm[l],perm[k]]}
 let ce=[];for(let k=0;k<s;k++){let e=[start+i*s+k,start+j*s+perm[k]];ce.push(e);edges.push(e)}cross.push({i,j,ce})}
 return {N:q*s,start,children,edges,cross,rad}
}
function inM(mask,x){return (mask>>x)&1}
function cnt(mask,g){let n=0;for(let x=g.start;x<g.start+g.N;x++)n+=inM(mask,x);return n}
function ec(mask,edges){let n=0;for(let [a,b]of edges)n+=inM(mask,a)*inM(mask,b);return n}
function recExt(mask,g){if(!g.children.length)return true;let a=g.children.map(c=>cnt(mask,c)),sum=a.reduce((x,y)=>x+y,0),E=makeProfile(g.rad).E,subE=makeProfile(g.rad.slice(0,-1)).E, v=a.reduce((s,x)=>s+subE[x],0);
 for(let {i,j,ce}of g.cross){let p=Math.min(a[i],a[j]);if(ec(mask,ce)!==p)return false;v+=p}
 return v===E[sum]&&g.children.every(c=>recExt(mask,c));
}
function connected(mask,g){let S=[];for(let x=0;x<g.N;x++)if(inM(mask,x))S.push(x);if(!S.length)return true;let seen=new Set([S[0]]),q=[S[0]];while(q.length){let x=q.pop();for(let [a,b]of g.edges){let z=a===x?b:b===x?a:-1;if(z>=0&&inM(mask,z)&&!seen.has(z)){seen.add(z);q.push(z)}}}return seen.size===S.length}
for(let rad of [[3,2],[4,2],[3,3],[3,2,2],[4,3],[5,2]])for(let rep=0;rep<5;rep++){
 let g=makeGraph(rad),E=makeProfile(rad).E,all=(1<<g.N)-1;graphCases++;
 for(let mask=0;mask<=all;mask++){let v=ec(mask,g.edges),r=cnt(mask,g);if(v>E[r])throw Error('ext');let e=v===E[r];if(e!==recExt(mask,g))throw Error('rec');if(e){if(!connected(mask,g)||!connected(all^mask,g))throw Error('conn');extremizers++}masks++}
}
console.log(JSON.stringify({sequences,intervals,compares,graphCases,masks,extremizers}))
