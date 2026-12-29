const mod=(a,n)=>((a%n)+n)%n;
const inv=(a,n)=>{for(let b=1;b<n;b++)if(mod(a*b,n)==1)return b;throw Error("nonunit")};
let evalPairs=0,crtRoots=0,fullPower=0;
for(let m=1;m<=30;m++){let d=2*m+1,a=m*(m+1),im=inv(m,d),inext=inv(m+1,d);
 // The two S residues are scalar A,C. Enumerate every possible pair, exact inverse.
 for(let A=0;A<d;A++)for(let C=0;C<d;C++){
  let u=[A,mod(im*C,d)],v=[A,mod(inext*C,d)];
  if(u[0]!=v[0]||mod(u[1]+v[1],d)!=0)throw Error("pullback");
  let recC=[mod(a*(u[1]-v[1]),d),mod(u[0]-v[0],d)];
  let recA=[mod((m+1)*v[0]-m*u[0],d),mod((m+1)*v[1]-m*u[1],d)];
  if(recC[0]!=C||recC[1]||recA[0]!=A||recA[1])throw Error("inverse");
  evalPairs++;
 }
 let tmp=d;
 for(let q=3;q<=tmp;q+=2)if(tmp%q==0){let qe=1;while(tmp%q==0){tmp/=q;qe*=q}if(q%4!==1)continue;
  const roots=[];for(let s=0;s<qe;s++)if(mod(s*s-a,qe)==0)roots.push(s);
  if(roots.length!=2||mod(roots[0]+roots[1],qe)!=0)throw Error("split");
  crtRoots++;
  const s=roots[0],seen=new Set();for(let x=0;x<qe;x++)for(let y=0;y<qe;y++){
   const p=mod(x+s*y,qe),n=mod(x-s*y,qe);seen.add(p*qe+n);
  }if(seen.size!==qe*qe)throw Error("CRT");
 }
}
for(const n of [5,13,17,25,29])for(let j=0;j<n;j++)for(let k=0;k<n;k++){
 // u0+=(j),u0-=u unit; v0+=v unit,v0-=k. choose k or j so common product.
 for(let u=1;u<n;u++)if((()=>{try{inv(u,n);return true}catch{return false}})()){
  // deterministic sample v to ensure no need 4-loop; both signs and every eps+ unit representative.
  let v=mod(j+k+u,n);try{inv(v,n)}catch{continue}if(mod(j*v-u*k,n)!=0)continue;
  for(let sign of [-1,1]){
   let ep=mod(j+2*k+1,n);try{inv(ep,n)}catch{ep=1}
   let em=mod(sign*v*inv(u,n)*inv(ep,n),n);
   let up=mod(ep*j,n),um=mod(em*u,n),vp=mod(sign*v*inv(ep,n),n),vm=mod(sign*k*inv(em,n),n);
   if(um!==vp||up!==vm)throw Error("full power");
   fullPower++;
  }
 }
}
console.log(JSON.stringify({evalPairs,crtRoots,fullPower}));
