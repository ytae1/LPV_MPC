% 3D-BEMT로 구한 CT, CQ
CT_x = @(Ja, Jr) 0.112188   -0.0423475*Ja   -0.00873695*Jr   -0.0806344*Ja^2  + 0.0297323*Ja*Jr  + 0.016382*Jr^2;
CQ_x = @(Ja, Jr) 0.00693101  + 0.00502375*Ja   -0.00150474*Jr   -0.0112083*Ja^2  + 0.00277729*Ja*Jr  + 0.00112209*Jr^2;

% 데이터
rho = 1.225;   % (kg/m^3)
D = 0.5;       % (m)
c = 0.025;     % (m)
KQ = 0.0659;
KV = 0.0659;
Vin_Max = 44.4;
R = 0.042;
i0 = 1.5;

% 1) 호버 기준 CT, CQ
CT_hover = CT_x(0,0);
CQ_hover = CQ_x(0,0);

kT = (rho*D^4)/(4*pi^2) * CT_hover;
kQ = (rho*D^5)/(4*pi^2) * CQ_hover;

% T-Q 비례 상수 c = kQ/kT
c_TQ = kQ / kT;
fprintf('c = kQ/kT = %.6g [m]\n', c_TQ);

% 2) u 벡터 정의 (0~1)
u_vec     = linspace(0, 1, 51);   % 0, 0.02, ..., 1.0
T_vec     = zeros(size(u_vec));
Q_vec     = zeros(size(u_vec));   % *** 반토크용 벡터 추가 ***
Omega_vec = zeros(size(u_vec));

% 모터 방정식 계수 (Va ≈ 0, CQ_hover 사용)
p = @(Vin) [ (rho*D^5)/(4*pi^2) * CQ_hover, ...   % a
             (KQ*KV)/R, ...                       % b
            -(KQ/R)*Vin + KQ*i0 ];                % c

%% === 3) u(0~1) 에 대한 T(u), Q(u) 테이블 계산 ===
for k = 1:length(u_vec)
    u   = u_vec(k);
    Vin = Vin_Max * u;

    tmp = p(Vin);
    a = tmp(1);
    b = tmp(2);
    c = tmp(3);

    disc = b^2 - 4*a*c;
    if disc <= 0
        Omega = 0;
    else
        Omega = (-b + sqrt(disc)) / (2*a);
    end

    Omega_vec(k) = Omega;
    T_vec(k)     = kT * Omega^2;   % 추력
    Q_vec(k)     = kQ * Omega^2;   % *** 반토크 ***
end

%% === 4. 2차식으로 T(u), Q(u) 근사 (INDI용) ===
coeff_T = polyfit(u_vec, T_vec, 2);   % T(u) ≈ a_T*u^2 + b_T*u + c_T
a_T = coeff_T(1);
b_T = coeff_T(2);
c_T = coeff_T(3);

coeff_Q = polyfit(u_vec, Q_vec, 2);   % Q(u) ≈ a_Q*u^2 + b_Q*u + c_Q
a_Q = coeff_Q(1);
b_Q = coeff_Q(2);
c_Q = coeff_Q(3);

fprintf('T(u) ≈ %.6g * u^2 + %.6g * u + %.6g  [N]\n',   a_T, b_T, c_T);
fprintf('Q(u) ≈ %.6g * u^2 + %.6g * u + %.6g  [N·m]\n', a_Q, b_Q, c_Q);

%% === 4-1. 2차 근사에 대한 RMSE, R^2 계산 ===
% 각 u_k 에서의 근사값
T_hat = a_T*u_vec.^2 + b_T*u_vec + c_T;
Q_hat = a_Q*u_vec.^2 + b_Q*u_vec + c_Q;

% RMSE
rmse_T = sqrt(mean( (T_vec - T_hat).^2 ));
rmse_Q = sqrt(mean( (Q_vec - Q_hat).^2 ));

% R^2 = 1 - SS_res / SS_tot
SS_res_T = sum( (T_vec - T_hat).^2 );
SS_tot_T = sum( (T_vec - mean(T_vec)).^2 );
R2_T     = 1 - SS_res_T/SS_tot_T;

