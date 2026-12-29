// Independent exact arithmetic diagnostics for renewal and reconstruction.
// Run with node check.js. Uses integer common denominators.
let n=0,det=0;
for(let a=1;a<=7;a++)for(let l=0;l<=9;l++)for(let B=1;B<=23;B++)for(let x=0;x<=B;x++)for(let y=0;y<=B-x;y++){
 let A=BigInt(a),L=BigInt(l),D=BigInt(B),u=BigInt(x),v=BigInt(y),eta=A+L;
 let den=A*D+L*(u+v), z0=eta*u,z1=eta*v,zc=A*(D-u-v);
 if(z0+z1+zc!==den)throw Error("sum");
 if(A*z0*D!==u*(eta*den-L*(z0+z1)))throw Error("inverse");
 if(A*z1*D!==v*(eta*den-L*(z0+z1)))throw Error("inverse");
 if(z0*eta*D!==u*eta*den+L*(D-u-v)*z0)throw Error("renewal");
 n++;
}
for(let u=1n;u<=7n;u++)for(let v=1n;v<=7n;v++)for(let U=-5n;U<=5n;U++)for(let V=-5n;V<=5n;V++)for(let g=-3n;g<=3n;g++)for(let r=1n;r<=5n;r++){
 let W=u*V-v*U;if(!W)continue;
 let p=3n*r*u-g*U,q=3n*r*v-g*V;
 if(v*p-u*q!==g*W || p*V-q*U!==3n*r*W)throw Error("matrix");
 det++;
}
if(n!==181930||det!==201110)throw Error("count");
console.log({renewal:n,ode:det});

