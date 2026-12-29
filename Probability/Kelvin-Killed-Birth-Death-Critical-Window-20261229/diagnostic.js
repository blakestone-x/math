function D(z){return z*(2-99*z+z*z)/(2+z)}
function cross(th){let lo=.01,hi=.03;for(let k=0;k<80;k++){let x=(lo+hi)/2;if(D(x)>th)lo=x;else hi=x}return (lo+hi)/2}
function sim(f,z,N=16384){let a=f(0)+f(z);for(let i=1;i<N;i++)a+=(i%2?4:2)*f(z*i/N);return a*z/(3*N)}
function smooth(th,z){return Math.log((2+z+z*z)/(th*(2+z)+100*z*z))}
function FM(th){const z=cross(th);return z*(Math.log(z)-1)+sim(x=>smooth(th,x),z)}
let lo=.0026,hi=.0027;for(let i=0;i<62;i++){let th=(lo+hi)/2;if(FM(th)>0)lo=th;else hi=th}
let theta=(lo+hi)/2,z=cross(theta),a=sim(x=>(2+x)/(theta*(2+x)+100*x*x),z);
function b(th,x){return -x*(x+6)/((2+x)*(2+x+x*x))+200*x/((2+x)*(th*(2+x)+100*x*x))}
function amp(th){let zz=cross(th),Fdd=1/zz+(1+2*zz)/(2+zz+zz*zz)-(th+200*zz)/(th*(2+zz)+100*zz*zz);return 2*Math.PI*Math.pow(th,1.5)*Math.exp(sim(x=>b(th,x),zz))/Math.sqrt(-Fdd)}
function rates(e,th,i){let f=n=>1+n*(n-1);
 function pg(n){let m=n+1,a=f(n),g=f(m),h=e*m*a,l=a+e*n/m,de=a*g+l*(g+h);return {pa:a*g/de,d:h*l/de}}
 let l=th/e+e*(100*f(i)+i/(i+1))*pg(i).pa;
 let m=i+e*f(i)*pg(i-1).d;return [l,m/l];}
function prob(e,th){let N=Math.floor(1/e),sum=0,p=0;
 let max=-Infinity,vals=[];for(let i=2;i<N;i++){p+=Math.log(rates(e,th,i)[1]);vals.push(p);if(p>max)max=p}
 for(let x of vals)sum+=Math.exp(x-max);
 let logS=max+Math.log(sum);
 let D0=2+2*e+e*e,lam0=th/e+100*e/D0,mu1=1+e*e/D0,kap0=100*e*e*(1+e)/D0,kap1=e**3/D0,del1=kap0/lam0,v1=1+del1,del2=(mu1*del1+kap1*v1)/rates(e,th,1)[0],v2=v1+del2;
 return {logS,H:1/(1+Math.exp(Math.log(del2/v2)+logS)),bottom:del2/v2/e**4};}
let C=amp(theta),B=(50/theta**2+.5/theta)*C;
let results=[];for(let e of [1e-3,1e-4,1e-5,1e-6]){let th=theta-e/a*(2*Math.log(1/e)-Math.log(B));if(th<=0)continue;
 let hit=prob(e,th),zz=cross(th),fm=FM(th),pred=1/(1+(50/th**2+.5/th)*amp(th)*e*e*Math.exp(fm/e));results.push({e,th,hit,pred,logSError:hit.logS-(Math.log(amp(th))-2*Math.log(e)+fm/e)})}
console.log({theta,z,a,C,B,results});


