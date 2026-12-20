"use strict";
const assert=require("node:assert/strict");
const B=[28993,3087,-4423,-4242,-3087,25906,4242,-181,-79,-4345,29289,-3318,4345,4266,3318,32607];
const Ds=[[-69,3,-276,-225,-3,-72,225,-51,0,-237,0,0,237,237,0,0],[-248,-738,35,-108,738,490,108,143,-316,-316,-237,-237,316,0,237,0],[337,1215,5,120,-1215,-878,-120,-115,395,395,237,0,-395,0,0,237]];
const center=[57,-131,-96],A0=B.map((x,i)=>100*x+center.reduce((s,z,k)=>s+z*Ds[k][i],0)),T=15000000;
const dot=(a,b)=>a.reduce((s,x,j)=>s+x*b[j],0), mul=(a,x)=>[0,1,2,3].map(i=>dot(a.slice(4*i,4*i+4),x));
const norm=([a,b,c,d])=>Math.max(Math.abs(a),Math.abs(b),Math.abs(a+b))+Math.max(Math.abs(c),Math.abs(d),Math.abs(c+d));
const abs=x=>x<0n?-x:x, IN=[1,10,100];
const digits=k=>[k%10,Math.floor(k/10)%10,Math.floor(k/100)%10];
const degree=k=>digits(+k).reduce((s,x)=>s+x,0);
const sc=(a,c)=>Object.fromEntries(Object.entries(a).map(([k,v])=>[k,v*c]));
const add=(a,b)=>{const s={...a};for(const k in b)s[k]=(s[k]??0n)+b[k];return s;};
const prod=(a,b)=>{const s={};for(const k in a)for(const j in b){const e=+k + +j;s[e]=(s[e]??0n)+a[k]*b[j];}return s;};
const derivative=(a,i)=>Object.fromEntries(Object.entries(a).filter(([k])=>digits(+k)[i]>0).map(([k,v])=>[+k-IN[i],v*BigInt(digits(+k)[i])]));
const rad=a=>Object.entries(a).filter(([i])=>+i>0).reduce((s,[i,v])=>s+abs(v)*2n**BigInt(degree(i)),0n);
const positive=a=>assert(a[0]>rad(a));
const det=a=>a.length===1?a[0][0]:a[0].reduce((s,v,i)=>s+(-1n)**BigInt(i)*v*det(a.slice(1).map(r=>r.filter((_,j)=>j!==i))),0n);
const detp=a=>a.length===1?a[0][0]:a[0].reduce((s,v,i)=>add(s,sc(prod(v,detp(a.slice(1).map(r=>r.filter((_,j)=>j!==i)))),(-1n)**BigInt(i))),{});
const polys=A0.map((a,i)=>({0:BigInt(a),1:BigInt(Ds[0][i]),10:BigInt(Ds[1][i]),100:BigInt(Ds[2][i])}));
const matrix=Array.from({length:4},(_,i)=>polys.slice(4*i,4*i+4));
const P=detp(matrix),g=IN.map((_,i)=>derivative(P,i)),H=g.map(a=>IN.map((_,i)=>derivative(a,i)));
const H0=H.map(r=>r.map(p=>p[0])), Hd=det(H0);
for(let i=1;i<=3;i++)assert(det(H0.slice(0,i).map(r=>r.slice(0,i)))>0n);
const J=H0.map((r,i)=>r.map((_,j)=>(-1n)**BigInt(i+j)*det(H0.filter((_,k)=>k!==j).map(row=>row.filter((_,k)=>k!==i)))));
for(const r of J){
 const lip=r.reduce((s,a,k)=>s+abs(a)*H[k].reduce((b,x)=>b+rad(x),0n),0n);
 const centerShift=r.reduce((s,a,k)=>s+a*g[k][0],0n);
 assert(8n*lip<Hd&&4n*abs(centerShift)<Hd);
}
const K=[[1,0],[-1,0],[0,1],[0,-1],[1,-1],[-1,1]];
const V=K.flatMap(a=>[a.concat([0,0]),[0,0].concat(a)]);
// Norm bound throughout the whole parameter box, including noncontact vectors of arbitrarily large original norm.
const normAtCenter=Math.max(...V.map(x=>norm(mul(A0.map((a,i)=>a-(i%5===0?3000000:0)),x))));
const drift=Ds.reduce((s,d)=>s+2*Math.max(...V.map(x=>norm(mul(d,x)))),0);
assert(7*(3000000-normAtCenter-drift)>T);
const contacts=[];
for(let a=-6;a<=6;a++)for(let b=-6;b<=6;b++)for(let c=-6;c<=6;c++)for(let d=-6;d<=6;d++){
 const x=[a,b,c,d], n=norm(x);
 if(n>6||x.find(u=>u!==0)<=0||n===0||(a+24*b+4*c+17*d)%79!==0)continue;
 assert(n===5);
 const y=matrix.map(r=>r.reduce((s,p,i)=>add(s,sc(p,BigInt(x[i]))),{}));
 const upper=add(y[2],y[3]), lower=add(y[0],y[1]), phys=y.concat([upper,lower]);
 const sg=phys.map(p=>{assert(abs(p[0])>rad(p));return p[0]>0n?1:-1;});
 const f=sg.slice(0,4).map((a,i)=>(a+sg[i<2?5:4])/2);
 const beta=(sg[4]-sg[5])/2;
 const dotY=y.reduce((s,p,i)=>add(s,sc(p,BigInt(f[i]))),{});
 assert(dotY[0]===BigInt(T)&&rad(dotY)===0n);
 contacts.push({row:f.flatMap(a=>x.map(b=>BigInt(a*b))),y,beta:BigInt(beta)});
}
assert(contacts.length===15&&79n*P[0]===6059126881379604057335554825n);
const gcd=(a,b)=>{a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a;};
const R=(a,b=1n)=>{assert(b!==0n);if(b<0n){a=-a;b=-b;}const g=gcd(a,b);return [a/g,b/g];};
const ra=([a,b],[c,d])=>R(a*d+c*b,b*d),rm=([a,b],[c,d])=>R(a*c,b*d);
const rn=([a,b])=>[-a,b],ri=([a,b])=>R(b,a);
const cof=Array.from({length:16},(_,k)=>{let i=Math.floor(k/4),j=k%4;return sc(detp(matrix.filter((_,r)=>r!==i).map(r=>r.filter((_,s)=>s!==j))),(-1n)**BigInt(i+j));});
const rhs=cof.map((c,j)=>add(sc(c,25n*BigInt(T)),sc(P,-4n*(contacts[13].row[j]+contacts[14].row[j]))));
const rows=Array.from({length:16},(_,i)=>contacts.slice(0,13).map(c=>R(c.row[i])).concat(Array.from({length:16},(_,j)=>R(BigInt(i===j)))));
for(let i=0;i<13;i++){
 const k=rows.findIndex((r,j)=>j>=i&&r[i][0]!==0n);assert(k>=i);
 [rows[i],rows[k]]=[rows[k],rows[i]];
 const z=ri(rows[i][i]);rows[i]=rows[i].map(v=>rm(v,z));
 for(let j=0;j<16;j++)if(j!==i){const p=rn(rows[j][i]);rows[j]=rows[j].map((x,k)=>ra(x,rm(p,rows[i][k])));}
}
const den=rows.slice(0,13).flatMap(r=>r.slice(13)).reduce((s,[,d])=>s*d/gcd(s,d),1n);
const lambdas=rows.slice(0,13).map(r=>r.slice(13).reduce((s,[n,d],j)=>add(s,sc(rhs[j],(den/d)*n)),{})).concat([sc(P,4n*den),sc(P,4n*den)]);
for(const p of lambdas)positive(add(sc(p,20n),sc(P,-75n*den)));
const inward1=contacts.reduce((s,c,i)=>add(s,sc(prod(lambdas[i],c.y[1]),-c.beta)),{});
const inward2=contacts.reduce((s,c,i)=>add(s,sc(prod(lambdas[i],c.y[2]),c.beta)),{});
positive(add(sc(inward1,10n),sc(P,-75n*BigInt(T)*den)));positive(add(sc(inward2,10n),sc(P,-75n*BigInt(T)*den)));
const cert={contacts:contacts.length,pivotRank:13,contraction:"<1/8",centerShift:"<1/4",operatorNormCeiling:normAtCenter+drift,upperNumerator:String(79n*P[0]),upperDenominator:String(BigInt(T)**4n)};
console.log(cert);