SS_res_Q = sum( (Q_vec - Q_hat).^2 );
SS_tot_Q = sum( (Q_vec - mean(Q_vec)).^2 );
R2_Q     = 1 - SS_res_Q/SS_tot_Q;

fprintf('T(u) 2차 근사: RMSE = %.6g [N],   R^2 = %.6f\n', rmse_T, R2_T);
fprintf('Q(u) 2차 근사: RMSE = %.6g [N·m], R^2 = %.6f\n', rmse_Q, R2_Q);

% 근사곡선용 dense grid
u_fit  = linspace(0,1,200);
T_fit  = a_T*u_fit.^2 + b_T*u_fit + c_T;
Q_fit  = a_Q*u_fit.^2 + b_Q*u_fit + c_Q;

%% === 5. Plot: T(u) ===
figure; hold on; grid on; box on;
plot(u_vec, T_vec, 'o', 'DisplayName', '정확 T(u)');
plot(u_fit, T_fit, '-', 'LineWidth', 1.5, 'DisplayName', '2차 근사 T(u)');
xlabel('u'); ylabel('T [N]');
title('u - T 관계 및 근사');
legend('Location','best');

%% === 6. Plot: Q(u) ===
figure; hold on; grid on; box on;
plot(u_vec, Q_vec, 's', 'DisplayName', '정확 Q(u)');
plot(u_fit, Q_fit, '-', 'LineWidth', 1.5, 'DisplayName', '2차 근사 Q(u)');
xlabel('u'); ylabel('Q [N·m]');
title('u - Q 관계 및 근사');
legend('Location','best');

%% (선택) INDI용 민감도
dTdu_fit = 2*a_T*u_fit + b_T;
dQdu_fit = 2*a_Q*u_fit + b_Q;

figure; grid on; box on;
plot(u_fit, dTdu_fit, 'LineWidth', 1.5);
xlabel('u'); ylabel('dT/du [N]');
title('T(u) 민감도 dT/du');

figure; grid on; box on;
plot(u_fit, dQdu_fit, 'LineWidth', 1.5);
xlabel('u'); ylabel('dQ/du [N·m]');
title('Q(u) 민감도 dQ/du');


%% === 7. T -> u 2차 근사 (역함수 근사) ===
% u(T) ≈ a_u*T^2 + b_u*T + c_u
coeff_uT = polyfit(T_vec, u_vec, 3);
a_u = coeff_uT(1);
b_u = coeff_uT(2);
c_u = coeff_uT(3);

fprintf('u(T) ≈ %.6g * T^2 + %.6g * T + %.6g  [-]\n', a_u, b_u, c_u);

% 각 T_k에서의 근사값
u_hat = a_u*T_vec.^2 + b_u*T_vec + c_u;

% RMSE (단위: u는 무차원)
rmse_uT = sqrt(mean( (u_vec - u_hat).^2 ));

% R^2 = 1 - SS_res / SS_tot (u에 대한 적합도)
SS_res_uT = sum( (u_vec - u_hat).^2 );
SS_tot_uT = sum( (u_vec - mean(u_vec)).^2 );
R2_uT     = 1 - SS_res_uT/SS_tot_uT;

fprintf('u(T) 2차 근사: RMSE = %.6g [-], R^2 = %.6f\n', rmse_uT, R2_uT);

% 근사곡선용 dense grid (T-domain)
T_min = min(T_vec);
T_max = max(T_vec);
T_fit_inv  = linspace(T_min, T_max, 200);
u_fit_inv  = a_u*T_fit_inv.^2 + b_u*T_fit_inv + c_u;

% Plot: u(T)
figure; hold on; grid on; box on;
plot(T_vec, u_vec, 'o', 'DisplayName', '정확 u(T)');
plot(T_fit_inv, u_fit_inv, '-', 'LineWidth', 1.5, 'DisplayName', '2차 근사 u(T)');
xlabel('T [N]');
ylabel('u [-]');
title('T - u 관계 및 2차 근사');
legend('Location','best');
