// Exact integer certificate, Node.js (no dependencies).
const groups=[
 [
  1,
  "0,0,0,0"
 ],
 [
  2,
  "0,0,0,0;0,0,1,1"
 ],
 [
  2,
  "0,0,0,0;0,1,1,1"
 ],
 [
  2,
  "0,0,0,0;1,1,1,1"
 ],
 [
  3,
  "0,0,0,0;0,1,1,1;0,2,2,2"
 ],
 [
  3,
  "0,0,0,0;1,1,1,1;2,2,2,2"
 ],
 [
  4,
  "0,0,0,0;1,1,1,1;2,2,2,2;3,3,3,3"
 ],
 [
  4,
  "0,0,0,0;0,2,2,2;2,1,1,1;2,3,3,3"
 ],
 [
  4,
  "0,0,0,0;0,0,2,2;2,2,1,1;2,2,3,3"
 ],
 [
  4,
  "0,0,0,0;0,0,2,2;2,2,0,0;2,2,2,2"
 ],
 [
  4,
  "0,0,0,0;0,0,2,2;2,2,0,2;2,2,2,0"
 ],
 [
  5,
  "0,0,0,0;1,1,1,2;2,2,2,4;3,3,3,1;4,4,4,3"
 ],
 [
  5,
  "0,0,0,0;1,1,2,2;2,2,4,4;3,3,1,1;4,4,3,3"
 ],
 [
  6,
  "0,0,0,0;0,0,3,3;2,2,1,1;2,2,4,4;4,4,2,2;4,4,5,5"
 ],
 [
  6,
  "0,0,0,0;0,2,2,2;0,4,4,4;3,0,3,3;3,2,5,5;3,4,1,1"
 ],
 [
  6,
  "0,0,0,0;0,0,3,3;2,2,0,2;2,2,3,5;4,4,0,4;4,4,3,1"
 ]
];
const N=16, L=2*N*7;
const counts={};let cells=0;
for(const [j,key] of groups){
 const Q=key.split(';').map(s=>s.split(',').map(Number)), D=j*L;
 for(let c=0;c<4;c++){
  const comp=[0,1,2,3].filter(i=>i!==c), witnesses=[];
  for(let m=1;m<=9;m++) for(const q of Q) if(q[c]===m%j){
   const cap=m*D/7;
   const W=comp.map(k=>Array.from({length:2*N+1},(_,idx)=>{
    const t=idx-N, w=14*m*t+2*q[k]*L;
    const r=((w%(2*D))+2*D)%(2*D);
    const u=Math.min(D,Math.min(r,2*D-r)+7*m);
    return [u,Math.max(0,cap-u)];
   }));
   witnesses.push(W);
  }
  let largest=0, checked=0;
  for(let i=-N;i<=N;i++)for(let a=-N;a<=N;a++)for(let b=-N;b<=N;b++){
   if([i,a,b].reduce((x,t)=>x+Math.max(0,2*Math.abs(t)-1),0)>4*N)continue;
   checked++;
   let v=4*D;
   for(const W of witnesses){
    const x=W[0][N+i],y=W[1][N+a],z=W[2][N+b];
    const u=x[0]+y[0]+z[0]+x[1]+y[1]+z[1]-Math.min(x[1],y[1],z[1]);
    if(u<v)v=u;
   }
   if(v>=2*D)throw new Error(JSON.stringify({j,key,c,i,a,b,v,D}));
   if(v>largest)largest=v;
  }
  cells+=checked;
  (counts[j]??=[]).push([largest,D]);
 }
}
console.log(JSON.stringify({cells,counts}));