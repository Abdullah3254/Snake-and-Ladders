F=[10,0,0;10,0,10;10,10,10;10,10,0];

B=[0,0,0;0,0,10;0,10,10;0,10,0];

R = [10,10,0;10,10,10;0,10,10;0,10,0];

L=[0,0,0;0,0,10;10,0,10;10,0,0];

U=[10,0,10;0,0,10;0,10,10;10,10,10];

D=[0,0,0;10,0,0;10,10,0;0,10,0];

fill3(F(:,1),F(:,2),F(:,3),'w');
hold on
fill3(B(:,1),B(:,2),B(:,3),'w');
fill3(R(:,1),R(:,2),R(:,3),'w');
fill3(L(:,1),L(:,2),L(:,3),'w');
fill3(U(:,1),U(:,2),U(:,3),'w');
fill3(D(:,1),D(:,2),D(:,3),'w');

axis off
axis square

plot3(10,5,5,'.','Markersize',50,'Color','k');  %one
plot3([8,2],[10,10],[8,2],'.','Markersize',50,'Color','k');  %two
plot3([0,0,0],[8,5,2],[8,5,2],'.','Markersize',50,'Color','k');  %three
plot3([8,2,8,2],[0,0,0,0],[8,8,2,2],'.','Markersize',50,'Color','k');  %four
plot3([2,2,5,8,8],[2,8,5,2,8],[10,10,10,10,10],'.','Markersize',50,'Color','k');  %five
plot3([2,2,5,5,8,8],[2,8,2,8,2,8],[0,0,0,0,0,0],'.','Markersize',50,'Color','k');  %six

% shuffle cube
for i=0:5:360
    DefaultView = [i,i];
    set(gca,'View',DefaultView);
    pause(0.05);
end

view_angle=[90,0;180,0;270,0;0,0;0,90;0,270];
num=randi(6,1);
DefaultView = view_angle(num,:);
set(gca,'View',DefaultView);



