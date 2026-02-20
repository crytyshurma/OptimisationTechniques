format short
clear all
clc
%Phase 1: input parameters
Z=[40 24];
A=[-20 -50; -80 -50];
b=[-4800; -7200];
%plott

y1=0:1:400;

x21=(b(1)-A(1,1)*y1)./A(1,2);
x22=(b(2)-A(2,1)*y1)./A(2,2);
%x23=(b(3)-A(3,1)*y1)./A(3,2);

x21=max(0,x21);
%x23=max(0,x23);
x22=max(0,x22);
plot(y1,x21,'r',y1,x22,'g')
%plot(y1,x21,'r',y1,x22,'g',y1,x23,'b')
xlabel('Value of x1');
ylabel('Value of x2');
title('x1 vs x2');
legend('x1+2x2=2000','x1+x2=1500');
%legend('x1+2x2=2000','x1+x2=1500','x2=600');
grid on

%Phase 3 finds corner points

cx1 = find(y1 == 0);      %%% Points with x1 axis
c1  = find(x21 == 0);     %%% Points with x2 axis

Line1 = [y1(:, [c1 cx1]) ; x21(:, [c1 cx1])]';

c2 = find(x22 == 0);
Line2 = [y1(:, [c2 cx1]) ; x22(:, [c2 cx1])]';

%c3 = find(x23 == 0);
%Line3 = [y1(:, [c3 cx1]) ; x23(:, [c3 cx1])]';
%corner points
%corpt=unique([Line1;Line2;Line3],'rows');
corpt=unique([Line1;Line2],'rows');

%Phase 4 find point of intersection
HG=[0;0];
for i=1:size(A,1)%number of constraints
    hg1 = A(i,:);
    b1  = b(i,:);
    
    for j = i+1:size(A,1)
        hg2 = A(j,:);
        b2  = b(j,:);
        
        Aa = [hg1; hg2];
        Bb = [b1; b2];
        
        Xx = Aa \ Bb;
        HG = [HG Xx];
    end
end
%intersection points
pt=HG';

%Phase 5 write all corner points
allpt=[pt;corpt];
points=unique(allpt,'rows');

%Phase 6:Find feasible region
PT=[];

for i =1:size(points,1)
    X=points(i,:)';
    if(all(A*X<=b)&&all(X>=0))
        PT=[PT;X'];
    end
end
PT=unique(PT,'rows');
%Phase 7 compute objective function
for i=1:size(PT,1)
    Fx(i,:)=sum(PT(i,:).*Z);
end
Vert_Fns=[PT Fx];

%phase 8:find optimal
[fxval,indfx]=min(Fx);
optval=Vert_Fns(indfx,:);
OPTIMAL_BFS=array2table(optval)