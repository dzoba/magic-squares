\\ Run with gp -fq -s 128M check.gp from the paper directory.
readrow(s,n)={
  my(v=vector(n),j=0,x=0,infield=0);
  for(i=1,#s,
    my(c=s[i]);
    if(c==32, if(infield,j++;v[j]=x;x=0;infield=0),
      if(c<48 || c>57,error("decimal"));
      x=10*x+c-48;infield=1));
  if(infield,j++;v[j]=x);
  if(j!=n || vecmin(v)<1,error("base or width"));
  v
}
verify(k,n,kind)={
  my(f=Str("data/",k,kind,n,".txt"),r=readstr(f));
  if(#r!=n,error("height"));
  my(a=vector(n,i,readrow(Vecsmall(r[i]),n)),u=vecsort(concat(a)));
  for(i=2,n*n,if(u[i]==u[i-1],error("duplicate")));
  my(b=matrix(n,n,i,j,a[i][j]^k),one=vector(n,i,1),v=one*b,w=b*one~,T=v*one~/n);
  if(v!=T*one || w!=T*one~,error("line"));
  my(d=trace(b),e=sum(i=1,n,b[i,n+1-i]));
  if(kind=="m",if(d!=T||e!=T,error("diagonals")),if(d==T||e==T,error("semi")));
  print(k," ",kind," ",n," ",#u," ",u[1]," ",u[#u]," ",T," ",d," ",e)
}
orders=[[14,12,11],[20,19,18,-15],[-24,32],[38,34,33,32],[52],[266],[240],[230],[224]];
run()={
  for(k=4,12,
    my(v=orders[k-3]);
    for(i=1,#v,verify(k,abs(v[i]),if(v[i]<0,"s","m"))))
}
iferr(run(),E,print(E);quit(1))
quit
