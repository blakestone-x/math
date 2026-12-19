const assert = require('node:assert/strict');
function solving(a){
 const full=(1<<a.length)-1;
 const atomic=new Map(), moves=new Map();
 const indices=R=>Array.from({length:a.length},(_,i)=>i).filter(i=>R&(1<<i));
 const total=R=>indices(R).reduce((s,i)=>s+a[i],0);
 function one(R,d){
  if(!R)return -d;
  const key=R+':'+d;
  if(atomic.has(key))return atomic.get(key);
  const ans=Math.max(...indices(R).map(i=>{
    const x=a[i],S=R^(1<<i);
    return x<d?one(S,d-x):-one(S,x-d);
  }));
  atomic.set(key,ans);return ans;
 }
 function turn(R,d){
  const t=total(R); if(!R||t<d)return t-d;
  const key=R+':'+d;if(moves.has(key))return moves.get(key);
  let v=-Infinity;
  for(let U=R;U;U=(U-1)&R){
   const I=indices(U),s=total(U),largest=a[I.at(-1)];
   if(s>=d&&(I.length===1||s-largest<d))v=Math.max(v,-turn(R^U,s-d));
  }
  moves.set(key,v);return v;
 }
 const openings=F=>a.map((x,i)=>-F(full^(1<<i),x));
 const x=openings(one),y=openings(turn);assert.deepEqual(x,y);
 return x;
}
const minShift=a=>{
 const k=a.length/2,sum=x=>x.reduce((s,y)=>s+y,0);
 return Math.max(1,1+sum(a.slice(k+1))-sum(a.slice(0,k)));
};
const u=[0,13,17,20,23,25,30,34],w=[0,1,3,4,5,7];
assert.equal(minShift(u),40);assert.equal(minShift(w),9);
for(let M=1;M<=120;M++){
 const v=solving(u.map(x=>x+M));
 assert.equal(Math.max(...v),M===2?2:M<=31?4:M===32?0:-2);
 if(M>=33)assert.deepEqual(v,[-22,-2,-10,-12,-6,-6,-6,-4]);
}
for(let M=1;M<=250;M++){
 const v=solving(w.map(x=>x+M));
 assert.equal(Math.max(...v),M<=6?0:2);
 if(M>=7)assert.deepEqual(v,[-4,-2,-2,-2,-2,2]);
}
const widths=[];
for(let W=5;W<=6;W++)for(let a=1;a<W;a++)for(let b=a+1;b<W;b++)
for(let c=b+1;c<W;c++)for(let d=c+1;d<W;d++){
 const row=[0,a,b,c,d,W],sum=row.reduce((s,t)=>s+t,0);
 if(Array.from({length:5},(_,i)=>i+1).some(i=>row.slice(i+1).some(x=>row[i]+x===sum/2)))
 widths.push([row,solving(row.map(x=>x+minShift(row)))]);
}
assert.deepEqual(widths,[
 [[0,1,2,3,4,6],[-4,-2,-2,0,-2,0]],
 [[0,1,2,4,5,6],[-4,-2,-2,0,-2,0]],
 [[0,2,3,4,5,6],[-4,0,-2,-2,-2,0]]
]);
console.log({eightShifts:120,sixShifts:250,balancedSmallWidths:widths.length});
