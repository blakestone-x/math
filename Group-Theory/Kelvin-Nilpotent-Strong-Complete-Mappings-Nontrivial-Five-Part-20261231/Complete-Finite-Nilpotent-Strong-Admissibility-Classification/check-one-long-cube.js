// Finite universal E×F3 template plus explicit one-long carry constructions.
const T={D:[[0,0],[6,1],[7,0],[3,2],[4,1],[2,2],[1,2],[5,1],[6,0],[0,1],[5,2],[1,1],[2,1],[3,2],[7,2],[4,0],[4,1],[2,0],[0,1],[6,2],[7,2],[1,0],[5,1],[3,2]],Q:[[0,0],[7,2],[3,1],[6,2],[4,1],[5,2],[1,0],[2,1],[2,2],[6,1],[4,2],[0,1],[1,2],[7,0],[3,0],[5,1],[3,2],[0,1],[6,1],[7,2],[2,0],[1,2],[5,1],[4,0]]};
const mod=(x,m)=>(x%m+m)%m;
function perm(A,n){if(A.length!==n||A.some(a=>a<0||a>=n)||new Set(A).size!==n)throw Error("permutation")}
let tests=0,inputs=0,templateChecks=0,arrayChecks=0;
for(let typ of ["D","Q"]){
 const mult=(a,b)=>mod(a%4+(a>=4?-b%4:b%4)+(typ==="Q"?2*(a>>2)*(b>>2):0),4)+4*((a>>2)^(b>>2)),inv=Array.from({length:8},(_,a)=>Array.from({length:8},(_,b)=>b).find(b=>mult(a,b)===0));
 const f=T[typ];for(let h=0;h<3;h++)perm(f.slice(8*h,8*h+8).map(a=>a[0]),8);templateChecks+=24;
 for(let sign of [1,-1,-2])perm(f.map(([y,w],a)=>{let g=a%8,h=a/8|0;return (sign===1?mult(g,y):mult(inv[g],y))+8*mod(w+(sign===-2?-h:h),3)}),24);templateChecks+=72;
 // all 3 by 3 by 3 elementary group, no carries
 let vals=[[],[],[]];
 for(let g=0;g<8;g++)for(let h=0;h<3;h++)for(let i=0;i<3;i++)for(let j=0;j<3;j++){
 let [y,w]=f[g+8*h],U=mod(-h+i,3),V=mod(h+2*j+i+w,3),J=i;
 vals[0].push(y+8*(U+3*V+9*J));vals[1].push(mult(g,y)+8*(mod(h+U,3)+3*mod(i+V,3)+9*mod(j+J,3)));vals[2].push(mult(inv[g],y)+8*(mod(U-h,3)+3*mod(V-i,3)+9*mod(J-j,3)));
 }for(let a of vals)perm(a,216);tests++;inputs+=216;
 for(let m=3;m<=6561;m*=3){let k=m/3,t=(m+1)/2,eps=j=>j>=2*k&&j<=(5*k-3)/2?1:2,beta=(i,j)=>{if(i===0)return (j>0&&j<k)||j===2*k?0:j>=k&&j<2*k?1:2;if(i===1)return Math.floor(mod(j+t,m)/k);let z=mod(j+1,m);return z>0&&z<=k?0:z>k&&z<2*k||z===0?1:2};
 for(let i=0;i<3;i++)for(let j=0;j<k;j++){perm([0,1,2].map(a=>beta(i,j+a*k)),3);arrayChecks++}
 for(let j=0;j<m;j++){let d=mod(2*j,m),a=[0,1,2].map(i=>{let jj=mod(j-i*t,m);return mod(beta(i,jj)-i*eps(jj)-+(jj+d>=m),3)});perm(a,3);arrayChecks++}
 for(let nonab of [false,true]){if(nonab&&m===3)continue;let n=72*m,seen=Array.from({length:3},()=>new Uint8Array(n)),domain=new Uint8Array(n);
 const pack=(g,U,X)=>g+8*(mod(X,3*m)+3*m*mod(U,3)),apow=U=>nonab?1+m*U:1;
 const mulP=(u,x,v,y)=>[mod(u+v,3),mod(x+apow(u)*y,3*m)];
 const invP=(u,x)=>[mod(-u,3),mod(-apow(mod(-u,3))*x,3*m)];
 for(let g=0;g<8;g++)for(let h=0;h<3;h++)for(let i=0;i<3;i++)for(let j=0;j<m;j++){
 let v=mod((nonab?j*h:0)+i*eps(j),3),x=j+m*v,J=mod(3*j+i,m),s=nonab?2*i-j+1:1,D=nonab?i-j+1:1,[y,w]=f[g+8*h],U=mod(-h+i,3),V=mod(s*h+beta(i,j)+D*i+w,3),Y=J+m*V;
 if(domain[pack(g,h,x)]++)throw Error("domain");
 let [a,b]=mulP(h,x,U,Y),[ih,ix]=invP(h,x),[c,d]=mulP(ih,ix,U,Y);
 for(let [z,p]of [pack(y,U,Y),pack(mult(g,y),a,b),pack(mult(inv[g],y),c,d)].entries())if(seen[z][p]++)throw Error("collision "+typ+" "+m+" "+nonab+" "+z);
 }tests++;inputs+=n;
 }
 }
}
console.log({tests,inputs,outputValues:3*inputs,templateChecks,arrayChecks,status:"PASS"});