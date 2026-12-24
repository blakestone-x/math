// Independent finite regression check for sparse Farey fan candidate.
// Run with Node.js; exact integer generator steps and rational norm bounds.
"use strict";
const gcd=(a,b)=>{while(b){let t=a%b;a=b;b=t}return a};
const sq=v=>v[0]*v[0]+v[1]*v[1];
const isqrt=n=>{if(n<2n)return n;let x=1n<<BigInt(Math.ceil(n.toString(2).length/2));while(true){let y=(x+n/x)>>1n;if(y>=x)return x;x=y}};
const P=1000000000000n,PSQ=P*P;
const bounds=new Map();
function sb(v){
  let n=sq(v),b=bounds.get(n);
  if(!b){const L=isqrt(BigInt(n)*PSQ);b=[L,L*L===BigInt(n)*PSQ?L:L+1n];bounds.set(n,b)}
  return b;
}
let res=[];
for(let den of [1,10,100,1000,10000,100000]){
  let N=1;
  while(BigInt(N)**4n<10000n*BigInt(den))N++;
  let fan=[];
  for(let q=1;q<=N;q++)for(let p=0;p<=q;p++)if(gcd(q,p)==1)fan.push([q,p]);
  fan.sort((a,b)=>a[1]*b[0]-b[1]*a[0]);
  let G=new Map(fan.map(v=>[v.join(","),v])),cones=[];
  for(let i=1;i<fan.length;i++){
    let a=fan[i-1],b=fan[i];
    if(a[0]>b[0])[a,b]=[b,a];
    if(Math.abs(a[0]*b[1]-a[1]*b[0])!==1)throw Error("Farey determinant");
    let A2=sq(a),ab=a[0]*b[0]+a[1]*b[1];
    let J=Math.max(0,Number((BigInt(N*N-ab)+BigInt(A2)-1n)/BigInt(A2))),js=[0];
    while(js.at(-1)<J){
      let j=js.at(-1),dot=BigInt(ab+j*A2);
      let raw=Number(dot**3n/(100n*BigInt(den)*BigInt(A2)));
      let j2=Math.min(J,j+Math.max(1,raw));
      js.push(j2);
      let g=[b[0]+j2*a[0],b[1]+j2*a[1]];
      G.set(g.join(","),g);
    }
    cones.push({a,b,J,js});
  }
  let fail=0,tested=0,boundaryFail=0;
  for(let x=1;x<=400;x++)for(let y=0;y<=x;y++){
    let lo=0,hi=fan.length-1;
    while(hi-lo>1){let m=(lo+hi)>>1;if(fan[m][1]*x<=y*fan[m][0])lo=m;else hi=m}
    let {a,b,J,js}=cones[lo],det=a[0]*b[1]-a[1]*b[0];
    let k=(x*b[1]-y*b[0])/det,l=(a[0]*y-a[1]*x)/det,terms=[];
    if(k<0||l<0||!Number.isInteger(k)||!Number.isInteger(l))throw Error("Coefficient failure");
    if(l===0)terms=[[k,a]];
    else {
      let j=J,next=J;
      if(k<l*J){let i=0,h=js.length-1;while(h-i>1){let m=(i+h)>>1;if(l*js[m]<=k)i=m;else h=m}j=js[i];next=js[i+1]}
      let g=[b[0]+j*a[0],b[1]+j*a[1]],kp=k-l*j;
      if(next===j+1)terms=[[l-kp,g],[kp,[g[0]+a[0],g[1]+a[1]]]];
      else terms=[[l,g],[kp,a]];
    }
    let X=0,Y=0,upper=0n;
    for(let [c,g] of terms){
      if(c<0||!Number.isInteger(c)||!G.has(g.join(",")))boundaryFail++;
      X+=c*g[0];Y+=c*g[1];upper+=BigInt(c)*sb(g)[1];
    }
    if(X!==x||Y!==y)boundaryFail++;
    if(BigInt(den)*upper>BigInt(den+1)*sb([x,y])[0])fail++;
    tested++;
  }
  res.push({den,N,generators:G.size,tested,exactIntervalFailures:fail,routeMembershipOrEndpointFailures:boundaryFail});
}
console.log(JSON.stringify(res,null,2));
if(res.some(x=>x.exactIntervalFailures||x.routeMembershipOrEndpointFailures))process.exit(1);
