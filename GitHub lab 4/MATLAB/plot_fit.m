function fit_fig = plot_fit(Temperature_K, Fluorescence, Fluorescence_fit, Tm_fit_C)


fit_fig = figure; 
hold on;

plot(Temperature_K, Fluorescence, 'o', 'MarkerFaceColor', 'b', 'MarkerEdgeColor', 'k');

plot(Temperature_K, Fluorescence_fit, 'r-', 'LineWidth', 2);

xlabel('Temperature (K)');
ylabel('Fluorescence (RFU)');
set(gca, 'TickDir', 'out', 'TickLength', [.02 .02]);
set(gca, 'XMinorTick', 'on', 'YMinorTick', 'on');
title('Experimental and Fitted Fluorescence Data vs. Temperature');

legend('Exp. Data', 'Fit', 'Location', 'northeast', 'Interpreter', 'none');

xline(Tm_fit_C + 273.15, '--w', ['T_m = ' num2str(Tm_fit_C, '%.2f') ' °C'], ...
    'LineWidth', 1.5, 'LabelVerticalAlignment', 'bottom', 'Color', 'w' , ...
    'HandleVisibility','off'...
    );
hold off;

end