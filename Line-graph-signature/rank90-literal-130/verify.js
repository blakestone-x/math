'use strict';
const strict={"15":5,"18":6,"22":7,"29":9,"32":10,"33":10,"36":11,"37":11,"40":12,"43":13,"44":13,"47":14,"48":14,"51":15,"52":15,"54":16,"55":16,"56":16,"58":17,"59":17,"61":18,"62":18,"63":18,"65":19,"66":19,"67":19,"69":20,"70":20,"71":20,"72":21,"73":21,"74":21,"75":21,"76":22,"77":22,"78":22,"79":23,"80":23,"81":23,"82":23,"83":24,"84":24,"85":24,"86":25,"87":25,"88":25,"89":25,"90":26,"91":26,"92":26,"93":26,"94":27,"95":27,"96":27,"97":28,"98":28,"99":28,"100":28,"101":29,"102":29,"103":29,"104":29,"105":30,"106":30,"107":30,"108":31,"109":31,"110":31,"111":31,"112":32,"113":32,"114":32,"115":32,"116":33,"117":33,"118":33,"119":34,"120":34,"121":34,"123":35,"124":35,"127":36};
const g=a=>a===3?1:a===11?3:Math.ceil(5*(a+1)/19);
const c=a=>Math.ceil(5*a/19),score=a=>Math.max(g(a),strict[a]||0);
const eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
function possible(a){
 for(let n=1;2*n<=a+1;n++){
  const m=4*n-a-1;if(m>=n-1&&m<=Math.min(2*n,Math.floor(n*n/4)))return true;
 }
 return false;
}
function litcap(max,K=0){
 const C=Array.from({length:max+1},()=>Array(44).fill(-999)),B=C.map(x=>x.slice());
 for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;
 for(let r=1;r<43;r++){const min=r===1?4:r===2?5:Math.max(6,2*(r-1)),a=3*o-r;
 if(o>=min&&3*o-2*(o+r-1)>=1){const basic=r<=2?1:r===3?2:r===5?3:Math.floor(2*(r-1)/3);
 C[o][r]=Math.min(Math.max(basic,(o>=4&&r>=3&&B[o-4][r-2]>=0)?1+B[o-4][r-2]:-999),(strict[a]||0)>0&&a!==K?o-strict[a]:999);}
 if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];
 for(let j=1;j<r;j++)for(let v=4;v<=o-4;v++)if(C[v][j]>=0&&B[o-v][r-j]>=0)B[o][r]=Math.max(B[o][r],C[v][j]+B[o-v][r-j]);
 }}return {B,C};}

const cuts=[];
for(let mode=0;mode<=1;mode++)for(let x=3;2*x<=130-mode;x++){
 const y=130-mode-x;
 if(!possible(x)||!possible(y)||mode&&x===3||score(x)+score(y)>=37)continue;
 if(mode&&c(x)+c(y)===36&&c(x+2)>c(x)&&c(y+2)>c(y))continue;
 if(!mode)throw Error(['bridge',x,y]);
 const f={11:3,14:4,25:7}[x];
 if(!f||f+score(y+2)<37)throw Error(['cut',x,y,f]);
 cuts.push([x,y,f,score(y+2)]);
}
if(!eq(cuts,[[11,118,3,34],[14,115,4,33],[25,104,7,30]]))throw Error(cuts);
let count=0,omit=Infinity;
for(let d=1;d<=3;d++)for(let k=1;k<=(d===3?2:1);k++){
 function rec(left,j,lo,f){
  if(!j){if(!left){count++;omit=Math.min(omit,f);}return;}
  for(let x=lo;j*x<=left;x++)if(possible(x))rec(left-x,j-1,x,f+score(x));
 }
 rec(22+d-k,k,3,0);
}
if(!count||omit!==7)throw Error(['omit25',count,omit]);
console.log('cuts',JSON.stringify(cuts),'omit25',count,omit);
const {B,C}=litcap(52,130),sub=[],miss=[];
for(let n=44;n<=52;n++){
 const r=3*n-130,b=C[n][r];
 if(!Number.isInteger(b)||b<0)throw Error([n,r,b]);
 sub.push(n-b);if(n-b<37)miss.push([n,r]);
}
if(!eq(sub,[43,41,39,37,36,37,37,37,36])||!eq(miss,[[48,14],[52,26]]))throw Error([sub,miss]);
console.log('subcubic',sub.join(','),JSON.stringify(miss));
const out=[];
function parts(n,r,f,lo,r0,p){
 if(!r){if(f<=0)out.push([n,p]);return;}
 for(let k=lo;k<=n;k++)for(let j=1;j<=r;j++){
  if(k===lo&&j<r0||C[k][j]<0)continue;
  const z=C[k][j];
  if(j===r){if(z>=f)parts(n-k,0,f-z,k,j,[...p,[k,j,z]]);}
  else if(B[n-k][r-j]>=0&&z+B[n-k][r-j]>=f)parts(n-k,r-j,f-z,k,j,[...p,[k,j,z]]);
 }
}
parts(44,12,11,4,1,[]);
const expected=[[0,Array.from({length:9},()=>[4,1,1]).concat([[8,3,2]])]];
if(B[43][12]!==10||B[44][12]!==11||!eq(out,expected))throw Error([B[43][12],B[44][12],out]);
console.log('necklace',B[43][12],B[44][12],JSON.stringify(out));
if(B[50][23]!==14||50-B[50][23]+1!==37)throw Error(['cross',B[50][23]]);
console.log('cross',50,23,B[50][23],37);
