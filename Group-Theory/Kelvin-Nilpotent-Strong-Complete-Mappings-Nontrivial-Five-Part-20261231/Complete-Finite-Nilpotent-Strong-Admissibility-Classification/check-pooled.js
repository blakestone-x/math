
const maps=[[[0,2,4,6,3,1,7,5],[0,3,5,4,2,1,7,6],[4,0,5,3,2,7,1,6]],[[0,2,4,6,1,3,7,5],[1,0,6,5,3,2,4,7],[2,4,1,5,7,3,6,0]]];
const mod=(x,n)=>(x%n+n)%n;
let reports=[],total=0,checks=0;
for(let typ=0;typ<2;typ++){
 let e=2*typ,H=maps[typ],mulE=(g,h)=>mod(g%4+(g>=4?-1:1)*(h%4)+e*(g>=4)*(h>=4),4)+4*((g>>2)^(h>>2));
 let invE=g=>Array.from({length:8},(_,x)=>x).find(x=>mulE(g,x)===0&&mulE(x,g)===0);
 let b=new Int8Array(8),delta=Array.from({length:3},()=>new Int8Array(8).fill(-1));
 for(let w=0;w<3;w++){let f=H[w],minus=f.map((h,g)=>mulE(invE(g),h));if(new Set(f).size!==8||new Set(minus).size!==8)throw Error("not orthom");
  for(let g=0;g<8;g++){let q=minus[g],z=mulE(g,f[g]),v=b[z]++;if(v>=3)throw Error("overpool");delta[w][q]=mod(v-w,3)}
 }
 if(b.some(x=>x!==3))throw Error("underpool");
 for(let r=3;r<=10;r++){
 let m=3**(r-2),k=m/3,t=(m+1)/2,eps=j=>j>=2*k&&j<=(5*k-3)/2?1:2,
 beta=(i,j)=>{if(i===0)return (j>0&&j<k)||j===2*k?0:j>=k&&j<2*k?1:2;if(i===1)return Math.floor(mod(j+t,m)/k);let z=mod(j+1,m);return z>0&&z<=k?0:(z>k&&z<2*k)||z===0?1:2;};
 for(let i=0;i<3;i++)for(let j=0;j<k;j++)if(new Set([0,1,2].map(a=>beta(i,j+a*k))).size!==3)throw Error("E1");
 for(let j=0;j<m;j++){let d=mod(2*j,m),v=[];for(let i=0;i<3;i++){let jj=mod(j-i*t,m);v.push(mod(beta(i,jj)-i*eps(jj)-(jj+d>=m?1:0),3))}if(new Set(v).size!==3)throw Error("E2 "+[m,j,v])}
 for(let c=0;c<=1;c++){
  let n=72*m,F=new Int32Array(n).fill(-1),enc=(g,u,v,j)=>g+8*(u+3*v+9*j);
  for(let j=0;j<m;j++)for(let i=0;i<3;i++)for(let h=0;h<3;h++)for(let g=0;g<8;g++){
   let w=mod(h+i,3),Hh=H[w][g],q=mulE(invE(g),Hh),dd=delta[w][q],s=1-c*(j+i),D=1+c*(i-j),
    x=enc(g,h,mod(c*j*h+i*eps(j),3),j),y=enc(Hh,mod(-h+i,3),mod(s*h+beta(i,j)+D*i+dd,3),mod(3*j+i,m));
   if(F[x]!==-1)throw Error("bad domain");F[x]=y;
  }
  let nP=3*m,M=N=>mod(N,nP);
  function unpack(z){let g=z%8,q=Math.floor(z/8),u=q%3,v=Math.floor(q/3)%3,j=Math.floor(q/9);return[g,u,j+m*v]}
  function pack(g,u,a){return enc(g,u,Math.floor(a/m),a%m)}
  function prod(x,y){let [g,u,a]=unpack(x),[h,v,b]=unpack(y);return pack(mulE(g,h),mod(u+v,3),M(a+(1+c*m*u)*b))}
  function inv(x){let [g,u,a]=unpack(x);return pack(invE(g),mod(-u,3),M(-(1-c*m*u)*a))}
  let seen=[new Uint8Array(n),new Uint8Array(n),new Uint8Array(n)],fail=null;
  for(let x=0;x<n;x++){let y=F[x],out=[y,prod(x,y),prod(inv(x),y)];for(let k=0;k<3;k++)if(seen[k][out[k]]++){fail=[x,k,out[k]];break}if(fail)break}
  reports.push({typ,r,c,n,fail});if(!fail){total+=n;checks+=3*n}else if(c===0||r>=4)throw Error("candidate fail "+JSON.stringify(reports.at(-1)));
 }
 }
}
console.log({reports,total,checks});
