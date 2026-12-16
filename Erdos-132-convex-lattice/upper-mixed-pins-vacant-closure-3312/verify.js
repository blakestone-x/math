"use strict";
function run(n,R,h,b,i,f,q){
 const ar=k=>[...Array(k).keys()],choose=(A,k)=>!k?[[]]:A.flatMap((x,j)=>choose(A.slice(j+1),k-1).map(c=>[x,...c])), N=R+2*(h-1), e=n-N-2*q-(h-q-f)-i;
 const row=[ar(2).map(t=>ar(R).filter(x=>x%2===t)),...ar(h-1).map(j=>[[R+2*j],[R+2*j+1]])],J=ar(h).map(g=>[0,1].map(t=>[row[g][t].at(-1),row[(g+1)%h][g===h-1?t^1:t][0]])),O=ar(N);
 function as(A,i,l,C){return i===A.length?(!l?[C]:[]):ar(l+1).flatMap(k=>as(A,i+1,l-k,{...C,[A[i]]:k}));}
 let left=0,ex,max=-99;
 if(e<0)return {e,left};
 for(const oc of choose(ar(h),q)){let vac=ar(h).filter(g=>!oc.includes(g));for(const fl of choose(vac.flatMap(g=>[g*2,g*2+1]),b)){
 const damage=fl.map(x=>[J[x>>1][x&1][0],J[x>>1][1^(x&1)][1]]),A=[...new Set(damage.flat())];
 for(const C of as(A,0,e,{})){let vi=A.filter(u=>C[u]>=2||C[u]===1&&u!==1&&u!==R-2);
 for(let k=0;k<=vi.length;k++)for(const K of choose(vi,k)){if(k+b+2*i<=R-4)continue;let short=[],occ=new Set(),fail=false;
 for(const u of K.filter(u=>u>=R&&C[u]===1)){const a=fl.filter((_,j)=>damage[j].includes(u));if(a.length!==1){fail=true;break;}let g=J.findIndex((P,j)=>j!==(a[0]>>1)&&P.some(x=>x.includes(u)));if(oc.includes(g)){occ.add(g);continue;}if(fl.some(x=>x>>1===g)){fail=true;break;}short.push([g,J[g].findIndex(x=>x.includes(u))]);}
 if(fail||short.some(([g,t])=>short.some(([r,w])=>r===g&&w!==t)))continue;
 for(const empty of choose(vac,f)){const full=vac.filter(g=>!empty.includes(g));for(const mask of ar(1<<full.length)){const sel=g=>full.includes(g)?(mask>>full.indexOf(g))&1:-1;
 const idle=O.filter(u=>(u>=R||u===1||u===R-2)&&!C[u]&&J.every((P,g)=>!P.some((A,t)=>A.includes(u)&&(oc.includes(g)||sel(g)===t)))).length;
 let direct=0;for(const g of vac){const f=fl.flatMap((x,j)=>x>>1===g?[j]:[]); if(f.length===2&&([0,1].some(j=>K.includes(J[g][0][j])&&K.includes(J[g][1][j]))||sel(g)>=0&&J[g][sel(g)^1].some(u=>K.includes(u))))direct++;if(f.length===1&&sel(g)>=0&&damage[f[0]].some(u=>K.includes(u)&&J[g][sel(g)^1].includes(u)))direct++;}
 const allowance=k+b+2*i-(R-4)-idle-occ.size-direct;if(allowance>0){left++;if(allowance>max){max=allowance;ex={oc,fl,C,K,empty,mask,J,allowance};}}
 }}
 }
 }}
 }
 return {e,left,max,ex};
}
function replay(){
 const rows=[];
 for(const n of [25,26])for(let q=0;q<=3;q++){
  const r=run(n,8,4,1,1,0,q);
  if(r.left)throw Error("h4 "+JSON.stringify(r));
  rows.push([n,8,4,1,1,q,r.e,r.left].join(" "));
 }
 for(const [b,i] of [[2,1],[1,2]]){
  const r=run(25,9,5,b,i,0,0);
  if(r.left)throw Error("n25 R9 "+JSON.stringify(r));
  rows.push([25,9,5,b,i,0,r.e,r.left].join(" "));
 }
 const remaining=[];
 const truth={ "2,1,0":52,"1,2,0":14,"2,1,1":24,"1,2,1":24 };
 for(const q of [0,1])for(const [b,i] of [[2,1],[1,2]]){
  const r=run(26,9,5,b,i,0,q);
  if(r.left!==truth[[b,i,q].join(",")]||r.max!==1)throw Error("n26 R9 "+JSON.stringify(r));
  remaining.push([26,9,5,b,i,q,r.e,r.left].join(" "));
 }
 return ["n R h b i q e positive",...rows,"Necessary relaxed R9 budgets at n26; each max excess 1:",...remaining].join("\n")+"\n";
}
if (typeof console!=="undefined") console.log(replay().trimEnd());
