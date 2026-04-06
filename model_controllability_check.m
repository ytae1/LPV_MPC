%% --- 두 지점의 모델 로드 ---
sys44 = G(:,:,4,4);
sys99 = G(:,:,9,9);

A1 = sys44.A;  B1 = sys44.B;
A2 = sys99.A;  B2 = sys99.B;

%% --- 고유값 계산 ---
[V1,D1] = eig(A1); 
lam1 = diag(D1);

[V2,D2] = eig(A2); 
lam2 = diag(D2);

fprintf("\n=== Eigenvalues at (4,4) ===\n");
disp(lam1);

fprintf("\n=== Eigenvalues at (9,9) ===\n");
disp(lam2);

%% --- 고유벡터 정규화 (MAC 계산용) ---
normalize = @(V) V ./ vecnorm(V);
V1n = normalize(V1);
V2n = normalize(V2);

%% --- MAC 행렬 ---
MAC = abs(V1n' * V2n).^2;

%% --- 모드 매칭 (4,4의 각 모드를 9,9에서 가장 유사한 모드와 연결) ---
n = length(lam1);
match_idx = zeros(n,1);

for k = 1:n
    [~, match_idx(k)] = max(MAC(k,:));
end

%% --- 결과 출력 ---
fprintf("\n=== MODE MATCHING (4,4 → 9,9) ===\n");
fprintf("  idx |       λ(4,4)        |        λ(9,9)        |    ΔRe     ΔIm     MAC\n");
fprintf("------+----------------------+-----------------------+--------------------------\n");

for k = 1:n
    j = match_idx(k);
    dRe = real(lam2(j)) - real(lam1(k));
    dIm = imag(lam2(j)) - imag(lam1(k));

    fprintf(" %3d | %8.3f%+8.3fi | %8.3f%+8.3fi | %+7.3f %+7.3f   %.3f\n", ...
        k, real(lam1(k)), imag(lam1(k)), real(lam2(j)), imag(lam2(j)), ...
        dRe, dIm, MAC(k,j));
end

%% --- Load models ---
sys44 = G(:,:,4,4);
sys99 = G(:,:,9,9);

sys44_ss = ss(sys44.A, sys44.B, sys44.C, sys44.D);
sys99_ss = ss(sys99.A, sys99.B, sys99.C, sys99.D);

p44 = eig(sys44.A);
z44 = tzero(sys44_ss);

p99 = eig(sys99.A);
z99 = tzero(sys99_ss);

%% --- Common axis limits ---
all_real = [real(p44); real(p99); real(z44); real(z99)];
all_imag = [imag(p44); imag(p99); imag(z44); imag(z99)];

margin = 0.5;

xmin = min(all_real) - margin;
xmax = max(all_real) + margin;
ymin = min(all_imag) - margin;
ymax = max(all_imag) + margin;


%% ================================
% Pole-Zero Map (4,4)
% ================================
figure('Name','Pole-Zero Map (4,4)');
hold on; grid on;

plot(real(p44), imag(p44), 'bx', 'MarkerSize', 10, 'LineWidth', 2);
plot(real(z44), imag(z44), 'bo', 'MarkerSize', 8, 'LineWidth', 2);

xlabel('Real Axis');
ylab = ylabel('Imag Axis');   % 핸들 저장

title('Pole-Zero Map at (4,4)');
legend('Pole (4,4)', 'Zero (4,4)', 'Location','northwest');

axis([xmin xmax ymin ymax]);
axis equal;
set(gca,'XAxisLocation','origin','YAxisLocation','origin');

% ==== y-label 글씨만 오른쪽으로 이동 ====
% 현재 y-label 좌표 가져오기
pos = get(ylab, 'Position');
% x 위치를 그래프 오른쪽으로 밀기
pos(1) = xmax + 2;   % 0.3은 여백, 필요시 조정
set(ylab, 'Position', pos);

hold off;


%% ================================
% Pole-Zero Map (9,9)
% ================================
figure('Name','Pole-Zero Map (9,9)');
hold on; grid on;

plot(real(p99), imag(p99), 'rx', 'MarkerSize', 10, 'LineWidth', 2);
plot(real(z99), imag(z99), 'ro', 'MarkerSize', 8, 'LineWidth', 2);

xlabel('Real Axis');
ylab = ylabel('Imag Axis');  % 핸들 저장

title('Pole-Zero Map at (9,9)');
legend('Pole (9,9)', 'Zero (9,9)', 'Location','northwest');

axis([xmin xmax ymin ymax]);
axis equal;
set(gca,'XAxisLocation','origin','YAxisLocation','origin');

% ==== y-label 글씨만 오른쪽으로 이동 ====
pos = get(ylab, 'Position');
pos(1) = xmax + 2;   
set(ylab, 'Position', pos);

hold off;
