function sfunction_load_LPV_6DOF_model(block)
setup(block);
end

function setup(block)
% Register number of dialog parameters
block.NumDialogPrms = 1; % Glpv 모델

% Register number of ports
block.NumInputPorts = 3; % Elevon 좌/우 각도 입력, Fault 정보 입력
block.NumOutputPorts = 6; % A, B, C, D, x_trim, u_trim

% Input port setup
block.InputPort(1).Dimensions = 1; % Elevon 각도 입력
block.InputPort(1).DatatypeID = 0; % double
block.InputPort(1).DirectFeedthrough = true;
block.InputPort(1).SamplingMode = 'Sample';

block.InputPort(2).Dimensions = 1; % Elevon 각도 입력
block.InputPort(2).DatatypeID = 0; % double
block.InputPort(2).DirectFeedthrough = true;
block.InputPort(2).SamplingMode = 'Sample';

block.InputPort(3).Dimensions = 1; % Fault 상태 입력 (0: 정상, 1: 고장)
block.InputPort(3).DatatypeID = 0; % double
block.InputPort(3).DirectFeedthrough = true;
block.InputPort(3).SamplingMode = 'Sample';

% Output port setup
block.OutputPort(1).Dimensions = [9, 9]; % A matrix (state x state)
block.OutputPort(2).Dimensions = [9, 8]; % B matrix (state x input)
block.OutputPort(3).Dimensions = [4, 9]; % C matrix (output x state)
block.OutputPort(4).Dimensions = [4, 8]; % D matrix (output x input)
block.OutputPort(5).Dimensions = [9, 1]; % x_trim (state vector)
block.OutputPort(6).Dimensions = [8, 1]; % u_trim (input vector)

for i = 1:6
    block.OutputPort(i).DatatypeID = 0; % double
    block.OutputPort(i).SamplingMode = 'Sample';
end

% Register sample times
Ts = 0.01;  % Example: 10ms discrete time step
block.SampleTimes = [Ts 0];  % Discrete time with fixed step

% Register methods
block.RegBlockMethod('Start', @Start);
block.RegBlockMethod('Outputs', @Outputs);
end

function Start(block)
% Validate Glpv in dialog parameter
Glpv = block.DialogPrm(1).Data; % Glpv 모델 가져오기
if isempty(Glpv)
    error('Glpv 모델이 비어 있습니다.');
end

% Initialize persistent variables for caching
persistent prev_elevon_angle prev_lti_model prev_offsets prev_fault_status
prev_elevon_angle = [NaN , NaN]; % 이전 elevon angle
prev_lti_model = [];    % 이전 LTI 모델
prev_offsets = [];      % 이전 오프셋
prev_fault_status = []; % 이전 고장 정보
end

function Outputs(block)
% Retrieve Glpv from dialog parameter
Glpv = block.DialogPrm(1).Data;

% Get elevon angle and fault status from input
elevonLeft = block.InputPort(1).Data;
elevonRight = block.InputPort(2).Data;
fault_status = block.InputPort(3).Data; % 0: 정상, 1: 고장

% Persistent variables for caching
persistent prev_elevon_angles prev_lti_model prev_offsets prev_fault_status

% Define tolerance for elevon angle change (in degrees)
% tolerance = 0.1/180*pi; % 허용 오차 (degrees)
% tolerance = 0.58/180*pi; % 허용 오차 (degrees)
tolerance = 1/180*pi; % 허용 오차 (degrees)
% tolerance = 1.5/180*pi; % 허용 오차 (degrees)
% tolerance = 2/180*pi; % 허용 오차 (degrees).




if isempty(prev_fault_status)
    prev_fault_status = 0;  % 초기값: 정상 상태로 명시
end

% Check if recalculation is needed based on 0.5-degree threshold
if fault_status ~= 0
    if isempty(prev_elevon_angles) || ...
            (abs(elevonLeft - prev_elevon_angles(1)) > tolerance) || ...
            (abs(elevonRight - prev_elevon_angles(2)) > tolerance) 

        % || ...
        %     (fault_status ~= prev_fault_status)


        % Calculate new values if elevon_angle has changed significantly
        % sampling_struct = struct('elevonLeft', elevonLeft, 'elevonRight', elevonRight);
        sampling_struct = struct('elevonRight', elevonLeft, 'elevonLeft', elevonRight);
        % sampling_struct = struct('elevonRight', elevonRight, 'elevonLeft', elevonLeft);

        [prev_lti_model, prev_offsets] = sample(Glpv, sampling_struct);
        prev_elevon_angles = [elevonLeft, elevonRight]; % Update cached elevon angle
        prev_fault_status = fault_status;
    end

    % Extract A, B, C, D matrices from cached LTI model
    [A, B, C, D] = ssdata(prev_lti_model);

    switch fault_status
        case 1
            B(:,5) = 0;
        case 2
            B(:,6) = 0;
        case 3
            B(:,5) = 0;
            B(:,6) = 0;
    end

    % B(:,1) = 0;
    % B(:,2) = 0;
    % B(:,7) = 0;
    % B(:,8) = 0;

    % tilt_left = prev_offsets.u(7);
    % tilt_right = prev_offsets.u(8);
    % tilt_tol = 0.01;
    % if abs(tilt_left) < tilt_tol
    %     B(3:5, 3) = 0;
    % else
    %     B(3:5, 3) = prev_lti_model.B(3:5, 3);
    % end
    % if abs(tilt_right) < tilt_tol
    %     B(3:5, 4) = 0;
    % else
    %     B(3:5, 4) = prev_lti_model.B(3:5, 4);
    % end


    % if elevonLeft > -2/180*3.14
    %     B(:,7) = 0;
    %     B(:,8) = 0;
    % else
    %     B(:,1) = 0;
    % end
    %
    % if elevonRight > -2/180*3.14
    %     B(:,8) = 0;
    % else
    %     B(:,2) = 0;
    % end
