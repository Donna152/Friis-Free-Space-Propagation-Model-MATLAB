clc; clear; close all;

% =========================================================================
% --- Zigbee System Parameters (IEEE 802.15.4) ---
% =========================================================================
Pt_dBm  = 10 * log10(5);        % 5 mW in dBm = 6.99 dBm
Gt_dBi  = 0;                    % Isotropic antenna (0 dBi)
Gr_dBi  = 0;                    % Isotropic antenna (0 dBi)
L       = 1.4;                  % System losses
Rx_sens = -92;                  % Receiver sensitivity in dBm

% Distance array: 1 m to 1000 m
d = logspace(0, 3, 500);        % 500 points from 1 to 1000 m

% Frequencies
f1 = 2.4e9;                     % 2.4 GHz
f2 = 915e6;                     % 915 MHz

% Path loss exponents
n_free = 2;                     % Free space
n_obst = 3.5;                   % Obstructed by building

% =========================================================================
% --- Run Friis Model for all 4 combinations ---
% =========================================================================
[Pr_f1_free, PL_f1_free] = FriisModel(Pt_dBm, Gt_dBi, Gr_dBi, f1, d, L, n_free);
[Pr_f1_obst, PL_f1_obst] = FriisModel(Pt_dBm, Gt_dBi, Gr_dBi, f1, d, L, n_obst);
[Pr_f2_free, PL_f2_free] = FriisModel(Pt_dBm, Gt_dBi, Gr_dBi, f2, d, L, n_free);
[Pr_f2_obst, PL_f2_obst] = FriisModel(Pt_dBm, Gt_dBi, Gr_dBi, f2, d, L, n_obst);

% =========================================================================
% --- Figure 1: Received Power vs Distance ---
% =========================================================================
figure('Color', 'w');
semilogx(d, Pr_f1_free, 'b-',  'LineWidth', 1.8); hold on;
semilogx(d, Pr_f1_obst, 'b--', 'LineWidth', 1.8);
semilogx(d, Pr_f2_free, 'r-',  'LineWidth', 1.8);
semilogx(d, Pr_f2_obst, 'r--', 'LineWidth', 1.8);
yline(Rx_sens, 'k--', 'Sensitivity (-92 dBm)', 'LineWidth', 1.2, ...
      'LabelHorizontalAlignment', 'left');
grid on;
title('Received Power vs Distance');
xlabel('Distance (m)');
ylabel('Received Power (dBm)');
legend('2.4 GHz - Free Space', '2.4 GHz - Obstructed', ...
       '915 MHz - Free Space', '915 MHz - Obstructed', ...
       'Location', 'SouthWest');
xlim([1 1000]);

% =========================================================================
% --- Figure 2: Path Loss vs Distance ---
% =========================================================================
figure('Color', 'w');
semilogx(d, PL_f1_free, 'b-',  'LineWidth', 1.8); hold on;
semilogx(d, PL_f1_obst, 'b--', 'LineWidth', 1.8);
semilogx(d, PL_f2_free, 'r-',  'LineWidth', 1.8);
semilogx(d, PL_f2_obst, 'r--', 'LineWidth', 1.8);
grid on;
title('Path Loss vs Distance');
xlabel('Distance (m)');
ylabel('Path Loss (dB)');
legend('2.4 GHz - Free Space', '2.4 GHz - Obstructed', ...
       '915 MHz - Free Space', '915 MHz - Obstructed', ...
       'Location', 'NorthWest');
xlim([1 1000]);

% =========================================================================
% --- Part (c): Maximum Range Calculation ---
% =========================================================================
cases  = {Pr_f1_free, Pr_f1_obst, Pr_f2_free, Pr_f2_obst};
labels = {
    '2.4 GHz - Free Space', ...
    '2.4 GHz - Obstructed', ...
    '915 MHz - Free Space', ...
    '915 MHz - Obstructed'
};

fprintf('\n=================================================\n');
fprintf('  Maximum Range Analysis (Rx Sensitivity = %d dBm)\n', Rx_sens);
fprintf('=================================================\n');
fprintf('%-26s | Max Range\n', 'Configuration');
fprintf('-------------------------------------------------\n');

for i = 1:4
    idx = find(cases{i} >= Rx_sens, 1, 'last');
    if isempty(idx)
        fprintf('%-26s | < 1 m (out of range)\n', labels{i});
    else
        fprintf('%-26s | %.1f m\n', labels{i}, d(idx));
    end
end
fprintf('=================================================\n');

% =========================================================================
% --- Friis Propagation Model Function ---
% =========================================================================
function [Pr_dBm, PL_dB] = FriisModel(Pt_dBm, Gt_dBi, Gr_dBi, f, d, L, n)
    c      = 3e8;
    lambda = c / f;
    PL_dB  = 20 * log10(4 * pi * d ./ lambda) + 10 * (n - 2) * log10(d) + 10 * log10(L);
    Pr_dBm = Pt_dBm + Gt_dBi + Gr_dBi - PL_dB;
end