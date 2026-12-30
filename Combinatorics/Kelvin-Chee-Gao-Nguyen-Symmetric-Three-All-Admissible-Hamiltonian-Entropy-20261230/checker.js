// Finite quotient/orbit check for n=6m+2, including odd m matching transfer.
// Run: node checker.js
const mod=x=>((x%3)+3)%3;
let cases=0, edgeChecks=0, layerDegreeChecks=0, matchingChecks=0;
function test(m,seed){
 const n=6*m+2,N=3*m+2,U=3*m,F=U+1,u=6*m,v=u+1;
 let state=seed+123; const rand=()=>{state=(1664525*state+1013904223)>>>0;return Math.floor(state/4294967296*3)};
 const V=(x,h,c)=>6*x+2*mod(h)+c, Q=(x,h)=>3*x+mod(h);
 const S=w=>w>=u?u+((w-u)^1):V(Math.floor(w/6),-Math.floor((w%6)/2),(w%2)^1);
 const H=(g,w)=>w>=u?w:V(Math.floor(w/6),Math.floor((w%6)/2)+g,w%2);
 const E=(x,y)=>Math.min(x,y)+","+Math.max(x,y);
 let J=[],R=new Set(),T=new Set(),deg=Array(n).fill(0);
 function add(x,y){J.push([x,y]);deg[x]++;deg[y]++;}
 function pair(x,y){add(x,y);add(S(x),S(y));}
 for(let x=0;x<m;x++)for(let y=x+1;y<m;y++){
  let p=rand(),q=rand();
  for(let h=0;h<3;h++){
   pair(V(x,h,0),V(y,p-h,0));R.add(E(Q(x,h),Q(y,p-h)));
   pair(V(x,h,0),V(y,q-h,1));T.add(E(Q(x,h),Q(y,h-q)));
  }
 }
 for(let x=0;x<m;x++){
  if(m%2===0){
   pair(V(x,1,0),V(x,2,0));
   pair(V(x,0,0),u);pair(V(x,0,0),v);
   R.add(E(Q(x,0),U));T.add(E(Q(x,0),U));
   if(x<m/2){R.add(E(Q(x,1),Q(x,2)));T.add(E(Q(x,1),F));T.add(E(Q(x,2),F));}
   else{T.add(E(Q(x,1),Q(x,2)));R.add(E(Q(x,1),F));R.add(E(Q(x,2),F));}
  }else{
   pair(V(x,0,0),V(x,2,0));pair(V(x,0,0),u);pair(V(x,1,0),v);
   let a=x<(m-1)/2?R:T,b=a===R?T:R;
   a.add(E(U,Q(x,0)));b.add(E(Q(x,0),Q(x,2)));a.add(E(Q(x,2),F));
   a=x<(m+1)/2?R:T;b=a===R?T:R;
   a.add(E(U,Q(x,1)));b.add(E(Q(x,1),F));
  }
  add(V(x,1,0),V(x,2,1));add(V(x,2,0),V(x,1,1));
 }
 if(deg.some(a=>a!==2*m))throw Error("J degree");
 let counts=new Map();for(let g=0;g<3;g++)for(let [x,y] of J){let e=E(H(g,x),H(g,y));counts.set(e,(counts.get(e)||0)+1);}
 for(let x=0;x<n;x++)for(let y=x+1;y<n;y++){
  let absent=(x===u&&y===v)||(x<u&&y<u&&Math.floor(x/2)===Math.floor(y/2));
  if((counts.get(E(x,y))||0)!==(absent?0:1))throw Error("edge orbit");
 }
 if(m%2){
  let w=Array.from({length:U},(_,i)=>i).find(i=>R.has(E(i,U))&&!T.has(E(i,U)));
  let others=Array.from({length:U},(_,i)=>i).filter(i=>i!==w),half=others.length/2,L=others.slice(0,half),M=others.slice(half),mate=new Map();
  function augment(x,seen){for(let y of M){let e=E(x,y);if(seen.has(y)||!R.has(e)||T.has(e)||Math.floor(x/3)===Math.floor(y/3))continue;seen.add(y);if(!mate.has(y)||augment(mate.get(y),seen)){mate.set(y,x);return true;}}return false;}
  for(let x of L)if(!augment(x,new Set()))return false; // small random fixture may lack a matching
  let trans=[E(w,U),...[...mate].map(([y,x])=>E(x,y))];
  for(let e of trans){if(!R.has(e)||T.has(e))throw Error("not exclusive");R.delete(e);T.add(e);}
  matchingChecks+=trans.length;
 }
 function check(A,d){let D=Array(N).fill(0);for(let e of A){let[x,y]=e.split(',').map(Number);D[x]++;D[y]++;}if(D.some(a=>a!==d))throw Error("layer degree");layerDegreeChecks+=N;}
 check(R,m%2?m-1:m);check(T,m%2?m+1:m);edgeChecks+=n*(n-1)/2;cases++;return true;
}
for(let m of [4,6,8,11,15,19]){let success=0;for(let seed=0;seed<100&&success<3;seed++)if(test(m,seed))success++;if(success!==3)throw Error("no matching fixtures");}
console.log(JSON.stringify({cases,edgeChecks,layerDegreeChecks,matchingChecks}));