end

if fault_status == 0
    A = [
        -0.1543           0      0.4421           0      -2.776           0           0        -9.747           0;
        0           -0.2101           0       2.966           0      -24.84           9.747         0           0;
        -0.4231           0      -3.122           0       24.31           0           0        -1.113           0;
        8.314e-13     -1.48           0      -7.706           0        3.47           0             0           0;
        0.1797            0      -1.314           0     -0.8933           0           0             0           0;
        0           0.07068           0     -0.2933           0     -0.2656           0             0           0;
        0                 0           0           1           0      0.1142           0             0           0;
        0                 0           0           0           1           0           0             0           0;
        0                 0           0           0           0       1.006           0             0           0;
        ];

    % B = [
    %     0.6405    0.6405         0         0     5.764     5.764    0.3893         0.3893;
    %     0         0         0         0         0         0         0         0;
    %     -8.212    -8.212   -0.1593   -0.1593         0         0   -0.5193         -0.5193;
    %     46.92    -46.92    0.6312   -0.6312         0         0     1.399         -1.399;
    %     -21.63    -21.63    0.5638    0.5638         0         0    -1.923         -1.923;
    %     -1.739     1.739  -0.02879   0.02879     8.032    -8.032    0.5505         -0.5505;
    %     0         0         0         0         0         0         0         0;
    %     0         0         0         0         0         0         0         0;
    %     0         0         0         0         0         0         0         0;
    %     ];

    B = [
        0         0     5.764     5.764    0.6405    0.6405         0.3893         0.3893;
        0         0         0         0         0         0         0         0;
        -0.1593   -0.1593         0         0   -8.212    -8.212   -0.5193         -0.5193;
        0.6312   -0.6312         0         0     46.92    -46.92    1.399         -1.399;
        0.5638    0.5638         0         0    -21.63    -21.63    -1.923         -1.923;
        -0.02879   0.02879     8.032    -8.032    -1.739     1.739  0.5505         -0.5505;
        0         0         0         0         0         0         0         0;
        0         0         0         0         0         0         0         0;
        0         0         0         0         0         0         0         0;
        ];

    B = [
        0         0     2.554     2.554     0.644     0.644         0         0;
        0         0         0         0         0         0         0         0;
        0         0         0         0    -8.211    -8.211        -0         0;
        0         0         0         0     46.92    -46.92         0         0;
        0         0         0         0    -21.63    -21.63         0         0;
        0         0     4.226    -4.226    -1.749     1.749         0         0;
        0         0         0         0         0         0         0         0;
        0         0         0         0         0         0         0         0;
        0         0         0         0         0         0         0         0;
        ];

    C = [
        0.9936   4.619e-08      0.1127           0           0           0           0           0           0;
        0           0           0           1           0           0           0           0           0;
        0           0           0           0           1           0           0           0           0;
        0           0           0           0           0           1           0           0           0;
        ];

    D = zeros(4, 8);

    prev_offsets.u = [
        0;          % front L thrust
        0;          % front R thrust
        0.76277;    % rear right thrust
        0.76277;    % rear left thrust
        -0.045249;  % elevon L deflection
        -0.045249;  % elevon R deflection
        0;          % left tilt angle
        0;          % right tilt angle
        ];
    prev_offsets.x = [
        24.8387;  % u
        0;        % v
        2.8354;   % w
        0;        % p
        0;        % q
        0;        % r
        0;        % phi
        0.11366;  % theta
        0;        % psi
        ];
end

% A, B, C, D 행렬 확인
% disp('LTI Model States:');
% disp(prev_lti_model.StateName);
% disp('A matrix from LTI model:');
% disp(size(A));


% disp('Glpv model size:');
% disp(size(Glpv));
% disp('Glpv model states:');
% disp(Glpv.StateName);

% disp('A matrix size:');
% disp(size(A));
% disp('B matrix size:');
% disp(size(B));

% Modify B matrix if fault is detected
% if fault_status == 1
%     B(:, 4) = 0; % Set the 4th column of B matrix to zero during fault
% end

% Assign outputs
block.OutputPort(1).Data = A; % A matrix (9x9)
block.OutputPort(2).Data = B; % Modified B matrix (9x8)
block.OutputPort(3).Data = C; % C matrix (4x9)
block.OutputPort(4).Data = D; % D matrix (4x8)
block.OutputPort(5).Data = prev_offsets.x; % x_trim (9x1)
block.OutputPort(6).Data = prev_offsets.u; % u_trim (8x1)
end
