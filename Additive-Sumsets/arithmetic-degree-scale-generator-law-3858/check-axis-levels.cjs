const gcd=(a,b)=>b?gcd(b,a%b):a;
let axes=0,congruences=0,nonempty=0,full=0,ambiguousReps=0;
for(let b=4;b<=100;b++)for(let p=1;p<b;p++)for(let q=p+1;q<b;q++){
 if(gcd(gcd(p,q),b)!==1)continue;
 const g=b/gcd(p,b);if(g*g>=b)continue;
 const u2=b/g;
 const sole=[0,0,u2,0],weights=[0,p,q,b];
 let k=0, all=[];
 for(let x=-u2+1;x<0;x++){
  const N=p*x+q*u2;
  if(N%b)continue;
  const F3=-N/b,F0=-x-u2-F3;
  if(F3>=0||F0>=0)continue;
  const m=[-F0,-x,0,-F3];
  if(m.reduce((a,b)=>a+b,0)!==u2||m.reduce((a,b,i)=>a+b*weights[i],0)!==q*u2)throw Error("not same fiber");
  ++k;
 }
 for(let j=0;j<=u2;j++) for(let l=0;l<=u2-j;l++){
  const slope=q*u2-p*j-q*l;
  if(slope<0||slope%b)continue;
  const h=slope/b,i=u2-j-l-h;
  if(i<0)continue;
  if(l!==0&&l!==u2)throw Error("other Y layer");
  all.push([i,j,l,h]);
 }
 if(!all.some(m=>m[2]===u2))throw Error("missing pure point");
 if(k){
  ++nonempty;full+=k;if(k>1)ambiguousReps++;
  if(all.filter(m=>m[2]===0&&m[0]>0&&m[1]>0&&m[3]>0).length!==k)throw Error("lost same-fiber reps");
  const cand=all.find(m=>m[2]===0&&m[0]>0&&m[1]>0&&m[3]>0);
  for(const m of all)if(m[2]===0&&!m.some((z,i)=>z>0&&cand[i]>0))throw Error("lower layer disconnected");
 }
 ++axes;
}
for(let b=4;b<=30;b++)for(let a=-5;a<=5;a++)for(let c=-5;c<=5;c++){
 if(!a||!c||gcd(Math.abs(a),Math.abs(c))!==1)continue;
 let r=0,s=0;out:for(let z=-5;z<=5;z++)for(let w=-5;w<=5;w++)if(a*z+c*w===1){r=z;s=w;break out;}
 for(let p=1;p<b;p++)for(let q=p+1;q<b;q++){
  const d=gcd(Math.abs(a*p+c*q),b),j=-s*p+r*q;
  if(gcd(gcd(p,q),b)!==gcd(Math.abs(j),d))throw Error("Bezout unit failure");
  congruences++;
 }
}console.log({axes,nonempty,full,ambiguousReps,congruences});