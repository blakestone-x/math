// Exact finite checks for the n=6m no-fixed C6 transversal and layer construction.
const mod=(x,m)=>((x%m)+m)%m;
let cases=0,edgeChecks=0,layerDegreeChecks=0,reservedCycleVertices=0,overlapChecks=0,matchingChecks=0;
function test(m,seed){
 const n=6*m,Z=m-1,U=3*m,N=3*m+1;
 let state=123+seed;const rnd=()=>{state=(1664525*state+1013904223)>>>0;return Math.floor(state/4294967296*3)};
 const ek=(x,y)=>Math.min(x,y)+","+Math.max(x,y),fk=ek;
 const V=(x,h,c)=>6*x+2*mod(h,3)+c,Q=(x,h)=>3*x+mod(h,3);
 const s=x=>x^1,H=(g,w)=>V(Math.floor(w/6),Math.floor((w%6)/2)+g,w%2);
 let pi=new Set(),paired=new Set();
 function addpi(x,y){pi.add(fk(x,y));paired.add(x);paired.add(y);}
 if(m%2===0){for(let x=0;x<m/2;x++)addpi(x,x+m/2);}
 else{let a=[],r=(m-1)/2;for(let j=1;j<m;j++)a.push(mod(Z+j*r,m));for(let i=0;i<a.length;i+=2)addpi(a[i],a[i+1]);}
 let ring=[];for(let i=0;i<m;i++){let x=mod(-i,m);ring.push([x,0],[mod(x+1,m),1]);}
 let inc=ring.map(([x,c])=>c===0?0:1),out=ring.map(([x,c])=>c===0?1:2);
 let sum=()=>mod(inc.reduce((a,x,i)=>a+x-out[i],0),3);
 if(sum()===0)[inc[0],out[0]]=[out[0],inc[0]];
 if(sum()===0)throw Error("voltage");
 let forced=new Map(),del=new Set(),rr=[],reservedQ=new Set();
 for(let i=0;i<ring.length;i++){let j=(i+1)%ring.length,[x,c]=ring[i],[y,d]=ring[j],key=fk(x,y);if(pi.has(key)||forced.has(key))throw Error("reserved pairs");forced.set(key,mod(out[i]+inc[j],3));let a=V(x,out[i],c),b=V(y,inc[j],d);del.add(ek(a,b));del.add(ek(s(a),s(b)));reservedQ.add(ek(Q(x,out[i]),Q(y,inc[j])));for(let g=0;g<3;g++)rr.push([H(g,a),H(g,b)]);}
 function checkCycle(edges){let adj=Array.from({length:n},()=>[]);for(let [x,y] of edges){adj[x].push(y);adj[y].push(x);}if(adj.some(a=>a.length!==2))throw Error("cycle deg");let seen=new Set([0]),old=0,cur=adj[0][0];while(cur!==0){if(seen.has(cur))throw Error("nonham");seen.add(cur);let a=adj[cur].find(x=>x!==old);old=cur;cur=a;}if(seen.size!==n)throw Error("nonham");}
 checkCycle(rr);checkCycle(rr.map(([x,y])=>[s(x),s(y)]));
 let J=[],R=new Set(),T=new Set(),deg=Array(n).fill(0),deleted=0;
 function add(x,y){if(del.has(ek(x,y))){deleted++;return;}J.push([x,y]);deg[x]++;deg[y]++;}
 function pair(x,y){add(x,y);add(s(x),s(y));}
 for(let x=0;x<m;x++)for(let y=x+1;y<m;y++){
  let key=fk(x,y),f=forced.get(key),p,q;
  if(pi.has(key))p=q=0;else{q=f===undefined?rnd():f;p=(m%2===0||x===Z||y===Z)?q:rnd();}
  for(let h=0;h<3;h++){
   if(!(pi.has(key)&&h===0)){pair(V(x,h,0),V(y,p-h,0));R.add(ek(Q(x,h),Q(y,p-h)));}
   let a=V(x,h,0),b=V(y,q-h,1);pair(a,b);let key2=ek(Q(x,h),Q(y,q-h));if(!reservedQ.has(key2))T.add(key2);
  }
 }
 for(let x=0;x<m;x++){
  pair(V(x,1,0),V(x,2,0));R.add(ek(Q(x,1),Q(x,2)));
  pair(V(x,0,0),V(x,1,1));T.add(ek(Q(x,0),Q(x,1)));
  if(paired.has(x)){add(V(x,0,0),V(x,0,1));R.add(ek(Q(x,0),U));}
 }
 if(deleted!==del.size||deg.some(x=>x!==2*m-2))throw Error("J degree/deletion");
 let counts=new Map();function count(x,y){let e=ek(x,y);counts.set(e,(counts.get(e)||0)+1);}
 for(let g=0;g<3;g++)for(let[x,y]of J)count(H(g,x),H(g,y));
 for(let[x,y]of rr){count(x,y);count(s(x),s(y));}
 for(let x=0;x<n;x++)for(let y=x+1;y<n;y++){
  let a=Math.floor(x/6),b=Math.floor(y/6),absent=(pi.has(fk(a,b))&&x%6===y%6)||(a===b&&!paired.has(a)&&Math.floor(x/2)===Math.floor(y/2));
  if((counts.get(ek(x,y))||0)!==(absent?0:1))throw Error("host partition");
 }
 for(let key of pi){let[x,y]=key.split(',').map(Number),e=ek(Q(x,0),Q(y,0));if(R.has(e)||!T.has(e))throw Error("pi move");T.delete(e);R.add(e);}
 if(m%2){
  let a=ek(Q(Z,1),Q(Z,2));if(T.has(a)||!R.has(a))throw Error("intra move");R.delete(a);T.add(a);
  let others=Array.from({length:3*m},(_,i)=>i).filter(i=>Math.floor(i/3)!==Z),half=others.length/2,L=others.slice(0,half),M=others.slice(half),mate=new Map();
  function augment(x,seen){for(let y of M){let e=ek(x,y),f=fk(Math.floor(x/3),Math.floor(y/3));if(seen.has(y)||!R.has(e)||T.has(e)||Math.floor(x/3)===Math.floor(y/3)||pi.has(f)||forced.has(f))continue;seen.add(y);if(!mate.has(y)||augment(mate.get(y),seen)){mate.set(y,x);return true;}}return false;}
  for(let x of L)if(!augment(x,new Set()))return false;
  for(let[y,x]of mate){let e=ek(x,y);R.delete(e);T.add(e);}
  matchingChecks+=mate.size+1;
 }
 function chk(A,N,d){let D=Array(N).fill(0);for(let e of A){let[x,y]=e.split(',').map(Number);D[x]++;D[y]++;}if(D.some(x=>x!==d))throw Error("layer deg");layerDegreeChecks+=N;}
 chk(R,N,m%2?m-1:m);chk(T,3*m,m%2?m-1:m-2);
 for(let e of T){let[x,y]=e.split(',').map(Number),a=Math.floor(x/3),b=Math.floor(y/3);if(a!==b&&(m%2===0||a===Z||b===Z)){if(!R.has(e))throw Error("overlap");overlapChecks++;}}
 cases++;edgeChecks+=n*(n-1)/2;reservedCycleVertices+=2*n;return true;
}
for(let m of [6,8,10,13,17,21]){let success=0;for(let seed=0;seed<200&&success<3;seed++)if(test(m,seed))success++;if(success!==3)throw Error("no fixtures");}
console.log(JSON.stringify({cases,edgeChecks,layerDegreeChecks,reservedCycleVertices,overlapChecks,matchingChecks}));

