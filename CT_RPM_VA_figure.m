% 입력 파라미터
rho = 1.225;
D = 0.5;  % m
CT0 =  0.09357;
CT1 = -0.06044;
CT2 = -0.10790;

CQ0 =  0.005230;
CQ1 =  0.004970;
CQ2 = -0.016640;

KQ = 0.0659;
KV = 0.0659;
Vin_max = 44.4;
R = 0.042;
i0 = 1.5;

delta = 0.7;  % 스로틀 고정
Vin = Vin_max * delta;

Va_arr = linspace(0, 25, 100); % 유입속도 0~25 m/sx
RPM_arr = zeros(size(Va_arr));
T_arr = zeros(size(Va_arr));

for i = 1:length(Va_arr)
    Va = Va_arr(i);
    
    % 2차방정식 계수
    a = (rho*D^5)/(4*pi^2) * CQ0;
    b = (rho*D^4)/(2*pi) * CQ1*Va + (KQ*KV)/R;
    c = rho*D^3*CQ2*Va^2 - (KQ/R)*Vin + KQ*i0;
    
    disc = b^2 - 4*a*c;
    if disc < 0
        Omega = 0;
    else
        Omega = (-b + sqrt(disc))/(2*a);
    end
    
    if Omega > 0
        J = 2*pi*Va / (Omega*D);
        CT = CT2*J^2 + CT1*J + CT0;
        T = ((rho*D^4)/(4*pi^2)) * Omega^2 * CT;
        RPM_arr(i) = Omega*60/(2*pi);
        T_arr(i) = T;
    else
        RPM_arr(i) = 0;
        T_arr(i) = 0;
    end
end

figure;
subplot(1,2,1)
plot(Va_arr, RPM_arr, 'LineWidth',2)
xlabel('Va (m/s)'); ylabel('Propeller RPM')
title('Va vs RPM'); grid on

subplot(1,2,2)
plot(Va_arr, T_arr, 'LineWidth',2)
xlabel('Va (m/s)'); ylabel('Thrust (N)')
title('Va vs Thrust'); grid on

CT_arr = zeros(size(Va_arr));

for i = 1:length(Va_arr)
    Va = Va_arr(i);
    
    % 2차방정식 계수
    a = (rho*D^5)/(4*pi^2) * CQ0;
    b = (rho*D^4)/(2*pi) * CQ1*Va + (KQ*KV)/R;
    c = rho*D^3*CQ2*Va^2 - (KQ/R)*Vin + KQ*i0;
    
    disc = b^2 - 4*a*c;
    if disc < 0
        Omega = 0;
    else
        Omega = (-b + sqrt(disc))/(2*a);
    end
    
    if Omega > 0
        J = 2*pi*Va / (Omega*D);
        CT = CT2*J^2 + CT1*J + CT0;
        CT_arr(i) = CT;
    else
        CT_arr(i) = 0;
    end
end

figure;
plot(Va_arr, CT_arr, 'LineWidth',2, 'Color', [0 0 1])
xlabel('Va (m/s)', 'FontSize',14, 'FontWeight','bold')
ylabel('Thrust Coefficient CT', 'FontSize',14, 'FontWeight','bold')
title('Va vs Thrust Coefficient (CT)', 'FontSize',16, 'FontWeight','bold')
grid on

% (이전 파라미터 그대로 사용)
rho = 1.225;
D = 0.5;
CT0 =  0.09357;
CT1 = -0.06044;
CT2 = -0.10790;
CQ0 =  0.005230;
CQ1 =  0.004970;
CQ2 = -0.016640;
KQ = 0.0659;
KV = 0.0659;
Vin_max = 44.4;
R = 0.042;
i0 = 1.5;

delta = 0.7;  % 스로틀 고정
Vin = Vin_max * delta;

% Va를 0~25로 두고, 나중에 J로 변환
Va_arr = linspace(0, 25, 100);
J_arr = zeros(size(Va_arr));
RPM_arr = zeros(size(Va_arr));
T_arr = zeros(size(Va_arr));
CT_arr = zeros(size(Va_arr));

for i = 1:length(Va_arr)
    Va = Va_arr(i);
    a = (rho*D^5)/(4*pi^2) * CQ0;
    b = (rho*D^4)/(2*pi) * CQ1*Va + (KQ*KV)/R;
    c = rho*D^3*CQ2*Va^2 - (KQ/R)*Vin + KQ*i0;
    disc = b^2 - 4*a*c;
    if disc < 0
        Omega = 0;
    else
        Omega = (-b + sqrt(disc))/(2*a);
    end
    if Omega > 0
        J = 2*pi*Va / (Omega*D);  % J = (2*pi*Va)/(Omega*D)
        CT = CT2*J^2 + CT1*J + CT0;
        T = ((rho*D^4)/(4*pi^2)) * Omega^2 * CT;
        RPM_arr(i) = Omega*60/(2*pi);
        T_arr(i) = T;
        CT_arr(i) = CT;
        J_arr(i) = J;
    else
        RPM_arr(i) = 0;
        T_arr(i) = 0;
        CT_arr(i) = 0;
        J_arr(i) = 0;
    end
end

% 0이 아닌 값만 필터링 (J=0만 남거나 RPM=0 되는 부분 제거)
idx = J_arr > 0 & RPM_arr > 0;

figure;
subplot(1,3,1)
plot(J_arr(idx), RPM_arr(idx), 'LineWidth',2)
xlabel('Advance Ratio J'); ylabel('Propeller RPM')
title('J vs RPM'); grid on

subplot(1,3,2)
plot(J_arr(idx), T_arr(idx), 'LineWidth',2)
xlabel('Advance Ratio J'); ylabel('Thrust (N)')
title('J vs Thrust'); grid on

subplot(1,3,3)
plot(J_arr(idx), CT_arr(idx), 'LineWidth',2)
xlabel('Advance Ratio J'); ylabel('Thrust Coefficient CT')
title('J vs CT'); grid on

%% Ct Cq (J)
% 파라미터 (동일)
CT0 =  0.09357;
CT1 = -0.06044;
CT2 = -0.10790;
CQ0 =  0.005230;
CQ1 =  0.004970;
CQ2 = -0.016640;

J_arr = linspace(0, 1, 200);

CT_arr = CT2 .* J_arr.^2 + CT1 .* J_arr + CT0;
CQ_arr = CQ2 .* J_arr.^2 + CQ1 .* J_arr + CQ0;

figure;
subplot(1,2,1)
plot(J_arr, CT_arr, 'b-', 'LineWidth',2)
xlabel('Advance Ratio J')
ylabel('C_T')
title('C_T vs J')
grid on

subplot(1,2,2)
plot(J_arr, CQ_arr, 'r--', 'LineWidth',2)
xlabel('Advance Ratio J')
ylabel('C_Q')
title('C_Q vs J')
grid on

