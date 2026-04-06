function simple_6dof_dyn(block)
% Level-2 MATLAB S-Function for 6-DOF dynamics (NED and Body-fixed frame)
setup(block);

% Function to define the setup
    function setup(block)
        % Register the number of input and output ports
        block.NumInputPorts  = 2;  % 2 input ports: force and moment
        block.NumOutputPorts = 8;  % 8 output ports: 3 values each + alpha

        % Setup port properties to be dynamically sized
        block.SetPreCompInpPortInfoToDynamic;
        block.SetPreCompOutPortInfoToDynamic;

        % Set input ports' dimensions (force and moment)
        block.InputPort(1).Dimensions = 3;  % Force: Fx, Fy, Fz
        block.InputPort(2).Dimensions = 3;  % Moment: L, M, N

        % Set output ports' dimensions
        block.OutputPort(1).Dimensions = 3;  % Ve (NED velocity)
        block.OutputPort(2).Dimensions = 3;  % Xe (NED position)
        block.OutputPort(3).Dimensions = 3;  % Euler Angles
        block.OutputPort(4).Dimensions = [3, 3]; % DCM (3x3 matrix)
        block.OutputPort(5).Dimensions = 3;  % UVW (Body-fixed velocity)
        block.OutputPort(6).Dimensions = 3;  % Body Omega (angular velocities)
        block.OutputPort(7).Dimensions = 3;  % Omega Dot (angular accelerations)
        block.OutputPort(8).Dimensions = 3;  % Axys (accelerations)
        % block.OutputPort(9).Dimensions = 1;  % Alpha (angle of attack)
        % block.OutputPort(10).Dimensions = 1; % Vt

        % Set block sample time (continuous time)
        block.SampleTimes = [0 0];  % Continuous sample time

        % Register continuous states
        block.NumContStates = 12;  % Number of continuous states

        % Register methods for S-function
        block.RegBlockMethod('InitializeConditions', @InitializeConditions);
        block.RegBlockMethod('Outputs', @Outputs);
        block.RegBlockMethod('Derivatives', @Derivatives);
    end

% Function to initialize conditions
    function InitializeConditions(block)
        block.ContStates.Data = [0; 0; -50; 25; 0; 0; 0; 0; 0; 0; 0.09; 0];  % x y z u v w p q r phi theta psi
        % disp('[S-Fcn] InitializeConditions called');
    end

