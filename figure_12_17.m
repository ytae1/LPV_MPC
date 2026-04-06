% 새로운 폴더 만들기 및 이동
% new_folder = 'KSAS_simulation_results';
% mkdir(new_folder);
% cd(new_folder);

FontSize = 30;
fontsize2 = 15;
fontsize = FontSize;
line_width = 3;
linewidth = line_width;

% 새로운 figure
figure('Position', [100, 100, 1800, 600]); % 창의 위치와 크기 설정 (왼쪽 아래 모서리 x, y, 너비, 높이)

%% 시간에 따른 고도의 변화량
subplot(2,4,1);
plot(out.simout_h.Time, out.simout_h.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth) % 빨간색 데이터: h
hold on
plot(out.simout_h.Time, out.simout_h.Data(:,2), 'b', 'LineWidth', linewidth, 'LineStyle', '--') % 파란색 데이터: h_ref
grid on;
% ylim([49 51])
ylim([40 65])
% ylim([0 55]) % PID용
% xlabel('time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{h \, (m)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('시간에 따른 고도', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
legend({'$\mathbf{h_{state}}$', '$\mathbf{h_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% xline(10, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% 시간에 따른 phi
subplot(2,4,2);
plot(out.simout_phi.Time, out.simout_phi.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth) % 빨간색 데이터: theta
hold on
plot(out.simout_phi.Time, out.simout_phi.Data(:,2), 'b', 'LineWidth', linewidth, 'LineStyle', '--') % 파란색 데이터: theta_ref
grid on;
ylim([-25 25]); % 전방 사용
% ylim([-50 30]); % 전방 미사용
% ylim([-90 40]) % PID용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{\phi \, (deg)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('시간에 따른 피치각도', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
legend({'$\mathbf{\phi_{state}}$', '$\mathbf{\phi_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% xline(10, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% 시간에 따른 theta
subplot(2,4,3);
plot(out.simout_theta.Time, out.simout_theta.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth) % 빨간색 데이터: theta
hold on
plot(out.simout_theta.Time, out.simout_theta.Data(:,2), 'b', 'LineWidth', linewidth, 'LineStyle', '--') % 파란색 데이터: theta_ref
grid on;
ylim([-15 25]); % 전방 사용
% ylim([-50 30]); % 전방 미사용
% ylim([-90 40]) % PID용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{\theta \, (deg)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('시간에 따른 피치각도', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
legend({'$\mathbf{\theta_{state}}$', '$\mathbf{\theta_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% xline(10, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% 시간에 따른 psi
subplot(2,4,4);
plot(out.simout_psi.Time, out.simout_psi.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth) % 빨간색 데이터: theta
hold on
plot(out.simout_psi.Time, out.simout_psi.Data(:,2), 'b', 'LineWidth', linewidth, 'LineStyle', '--') % 파란색 데이터: theta_ref
grid on;
ylim([-50 180]); % 전방 사용
% ylim([-50 30]); % 전방 미사용
% ylim([-90 40]) % PID용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{\psi \, (deg)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('시간에 따른 피치각도', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
legend({'$\mathbf{\psi_{state}}$', '$\mathbf{\psi_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% xline(10, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% 시간에 따른 속도의 변화량
subplot(2,4,5);
plot(out.simout_Vt.Time, out.simout_Vt.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth) % 빨간색 데이터: airspeed
% hold on
% plot(out.simout_Vt.Time, out.simout_Vt.Data(:,2), 'b', 'LineWidth', linewidth, 'LineStyle', '--') % 파란색 데이터: airspeed_ref
grid on;
ylim([0 10])
xlabel('time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{V_{a} \, (m/s)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('시간에 따른 속도', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{Airspeed_{state}}$', '$\mathbf{Airspeed_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
legend({'$\mathbf{Airspeed_{state}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% xline(10, '--r', 'Fault', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% 시간에 따른 p
subplot(2,4,6);
plot(out.simout_p.Time, out.simout_p.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth) % 빨간색 데이터: theta
hold on
plot(out.simout_p.Time, out.simout_p.Data(:,2), 'b', 'LineWidth', linewidth, 'LineStyle', '--') % 파란색 데이터: theta_ref
grid on;
ylim([-40 40]); % 전방 사용
% ylim([-50 30]); % 전방 미사용
% ylim([-90 40]) % PID용
xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{p (deg/s)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('시간에 따른 피치각도', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
legend({'$\mathbf{p_{state}}$', '$\mathbf{p_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% xline(10, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% 시간에 따른 q
subplot(2,4,7);
plot(out.simout_theta.Time, out.simout_q.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth) % 빨간색 데이터: theta
hold on
plot(out.simout_theta.Time, out.simout_q.Data(:,2), 'b', 'LineWidth', linewidth, 'LineStyle', '--') % 파란색 데이터: theta_ref
grid on;
ylim([-40 40]); % 전방 사용
% ylim([-50 30]); % 전방 미사용
% ylim([-90 40]) % PID용
xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{q (deg/s)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('시간에 따른 피치각도', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
legend({'$\mathbf{q_{state}}$', '$\mathbf{q_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% xline(10, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% 시간에 따른 r
subplot(2,4,8);
plot(out.simout_r.Time, out.simout_r.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth) % 빨간색 데이터: theta
hold on
plot(out.simout_r.Time, out.simout_r.Data(:,2), 'b', 'LineWidth', linewidth, 'LineStyle', '--') % 파란색 데이터: theta_ref
grid on;
ylim([-40 40]); % 전방 사용
% ylim([-50 30]); % 전방 미사용
% ylim([-90 40]) % PID용
xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{r (deg/s)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('시간에 따른 피치각도', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
legend({'$\mathbf{r_{state}}$', '$\mathbf{r_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% xline(10, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% svave
% saveas(gcf, '졸업발표_선회_양쪽5도_1.emf');

%% new figure
figure('Position', [100, 100, 1800, 300]); % 창의 위치와 크기 설정 (왼쪽 아래 모서리 x, y, 너비, 높이)


%% 좌측 전방 추력
subplot(1,4,1);
plot(out.simout_frontL.Time, out.simout_frontL.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth);
hold on
plot(out.simout_frontLcmd.Time, out.simout_frontLcmd.Data(:,1), 'b', 'LineWidth', linewidth, 'LineStyle', '--');
grid on;
ylim([0.3 1.3]) % 전방 사용
% ylim([-0.1 1]) % 전방 사용
% ylim([-1 1]) % 전방 미사용
% ylim([-1 1]) % PID용
% xlabel('time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{T_{f_{L}}}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('후방 추력 명령', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
legend({'$\mathbf{Front\ L}$', '$\mathbf{Front\ L_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% xline(10, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% 우측 전방 추력
subplot(1,4,2);
plot(out.simout_frontR.Time, out.simout_frontR.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth);
hold on
plot(out.simout_frontRcmd.Time, out.simout_frontRcmd.Data(:,1), 'b', 'LineWidth', linewidth, 'LineStyle', '--');
grid on;
ylim([0.3 1.3]) % 전방 사용
% ylim([-0.1 1]) % 전방 사용
% ylim([-1 1]) % 전방 미사용
% ylim([-1 1]) % PID용
% xlabel('time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{T_{f_{R}}}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('후방 추력 명령', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
legend({'$\mathbf{Front\ R}$', '$\mathbf{Front\ R_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% xline(10, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% 좌측 후방 추력
subplot(1,4,3);
plot(out.simout_backL.Time, out.simout_backL.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth);
hold on
plot(out.simout_backLcmd.Time, out.simout_backLcmd.Data(:,1), 'b', 'LineWidth', linewidth, 'LineStyle', '--');
grid on;
ylim([0.3 1.3]) % 전방 사용
% ylim([0.6 1.1]) % 전방 사용
% ylim([-0.1 0.8])  % 전방 미사용
% ylim([0.5 1]) % PID용
% xlabel('time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{T_{r_{L}}}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('후방 추력 명령', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
legend({'$\mathbf{Rear\ L}$', '$\mathbf{Rear\ L_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% xline(10, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
hold off

%% 우측 후방 추력
subplot(1,4,4);
plot(out.simout_backR.Time, out.simout_backR.Data(:,1), 'r', 'LineWidth', linewidth);
hold on
plot(out.simout_backRcmd.Time, out.simout_backRcmd.Data(:,1), 'b', 'LineWidth', linewidth, 'LineStyle', '--');
grid on;
ylim([0.3 1.3]) % 전방 사용
% ylim([-0.1 0.8])  % 전방 미사용
% ylim([0.5 1]) % PID용
% xlabel('time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
ylabel('$\mathbf{T_{r_{R}}}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% title('후방 추력 명령', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
legend({'$\mathbf{Rear\ R}$', '$\mathbf{Rear\ R_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
hold off

% %% 좌측 엘러본
% subplot(2,4,5);
% % plot(out.simout_E_L.Time, out.simout_E_L.Data, 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth);
% hold on
% plot(out.simout_E_L_cmd.Time, out.simout_E_L_cmd.Data, 'b', 'LineWidth', linewidth, 'LineStyle', '--');
% grid on;
% % ylim([-15 10]) % 전방 사용
% % ylim([-30 5]) % 전방 미사용
% % ylim([-20 10]) % PID용
% % ylim([-10 20]) % PID용
% ylim([-20 20]) % PID용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
% ylabel('$\mathbf{\delta_{e_{L}} \, (deg)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% % title('앨러본 각도명령', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{Elevon_{state_{L}}}$', '$\mathbf{Elevon_{cmd_{L}}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% % xline(10, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
% hold off
% 
% %% 우측 엘러본
% subplot(2,4,6);
% plot(out.simout_E_R.Time, out.simout_E_R.Data, 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth);
% hold on
% plot(out.simout_E_R_cmd.Time, out.simout_E_R_cmd.Data, 'b', 'LineWidth', linewidth, 'LineStyle', '--');
% grid on;
% % ylim([-15 10]) % 전방 사용
% % ylim([-30 5]) % 전방 미사용
% % ylim([-20 10]) % PID용
% % ylim([-10 20]) % PID용
% ylim([-20 20]) % PID용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
% ylabel('$\mathbf{\delta_{e_{R}} \, (deg)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% % title('앨러본 각도명령', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{Elevon_{state_{R}}}$', '$\mathbf{Elevon_{cmd_{R}}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% % xline(10, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
% hold off
% 
% %% 틸트각
% subplot(2,4,7);
% plot(out.simout_zeta_L.Time, out.simout_zeta_L.Data, 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth);
% hold on
% plot(out.simout_zeta_Lcmd.Time, out.simout_zeta_Lcmd.Data, 'b', 'LineWidth', linewidth, 'LineStyle', '--');
% grid on;
% % ylim([0 15]) % 전방 사용
% % ylim([-30 5]) % 전방 미사용
% ylim([-10 90]) % PID용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
% ylabel('$\mathbf{\zeta_{L} \, (deg)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% % title('앨러본 각도명령', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{Tilt angle_{state_{L}}}$', '$\mathbf{Tilt angle_{cmd_{L}}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% % xline(10, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
% hold off
% 
% %% 틸트각
% subplot(2,4,8);
% plot(out.simout_zeta_R.Time, out.simout_zeta_R.Data, 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth);
% hold on
% plot(out.simout_zeta_Rcmd.Time, out.simout_zeta_Rcmd.Data, 'b', 'LineWidth', linewidth, 'LineStyle', '--');
% grid on;
% % ylim([0 15]) % 전방 사용
% % ylim([-30 5]) % 전방 미사용
% ylim([-10 90]) % PID용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
% ylabel('$\mathbf{\zeta_{R} \, (deg)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% % title('앨러본 각도명령', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{Tilt angle_{state}}$', '$\mathbf{Tilt angle_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% % xline(10, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
% hold off

%% 저장
% saveas(gcf, '졸업발표_선회_양쪽5도_2.jpg');



%% case study

% % 좌측 전방
% figure()
% 
% plot(out.simout_frontL.Time, out.simout_frontL.Data, 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth);
% hold on
% plot(out.simout_frontLcmd.Time, out.simout_frontLcmd.Data(:,1), 'b', 'LineWidth', linewidth, 'LineStyle', '--');
% grid on;
% ylim([-0.1 1]) % 전방 사용
% % ylim([-1 1]) % 전방 미사용
% % ylim([-1 1]) % PID용
% % xlabel('time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
% ylabel('$\mathbf{T_{f_{L}}}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% % title('후방 추력 명령', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{Front\ L}$', '$\mathbf{Front\ L_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% % xline(10, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
% hold off
% 
% saveas(gcf, '졸업발표_선회_양쪽5도_추력.emf');
% 
% % 좌측 틸트
% figure()
% 
% plot(out.simout_zeta_L.Time, out.simout_zeta_L.Data, 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth);
% hold on
% plot(out.simout_zeta_Lcmd.Time, out.simout_zeta_Lcmd.Data, 'b', 'LineWidth', linewidth, 'LineStyle', '--');
% grid on;
% % ylim([0 15]) % 전방 사용
% % ylim([-30 5]) % 전방 미사용
% ylim([-10 90]) % PID용
% xlabel('Time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
% ylabel('$\mathbf{\zeta_{L} \, (deg)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% % title('앨러본 각도명령', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{Tilt angle_{state_{L}}}$', '$\mathbf{Tilt angle_{cmd_{L}}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% % xline(10, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
% hold off
% 
% saveas(gcf, '졸업발표_선회_양쪽5도_틸트.emf');
% 
% % 고도
% figure()
% 
% plot(out.simout_h.Time, out.simout_h.Data(:,1), 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', linewidth) % 빨간색 데이터: h
% hold on
% plot(out.simout_h.Time, out.simout_h.Data(:,2), 'b', 'LineWidth', linewidth, 'LineStyle', '--') % 파란색 데이터: h_ref
% grid on;
% % ylim([49 51])
% ylim([40 65])
% % ylim([0 55]) % PID용
% % xlabel('time (s)', 'FontSize', fontsize, 'Interpreter', 'latex');
% ylabel('$\mathbf{h \, (m)}$', 'FontSize', fontsize, 'Interpreter', 'latex');
% % title('시간에 따른 고도', 'FontSize', fontsize, 'FontWeight', 'bold', 'Interpreter', 'none');
% legend({'$\mathbf{h_{state}}$', '$\mathbf{h_{cmd}}$'}, 'FontSize', fontsize2, 'Location', 'northeast', 'Interpreter', 'latex');
% % xline(10, '--r', 'LineWidth', 2, 'LabelOrientation', 'horizontal', 'FontSize', fontsize2, 'Interpreter', 'latex', 'HandleVisibility', 'off');
% hold off
% 
% saveas(gcf, '졸업발표_선회_양쪽5도_고도.emf');

