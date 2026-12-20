
clc;
clear;
close all;

%% INDUSTRIAL POWER FACTOR IMPROVEMENT
% Three-phase industrial load
% Analytical calculation and visualization

%% 1. System Parameters
V = 415;               % Line-to-line voltage (V)
f = 50;                 % Supply frequency (Hz)
P = 10000;              % Active power (W)
Q_before = 7500;        % Inductive reactive power (VAR)
Qc = 4210;              % Capacitor bank reactive power (VAR)

%% 2. Power Factor Before Compensation
S_before = sqrt(P^2 + Q_before^2);
PF_before = P / S_before;

phi_before = acos(PF_before);

%% 3. Power Factor After Compensation
Q_after = Q_before - Qc;

S_after = sqrt(P^2 + Q_after^2);
PF_after = P / S_after;

phi_after = acos(PF_after);

%% 4. Current Calculation
I_before = S_before / (sqrt(3) * V);
I_after = S_after / (sqrt(3) * V);

%% 5. Percentage Improvement
PF_improvement = ((PF_after - PF_before) / PF_before) * 100;

%% 6. Display Results
fprintf('\n====================================\n');
fprintf(' INDUSTRIAL POWER FACTOR IMPROVEMENT\n');
fprintf('====================================\n');

fprintf('\nBEFORE COMPENSATION\n');
fprintf('Active Power       : %.2f kW\n', P/1000);
fprintf('Reactive Power     : %.2f kVAR\n', Q_before/1000);
fprintf('Apparent Power     : %.2f kVA\n', S_before/1000);
fprintf('Power Factor       : %.4f\n', PF_before);
fprintf('Line Current       : %.2f A\n', I_before);

fprintf('\nAFTER COMPENSATION\n');
fprintf('Active Power       : %.2f kW\n', P/1000);
fprintf('Reactive Power     : %.2f kVAR\n', Q_after/1000);
fprintf('Apparent Power     : %.2f kVA\n', S_after/1000);
fprintf('Power Factor       : %.4f\n', PF_after);
fprintf('Line Current       : %.2f A\n', I_after);

fprintf('\nPF Improvement     : %.2f %%\n', PF_improvement);
fprintf('====================================\n');

%% 7. Graph 1: Power Factor Comparison
figure;

bar([PF_before PF_after]);

set(gca, 'XTickLabel', ...
    {'Before Compensation','After Compensation'});

ylabel('Power Factor');
title('Power Factor Improvement');
ylim([0 1.1]);
grid on;

saveas(gcf,'Power_Factor_Comparison.png');

%% 8. Graph 2: Reactive Power Comparison
figure;

bar([Q_before/1000 Q_after/1000]);

set(gca, 'XTickLabel', ...
    {'Before Compensation','After Compensation'});

ylabel('Reactive Power (kVAR)');
title('Reactive Power Reduction');
grid on;

saveas(gcf,'Reactive_Power_Comparison.png');

%% 9. Graph 3: Three-Phase Current Waveforms
t = 0:0.0001:0.1;
w = 2*pi*f;

% Phase A current before and after compensation
Ia_before = sqrt(2)*I_before*cos(w*t - phi_before);
Ia_after = sqrt(2)*I_after*cos(w*t - phi_after);

figure;

plot(t,Ia_before,'LineWidth',1.5);
hold on;
plot(t,Ia_after,'LineWidth',1.5);

xlabel('Time (seconds)');
ylabel('Current (A)');
title('Current Before and After Compensation');
legend('Before Compensation','After Compensation');
grid on;

saveas(gcf,'Current_Comparison.png');

%% 10. Graph 4: Three-Phase Voltage Waveforms
V_phase = V/sqrt(3);
V_peak = sqrt(2)*V_phase;

Va = V_peak*cos(w*t);
Vb = V_peak*cos(w*t - 2*pi/3);
Vc = V_peak*cos(w*t + 2*pi/3);

figure;

plot(t,Va,'LineWidth',1.2);
hold on;
plot(t,Vb,'LineWidth',1.2);
plot(t,Vc,'LineWidth',1.2);

xlabel('Time (seconds)');
ylabel('Phase Voltage (V)');
title('Balanced Three-Phase Supply Voltage');
legend('Phase A','Phase B','Phase C');
grid on;

saveas(gcf,'Three_Phase_Voltage.png');

%% 11. Save Numerical Results
Results = table( ...
    [PF_before; PF_after], ...
    [Q_before/1000; Q_after/1000], ...
    [S_before/1000; S_after/1000], ...
    [I_before; I_after], ...
    'VariableNames', ...
    {'PowerFactor','ReactivePower_kVAR', ...
    'ApparentPower_kVA','LineCurrent_A'}, ...
    'RowNames', ...
    {'Before_Compensation','After_Compensation'});

writetable(Results,'Power_Factor_Results.csv', ...
    'WriteRowNames',true);

fprintf('\nAll calculations and graphs completed!\n');
fprintf('Results and graphs saved successfully.\n');
