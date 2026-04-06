clearvars -except out; 
close all; clc;

%% 원형 경로
waypoints(1,1:3) = [0, 0, -300];
% waypoints(1,1:3) = [0, 0, -100];

angle = linspace(0,360,360);
for i = 1:length(angle)
    waypoints(i+1,:) = [4500-1500*cosd(angle(i)), 0000+1500*sind(angle(i)), -100];
end

waypoints(2,:) = [2000, 0, -100];

waypoints(end-2,:) = [3000, 2000, -100];
waypoints(end-1,:) = [3000, 2500, -50];
waypoints(end,:) = [3000, 2500, 0];

waypoints = [waypoints(1:2,:);
             waypoints(50:end,:)];

% waypoints = [waypoints(1:2,:);
%              waypoints(6:end,:)];

% waypoints(2,:) = [2000, 0, -50];

% figure; 
% hold on; pp = plot3(out.x,out.y,out.h);
% xlabel('N (m)'); ylabel('E (m)'); zlabel('H (m)'); grid on;
% pp.LineWidth = 2;

%% 직선 하강 경로
% waypoints = [0,     0, -300;
%              250,   0, -300;
%              5000,  0, -50;
%              10000, 0, -50];

% waypoints = [0,     0, -300;
%              250,   0, -300;
%              500,  0, -300;
%              1000, 0, -300];

%% 시뮬레이션
warning('off','all')

out = sim('SIMULATION_ARGOS_6DOF_Share_Backward.slx');
% out = sim('SIMULATION_ARGOS_6DOF_R03_Microburst0.slx');

%% 그림
figure; pp = plot3(waypoints(:,1),waypoints(:,2),-waypoints(:,3),'o--b');
pp.MarkerFaceColor = pp.Color;
pp.MarkerEdgeColor = pp.Color;
set(gca,'fontsize',16);
xlabel('N (m)'); ylabel('E (m)'); zlabel('H (m)'); grid on;
pp.LineWidth = 2;

hold on; pp = plot3(out.xTrue,out.yTrue,out.hTrue,'r');
xlabel('N (m)'); ylabel('E (m)'); zlabel('H (m)'); grid on;
pp.LineWidth = 2;

xlim([0 8000]); ylim([-4000 4000]); zlim([0 400]);

view(-45,45);
% view(-90,90)

% figure; plot(out.xTrue,out.hTrue)