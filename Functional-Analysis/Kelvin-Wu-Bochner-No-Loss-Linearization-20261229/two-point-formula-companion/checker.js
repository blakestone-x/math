// Exact diagnostics of the p=4 envelope in scaled coordinates; no numerical proof claim.
const sq=x=>x*x, dot=(x,y)=>x.reduce((s,v,i)=>s+v*y[i],0n), norm=x=>dot(x,x), plus=(x,y,c)=>x.map((v,i)=>v+c*y[i]);
let seed=153217n;
const rnd=n=>{seed=(1664525n*seed+1013904223n)&0xffffffffn;return Number(seed%BigInt(n));};
let c=0,inside=0,outside=0,chord=0,hess=0;
for(let i=0;i<24000;i++){
 const n=1+rnd(7),A=1n+BigInt(rnd(11)),d=Array.from({length:n},()=>BigInt(rnd(13)-6)),z=Array.from({length:n},()=>BigInt(rnd(31)-15)),h=Array.from({length:n},()=>BigInt(rnd(13)-6));
 const D=norm(d),R=norm(z),P=dot(d,z),q=3n*(A+1n)*D;
 // Scaled raw objective: L^4=A+1, W=(z+d)/A.
 const G=sq(norm(plus(z,d,A+1n)))-(A+1n)*sq(norm(plus(z,d,1n)));
 const C=sq(norm(d.map(v=>(A+1n)*v)))-(A+1n)*sq(D);
 const linear=4n*((A+1n)**3n-(A+1n))*D*P;
 const dep=-A*R*R+2n*A*(A+1n)*D*R+4n*A*(A+1n)*P*P;
 if(G!==C+linear+dep)throw Error('expansion');
 c++;
 // Hessian scaled, tested without removing affine.
 let H;
 if(R<=q){inside++;H=8n*A*(A+1n)*(sq(dot(d,h))-D*norm(h)); // negative semidefinite interior
 const delta=A*sq(q-R);
 const form=A*q*q+4n*A*(A+1n)*(P*P-D*R);
 if(dep+delta!==form)throw Error('inside envelope');
 }else{outside++;H=-4n*A*R*norm(h)-8n*A*sq(dot(z,h))+4n*A*(A+1n)*D*norm(h)+8n*A*(A+1n)*sq(dot(d,h));}
 if(H>0n)throw Error('Hessian');hess++;
}
// Rational chords where q radius is integer: A=2, d coordinate unit, q²=9; scale d by Pythagorean hypotenuse 5,13,17,25 etc.
for(const [a,b,k] of [[3,4,5],[5,12,13],[8,15,17],[7,24,25],[20,21,29],[12,35,37]]){
 const A=2n,d=[BigInt(k),0n],t=3n*BigInt(a),y=3n*BigInt(b),q=9n*BigInt(k*k);
 const G=z=>sq(norm(plus(z,d,A+1n)))-(A+1n)*sq(norm(plus(z,d,1n)));
 if(norm([t,y])!==q)throw Error('sphere');
 for(let x=-t;x<=t;x++){const z=[x,y],H=G(z)+A*sq(q-norm(z));if(2n*t*H!==(x+t)*G([t,y])+(t-x)*G([-t,y]))throw Error('chord');chord++;}
}
console.log({c,inside,outside,hess,chord});
