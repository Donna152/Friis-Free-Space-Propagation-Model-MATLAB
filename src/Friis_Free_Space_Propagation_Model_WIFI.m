clc; clear; close all;

% --- Input section ---
Pt_dBm = 0;             % Transmitted power in dBm
Gt_dBi = 1;             % Gain of the Transmitted antenna in dBi
Gr_dBi = 1;             % Gain of the Receiver antenna in dBi
d = 2.^[0, 1, 2, 3, 4, 5]; % Array of input distances in meters
L = 1;                  % System Losses (1 = no loss)
n = 2;                  % Path loss exponent for Free space

% --- 2.4 GHz Simulation ---
f1 = 2.4e9; 
[Pr1_dBm, PL1_dB] = FriisModel(Pt_dBm, Gt_dBi, Gr_dBi, f1, d, L, n);

figure('Color', 'w');
semilogx(d, Pr1_dBm, 'b-o', 'LineWidth', 1.5); 
hold on;

% --- 5 GHz Simulation ---
f2 = 5e9; 
[Pr2_dBm, PL2_dB] = FriisModel(Pt_dBm, Gt_dBi, Gr_dBi, f2, d, L, n);

semilogx(d, Pr2_dBm, 'r-o', 'LineWidth', 1.5);

% --- Formatting ---
grid on; 
title('Free Space Path Loss');
xlabel('Distance (m)'); 
ylabel('Received power (dBm)');
legend('2.4 GHz', '5 GHz', 'Location', 'SouthWest');

% =========================================================================
% --- Included Function (Ensure this is in the same folder) ---
% =========================================================================
function [Pr_dBm, PL_dB] = FriisModel(Pt_dBm, Gt_dBi, Gr_dBi, f, d, L, n)
    c = 3e8; 
    lambda = c ./ f;
    % PL calculation for array of distances d
    PL_dB = 20 * log10(4 * pi * d ./ lambda) + 10 * (n-2) * log10(d) + 10 * log10(L);
    Pr_dBm = Pt_dBm + Gt_dBi + Gr_dBi - PL_dB;
end