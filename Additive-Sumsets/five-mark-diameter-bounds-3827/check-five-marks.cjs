"use strict";
// Run: node check-five-marks.cjs
function check() {
 const A=[[2,3,2],[2,-2,-3],[1,2,-2]], y=[-2,-1,1];
 const dot=(u,v)=>u.reduce((s,x,j)=>s+x*v[j],0);
 const left=(u,M)=>M[0].map((_,j)=>u.reduce((s,x,i)=>s+x*M[i][j],0));
 const det=([a,b,c])=>a.reduce((s,x,i)=>s+x*(b[(i+1)%3]*c[(i+2)%3]-b[(i+2)%3]*c[(i+1)%3]),0);
 const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a), w=left(y,A);
 if(det(A)!==35||det([y,w,left(w,A)])!==100)throw Error("determinants");
 const gauges=[];
 for(let i=-1;i<=1;i++)for(let j=-1;j<=1;j++)for(let k=-1;k<=1;k++){
  if([i,j,k].find(Boolean)!==1)continue;
  const [a,b,c]=A.map(row=>dot(row,[i,j,k]));
  gauges.push(Math.max(Math.abs(a),Math.abs(b),Math.abs(a+b))+Math.abs(c));
 }
 if(gauges.join()!=="5,6,5,5,8,5,5,8,5,5,11,8,8")throw Error("gauge");
 function family(m) {
  const p=[70*m*m-27*m+5,35*m*m-21*m+2,35*m**3-41*m*m-6*m+4,35*m**3-6*m*m-2*m+1];
  const M=A.map((r,i)=>r.map((a,j)=>m*a+(i===j?1:0)));
  const C=[...M,M[2].map((a,j)=>w[j]-a)];
  let normal=C.map((_,i)=>(i%2?-1:1)*det(C.filter((_,j)=>j!==i)));
  if(normal[3]<0)normal=normal.map(a=>-a);
  if(p.join()!==normal.join()||p.reduce(gcd)!==1)throw Error("primitive normal");
  if(!(0<p[1]&&p[1]<p[0]&&p[0]<p[2]&&p[2]<p[3]))throw Error("ordering");
  return p;
 }
 for(let m=10;m<=1000;m+=10) family(m);
 let sums=0;
 for(let h=1;h<=30;h++){
  const p=family(10*(Math.floor((h/5+22/7)/10)+1)), S=new Set();
  function iter(i,n,v){
   if(i===4){if(S.has(v))throw Error("collision");S.add(v);return;}
   for(let j=0;j<=n;j++)iter(i+1,n-j,v+j*p[i]);
  }
  iter(0,h,0);
  if(S.size!==(h+1)*(h+2)*(h+3)*(h+4)/24)throw Error("coverage");
  sums+=S.size;
 }
 return {latticeDirections:gauges.length,families:100,orders:30,sums};
}
console.log(check());
