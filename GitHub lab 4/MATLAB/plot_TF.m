function tf_fig = plot_TF(Temperature_K, F1, F2, F3)


tf_fig = figure;
TF = plot(Temperature_K, [F1 F2 F3]);

xlabel('Temperature (K)');
ylabel('Fluorescence (RFU)');
legend('Replicate 1', 'Replicate 2 ', 'Replicate 3');
title('Fluorescence vs Temperature');
set(TF, 'LineWidth', 2, 'Marker', 'o', 'MarkerSize', 5)
set(gca, 'Box', 'off')
set(gca, 'TickDir', 'out', 'TickLength', [.02 .02])
set(gca, 'XMinorTick', 'on', 'YMinorTick', 'on')

end