// Exact integer arithmetic within Number's safe range; no floating point estimates.
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
const mod=(x,m)=>(x%m+m)%m;
function bez(a,b){if(!b)return [1,0];let [x,y]=bez(b,a%b);return [y,x-Math.floor(a/b)*y];}
const assert=(p,tag)=>{if(!p)throw Error(JSON.stringify(tag));};
let curves=0, vtwo=0, transverseOne=0, inside=0, outside=0, endpoints=0, cores=0, left=0,right=0, bdryLeft=0,bdryRight=0, higher=0,higherZero=0;
const dirs=[[1,1,2],[1,1,3],[2,1,2],[3,2,1],[4,3,1],[3,2,2],[5,2,1]];
for (const [A,B,g] of dirs) for(let b=180+g;b<=720;b+=37*g) {
 const n=b/g;if(!Number.isInteger(n))continue;
 const [z1,z2]=bez(B,A);let taken=0;
 for(let h=1-g*B;h<0;h++)if(gcd(h,g)===1)for(let p=1;p<b;p++){
   const q=(A*p-h*n)/B;
   if(!Number.isInteger(q)||q<=p||q>=b||gcd(gcd(p,q),b)!==1)continue;
   if(Math.min(p,q-p,b-q)<4*g*g*(A*A+B*B))continue;
   if(taken++%11!==0)continue;
   curves++;
   const qg=gcd(q,b), qr=b/qg,qinv=qr===1?0:mod(bez(q/qg,qr)[0],qr);
   const F=(xx,yy)=>{const Z=-(p*xx+q*yy)/b;assert(Number.isInteger(Z),["lift",b,p,q,xx,yy]);return [-xx-yy-Z,xx,yy,Z];};
   function fiber(U){
      const plus=U.map(z=>Math.max(0,z)), minus=U.map(z=>Math.max(0,-z));
      const msk=u=>u.reduce((x,j,i)=>x|(j>0?1<<i:0),0);
      const degree=plus.reduce((a,z)=>a+z,0), s=p*plus[1]+q*plus[2]+b*plus[3];
      let masks=0,total=0;
      for(let r=0;r<=degree;r++){
       const t=s-p*r;if(t<0)break;if(t%qg!==0)continue;
       for(let l=mod((t/qg)*qinv,qr);l<=degree-r && q*l<=t;l+=qr){
         const r3=(t-q*l)/b,r0=degree-r-l-r3;if(r0<0)continue;
         assert(Number.isInteger(r3),["fiber",U,p,q,b,r,l,r3]);masks|=1<<msk([r0,r,l,r3]);total++;
       }
      }
      let reach=msk(plus),change=true;while(change){change=false;for(let i=1;i<16;i++)if((masks&(1<<i))&&(reach&i)&&(reach|i)!==reach){reach|=i;change=true;}}
      return {total,connected:(reach&msk(minus))!==0};
   }
   assert(fiber(F(g*A,-g*B)).total===2,["v",p,q,b]);vtwo++;
   let phase=0;if(g>1){let hinv=mod(bez(mod(h,g),g)[0],g);phase=mod(-hinv*(p*z1+q*z2),g);}
   const X0=n*z1+A*phase,Y0=n*z2-B*phase, stepA=g*A,stepB=g*B;
   let ntwo=0;
   let lo=Math.floor(-X0/stepA)-2,hi=Math.ceil((b/(g*B)-X0)/stepA)+2;
   for(let j=lo;j<=hi;j++){
    const X=X0+j*stepA,Y=Y0-j*stepB,U=F(X,Y),out=fiber(U),inSliver=X> -stepA&&Y> -stepB;
    transverseOne++;
    if(inSliver){assert(out.total===2,["inside",A,B,g,b,p,q,h,X,Y,U,out]);ntwo++;inside++;endpoints+=+(X===0||Y===0);cores+=+(X>0&&Y>0);left+=+(X<0);right+=+(Y<0);}
    else{assert(out.connected,["outside",A,B,g,b,p,q,h,X,Y,U,out]);outside++;bdryLeft+=+(X===-stepA);bdryRight+=+(Y===-stepB);}
   }
   const R=mod(X0,stepA),D=g*g*A*B;
   const expected=Math.ceil((b-R*g*B)/D)+1+(R>0);
   assert(ntwo===expected,["phase",A,B,g,b,p,q,h,R,ntwo,expected]);
   for(let m=2;m<=4;m++){
    const V=F(stepA,-stepB),U0=F(m*X0,m*Y0), tested=new Set();
    for(let i=0;i<4;i++){const j=Math.floor(-U0[i]/V[i]);for(let s=-1;s<=2;s++)tested.add(j+s);}
    for(const j of tested)if(gcd(j,m)===1){
     const U=F(m*X0+j*stepA,m*Y0-j*stepB),out=fiber(U);higher++;higherZero+=+U.includes(0);
     assert(out.connected,["higher",A,B,g,b,p,q,h,m,j,U,out]);
    }
   }
 }
}
console.log({curves,vtwo,transverseOne,inside,outside,endpoints,cores,left,right,bdryLeft,bdryRight,higher,higherZero});
