// Exact integer arithmetic diagnostics for Liu–Tang BHW enumeration.
// All products well within Number.MAX_SAFE_INTEGER on these finite ranges.
const gcd=(a,b)=>{a=Math.abs(a);b=Math.abs(b);while(b){[a,b]=[b,a%b]}return a};
const mod=(a,m)=>((a%m)+m)%m;
function egcd(a,b){if(!b)return [Math.abs(a),Math.sign(a),0];let [g,x,y]=egcd(b,a%b);return [g,y,x-Math.trunc(a/b)*y]}
function canon(a,b,d){let keys=[];for(let swap=0;swap<2;swap++)for(let sg1 of [-1,1])for(let sg2 of [-1,1]){let x=swap?b*sg1:a*sg1,y=swap?d*sg1:0,z=swap?a*sg2:b*sg2,w=swap?0:d*sg2;let [g,p,q]=egcd(x,y),h=a*d/g;keys.push(g+","+mod(p*z+q*w,h)+","+h)}return keys.sort()[0]}
let forms=0,valid=0,classes=0,unitInterior=0,points=0,units=0,orbits=0,primitive=0,types=[0,0,0,0];
for(let m=1;m<=1000;m++){let q=2*m,U=[];for(let u=1;u<q;u++)if(gcd(u,q)==1)U.push(u);
let rp=U.filter(u=>mod(u*u,q)==1%q).length,rm=U.filter(u=>mod(u*u,q)==mod(-1,q)).length,count=m===1?1:(U.length+rp+rm)/4;
if(m<=400){let C=new Set;for(let a=1;a<=m;a++)if(m%a===0){let d=m/a;for(let b=0;b<d;b++){forms++;if(gcd(a+b,d)!==1||gcd(a-b,d)!==1)continue;valid++;C.add(canon(a,b,d))}}classes+=C.size;if(C.size!==count)throw Error("HNF "+m)}
if(m<=150){let line=0;for(let u of U){unitInterior++;let a=(u+1)/2,b=(u-1)/2,col=true,x1=m>1?Math.floor((u+m)/q):0;for(let y=1-m;y<m;y++){let x=Math.floor((u*y+m)/q);let inside=z=>Math.abs(m*z-b*y)+Math.abs(-m*z+a*y)<m;if(!inside(x)||inside(x-1)||inside(x+1))throw Error("slice");if(x!==x1*y)col=false;points++}if(col)line++}if(line!==(m===1?1:2))throw Error("collinear")}
if(m>1){units+=U.length;let seen=new Set,pc=0,oc=0;for(let u of U){if(seen.has(u))continue;let inv=mod(egcd(u,q)[1],q);let arr=[u,mod(-u,q),inv,mod(-inv,q)];let p=gcd((u+1)/2,m)===1&&gcd((u-1)/2,m)===1;for(let v of arr){seen.add(v);if(p!==(gcd((v+1)/2,m)===1&&gcd((v-1)/2,m)===1))throw Error("primitive orbit")}pc+=+p;oc++;let ty=(u===1||u===q-1)?0:mod(u*u,q)===1?1:mod(u*u,q)===q-1?2:3;types[ty]++}if(oc!==count)throw Error("unit count");let prod=1,n=m;for(let p=3;p<=n;p+=2)if(n%p===0){let pa=1;while(n%p===0){n/=p;pa*=p}prod*=pa/p*(p-3)}let expected=m%2===0?0:(prod+rm)/4;if(pc!==expected)throw Error("primitive count");primitive+=pc;orbits+=oc}
}
console.log({forms,valid,classes,unitInterior,points,units,orbits,primitive,types});