% Function to calculate the block's output
    function Outputs(block)
        % Extract current state (state vector: 12 elements)
        x = block.ContStates.Data;
        % disp(['[t=0] 현재 상태: ', mat2str(x')]);

        % Unpack state vector based on the given state order
        x_pos = x(1);  % Position in NED (x)
        y_pos = x(2);  % Position in NED (y)
        z_pos = x(3);  % Position in NED (z)

        u = x(4);      % Velocity in body axes (u)
        v = x(5);      % Velocity in body axes (v)
        w = x(6);      % Velocity in body axes (w)

        p = x(7);     % Body rotation rates (p)
        q = x(8);     % Body rotation rates (q)
        r = x(9);     % Body rotation rates (r)

        phi = wrapToPi(x(10));    % Euler orientation (phi)
        theta = wrapToPi(x(11));  % Euler orientation (theta)
        psi = wrapToPi(x(12));    % Euler orientation (psi)

        % disp([u]);

        % Compute the Direction Cosine Matrix (DCM) for NED to Body-fixed frame
        C_bn = [
            cos(theta)*cos(psi), cos(theta)*sin(psi), -sin(theta);
            sin(phi)*sin(theta)*cos(psi) - cos(phi)*sin(psi), sin(phi)*sin(theta)*sin(psi) + cos(phi)*cos(psi), sin(phi)*cos(theta);
            cos(phi)*sin(theta)*cos(psi) + sin(phi)*sin(psi), cos(phi)*sin(theta)*sin(psi) - sin(phi)*cos(psi), cos(phi)*cos(theta)
        ];

        % Body-fixed velocity components to NED velocity
        V_ned = C_bn' * [u; v; w];  % Transform body velocity to NED velocity

        % Extract inputs (forces and moments)
        F = block.InputPort(1).Data;  % [Fx, Fy, Fz]
        M = block.InputPort(2).Data;  % [L, M, N]

        % Force equations (UVW velocity derivatives in Body-fixed frame)
        m = 16.4;  % Mass (example value)
        u_dot = F(1) / m - q * w + r * v;
        v_dot = F(2) / m - r * u + p * w;
        w_dot = F(3) / m - p * v + q * u;

        % Moment equations (Angular velocity derivatives)
        Ix_f = 2.435; Iy_f = 1.857; Iz_f = 4.18; Ixz_f = 0.0;  % Example inertia values
        gamma = Ix_f * Iz_f - Ixz_f^2;

        p_dot = 1 / gamma * ( Ixz_f * (Ix_f - Iy_f + Iz_f) * p * q - (Iz_f * (Iz_f - Iy_f) + Ixz_f^2) * q * r + Iz_f * M(1) + Ixz_f * M(3));
        q_dot = 1 / Iy_f * ((Iz_f - Ix_f) * p * r - Ixz_f * (p^2 - r^2) + M(2));
        r_dot = 1 / gamma * ((Ix_f * (Ix_f - Iy_f) + Ixz_f^2) * p * q - Ixz_f * (Ix_f - Iy_f + Iz_f) * q * r + Ixz_f * M(1) + Ix_f * M(3));

        % Acceleration in body frame (ax, ay, az)
        ax = u_dot;
        ay = v_dot;
        az = w_dot;
 
        % Set outputs
        block.OutputPort(1).Data = V_ned;           % Ve (NED velocity)
        block.OutputPort(2).Data = [x_pos; y_pos; z_pos];  % Xe (NED position)
        block.OutputPort(3).Data = [phi; theta; psi];      % Euler Angles
        block.OutputPort(4).Data = C_bn;                   % DCM (3x3 matrix)
        block.OutputPort(5).Data = [u; v; w];              % UVW (Body-fixed velocity)
        block.OutputPort(6).Data = [p; q; r];              % Body Omega (angular velocities)
        block.OutputPort(7).Data = [p_dot; q_dot; r_dot];  % Omega Dot (angular accelerations)
        block.OutputPort(8).Data = [ax; ay; az];           % Axys (accelerations)
        % disp([block.OutputPort(5).Data]);
        % block.OutputPort(9).Data = alpha;                  % Alpha (angle of attack)
        % block.OutputPort(10).Data = Vt;                    % Vt
    end


% Function to calculate the derivatives (state change rates)
    function Derivatives(block)
        % Extract current state (state vector: 14 elements)
        x = block.ContStates.Data;

        % Unpack the current state
        u = x(4); v = x(5); w = x(6);
        p = x(7); q = x(8); r = x(9);
        phi = x(10); theta = x(11); psi = x(12);

        % Extract inputs (forces and moments)
        F = block.InputPort(1).Data;  % [Fx, Fy, Fz]
        M = block.InputPort(2).Data;  % [L, M, N]

        % Compute the Direction Cosine Matrix (DCM) for NED to Body-fixed frame
        C_bn = [
            cos(theta)*cos(psi), cos(theta)*sin(psi), -sin(theta);
            sin(phi)*sin(theta)*cos(psi) - cos(phi)*sin(psi), sin(phi)*sin(theta)*sin(psi) + cos(phi)*cos(psi), sin(phi)*cos(theta);
            cos(phi)*sin(theta)*cos(psi) + sin(phi)*sin(psi), cos(phi)*sin(theta)*sin(psi) - sin(phi)*cos(psi), cos(phi)*cos(theta)
        ];

        % Body-fixed velocity components to NED velocity
        V_ned = C_bn' * [u; v; w];  % Transform body velocity to NED velocity
        
        % Force equations (UVW velocity derivatives in Body-fixed frame)
        m = 16.4;  % Mass (example value)
        u_dot = F(1) / m - q * w + r * v;
        v_dot = F(2) / m - r * u + p * w;
        w_dot = F(3) / m - p * v + q * u;

        % Moment equations (Angular velocity derivatives)
        Ix_f = 2.435; Iy_f = 1.857; Iz_f = 4.18; Ixz_f = 0.0;  % Example inertia values
        gamma = Ix_f * Iz_f - Ixz_f^2;

        p_dot = 1 / gamma * ( Ixz_f * (Ix_f - Iy_f + Iz_f) * p * q - (Iz_f * (Iz_f - Iy_f) + Ixz_f^2) * q * r + Iz_f * M(1) + Ixz_f * M(3));
        q_dot = 1 / Iy_f * ((Iz_f - Ix_f) * p * r - Ixz_f * (p^2 - r^2) + M(2));
        r_dot = 1 / gamma * ((Ix_f * (Ix_f - Iy_f) + Ixz_f^2) * p * q - Ixz_f * (Ix_f - Iy_f + Iz_f) * q * r + Ixz_f * M(1) + Ix_f * M(3));

        % Euler angle rates (phi, theta, psi)
        phi_dot = p + tan(theta) * (q * sin(phi) + r * cos(phi));
        theta_dot = q * cos(phi) - r * sin(phi);
        psi_dot = (q * sin(phi) + r * cos(phi)) / cos(theta);

        % Angle of attack rate (alpha_dot)
        % Vt_dot = (u * u_dot + v * v_dot + w * w_dot) / Vt;   % Vt
        % alpha_dot = (u * w_dot - w * u_dot) / (u^2 + w^2);   % alpha

        % Set derivatives (state change rates)
        % block.Derivatives.Data = [V_ned; u_dot; v_dot; w_dot; phi_dot; theta_dot; psi_dot; p_dot; q_dot; r_dot; Vt_dot; alpha_dot];
        block.Derivatives.Data = [V_ned; u_dot; v_dot; w_dot; p_dot; q_dot; r_dot; phi_dot; theta_dot; psi_dot];
    end
end

