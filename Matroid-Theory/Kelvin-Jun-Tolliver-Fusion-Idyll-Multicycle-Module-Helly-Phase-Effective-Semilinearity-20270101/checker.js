// Exact bounded Parikh grammar least-fixed-point versus independent single-circuit common-sum.
// All intermediate emitted multisets are componentwise bounded by final targets; thus exact within box.
function run(K,n,B){
 const coeff=K===1?[1]:[1,2], neg=a=>K===1?1:3-a;
 // subset masks on scalar values 0,1,(2=-1)
 function add(a,b){if(!a)return 1<<b;if(!b)return 1<<a;
  if(K===1)return 3;
  return a===b?1<<a:7;
 }
 function plus(mask,b){let ans=0;for(let a=0;a<=K;a++)if(mask>>a&1)ans|=add(a,b);return ans;}
 const A=n*K, rad=B+1,N=rad**A, pow=Array.from({length:A},(_,i)=>rad**i);
 const digits=Array.from({length:N},(_,x)=>pow.map(p=>Math.floor(x/p)%rad));
 // valid componentwise addition, -1 if any digit exceeds B.
 const sums=new Int32Array(N*N);
 for(let x=0;x<N;x++)for(let y=0;y<N;y++){
  let valid=true;for(let k=0;k<A;k++)if(digits[x][k]+digits[y][k]>B){valid=false;break;}
  sums[x*N+y]=valid?x+y:-1;
 }
 const states=[], rules=[];
 function state(){states.push(new Set());return states.length-1;}
 function rule(out,x,y=-1){rules.push([out,x,y]);}
 const zero=state();states[zero].add(0);
 const literal=pow.map(p=>{const s=state();states[s].add(p);return s;});
 const T=state(),S=state(),child=Array.from({length:A},state);
 rule(S,zero);rule(S,T,S);
 const idx=(i,a)=>i*K+(a-1), opposite=x=>idx(Math.floor(x/K),neg(x%K+1));
 // Helper emits each slot literally or as child consuming its opposite.
 function emitSlots(out,arr,pos=0){if(pos===arr.length){rule(out,zero);return;}
  const next=state(),x=arr[pos];rule(out,literal[x],next);rule(out,child[opposite(x)],next);emitSlots(next,arr,pos+1);}
 // all nonzero circuit vector sets; roots or incoming slot removed
 for(const b of coeff){
  const arr=Array.from({length:n},(_,i)=>idx(i,b));emitSlots(T,arr);
  for(let i=0;i<n;i++)emitSlots(child[arr[i]],arr.filter((_,j)=>j!==i));
 }
 rule(T,zero);
 // scalar-null automata at each coordinate, accepting hyper-sum contains zero.
 const numMask=1<<(K+1);
 for(let i=0;i<n;i++){
  const R=Array.from({length:numMask},state);rule(T,R[1]);
  for(const b of coeff)rule(child[idx(i,b)],R[plus(1,b)]);
  for(let mask=0;mask<numMask;mask++){
   if(mask&1)rule(R[mask],zero);
   for(const b of coeff){const x=idx(i,b),next=R[plus(mask,b)];rule(R[mask],literal[x],next);rule(R[mask],child[opposite(x)],next);}
  }
 }
 let changed=true,it=0;while(changed){changed=false;it++;
  for(const [out,x,y] of rules){let dest=states[out];if(y<0){for(const u of [...states[x]])if(!dest.has(u)){dest.add(u);changed=true;}}
   else for(const u of [...states[x]])for(const v of [...states[y]]){const z=sums[u*N+v];if(z>=0&&!dest.has(z)){dest.add(z);changed=true;}}
  }
 }
 let expected=0;
 for(let x=0;x<N;x++){let common=numMask-1;
  for(let i=0;i<n;i++){let mask=1;for(const b of coeff)for(let k=0;k<digits[x][idx(i,b)];k++)mask=plus(mask,b);common&=mask;}
  if(!!common)expected++;
  if(states[S].has(x)!==!!common)throw Error('grammar/common sum disagreement');
 }
 return {hyperfield:K===1?'Krasner':'sign',n,B,box:N,valid:expected,iterations:it,grammarStates:states.length,rules:rules.length};
}
function check(){return [run(1,2,4),run(1,3,4),run(2,2,2),run(2,3,2)];}
console.log(JSON.stringify(check()));
