// Arithmetic replay of weighted collective crown routing; not a check of LP or graph isomorphism.
const clip=(x,l,r)=>Math.min(r,Math.max(l,x));
function verify(m,mods){
 const D=mods.reduce((z,u)=>z+u.w*u.d,0), SD=mods.reduce((z,u)=>z+u.s*u.d,0);
 const ds=Math.max(...mods.map(u=>u.d));
 if(3*D<8*(m+ds-2))return 0;
 const E=Math.max(mods.reduce((z,u)=>z+u.w*u.ell+u.s,0),Math.ceil(12*(D+SD)*m/D));
 const den=5*m*D, cost=Array(m).fill(0), ch=Array(m+1).fill(0);
 const activ=[];
 for(const u of mods)for(let neg=0;neg<=1;neg++)for(let i=0;i<m;i++){
   const f=clip(i+(neg?u.d:-u.d),0,m-1);if(f===i)continue;
   const k=1+Math.floor((neg?i:m-1-i)/u.d), t=6*u.d*k;
   activ.push([i,t]);
   const rootParity=neg^u.r, attParity=rootParity^(u.ell&1);
   const x=i+((i&1)^attParity), y=f+((f&1)^rootParity);
   if(Math.abs(y-x)>u.ell || (Math.abs(y-x)^u.ell)&1)throw Error("routing");
   cost[i]-=t*(u.w*Math.abs(y-x)+u.s);cost[f]+=t*u.s;
   for(let g=Math.min(x,y);g<Math.max(x,y);g++)cost[g]+=t*u.w;
   const ineg=i+((i&1)^neg), fneg=f+((f&1)^neg), b=-u.w-u.a;
   ch[ineg]-=t*b; ch[2*i+1-ineg]-=t*u.a; ch[fneg]+=t*b; ch[2*f+1-fneg]+=t*u.a;
 }
 if(cost.reduce((x,y)=>x+y,0)!==0)throw Error("load conservation");
 for(const v of cost)if(5*D*v>6*(D+SD)*den||5*D*v<-12*(D+SD)*den)throw Error("cost envelope");
 // q_i in denominator E*den; activation t in denominator den.
 const q=cost.map(v=>E*5*D-v);
 for(const [i,t] of activ)if(2*E*t>q[i])throw Error("activation");
 for(let x=0;x<=m;x++){
  const g=E*ch[x]-(q[x-1]??0)-(q[x]??0);
  if(x>0&&x<m&&g<0)throw Error("interior charge");
  if((x===0||x===m)&&m*g<-E*E*den)throw Error("endpoint charge");
 }
 return activ.length;
}
let cols=0,profiles=0;
for(let m=3;m<=55;m+=2)for(let p=0;p<60;p++){
 const u=Array.from({length:3+p%7},(_,i)=>{
   const w=2+((p*149+i*5)%9);const d=1+((p*11+i*13)%(m-1));const s=(p*17+i*3)%29;
   return {w,d,s,a:(p*13+5*i)%(s+1),ell:d+(3*p+i)%9,r:(i+p)%2};
 });
 const n=verify(m,u);if(n){cols+=n;profiles++;}
}
console.log({cols,profiles});
