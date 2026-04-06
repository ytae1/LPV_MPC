function Omega = solveOmega_JaJr(Vax, Vrad, Vin, rho, D, Ktau, KV, R, i0, CQx)
    % 모터 토크 (크기)
    Qmotor = @(Om) (Ktau/R).*(Vin - Om./KV) - Ktau.*i0;   % 항상 양(저항토크 크기)로 가정
    % 공력 토크 (크기)  ← 중요: abs로 안전하게
    Qaero  = @(Om) (rho*D^5/(4*pi^2)) .* Om.^2 .* ...
                   abs( CQx((2*pi*Vax)./(Om*D), (2*pi*Vrad)./(Om*D)) );

    g = @(Om) Qaero(Om) - Qmotor(Om);   % 크기 평형

    Omega_guess = 2*pi*400;             % 초기값
    [Omega, flag] = fzero(g, Omega_guess);
    if flag <= 0
        Omega = Omega_guess;            % 실패 시 폴백(선택)
    end
end
