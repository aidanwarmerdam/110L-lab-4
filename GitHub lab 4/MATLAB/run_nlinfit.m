function beta_fit = run_nlinfit(Temperature_K, Fluorescence, model, beta0)

[beta_fit, ~, ~, ~, ~] = nlinfit(Temperature_K, Fluorescence, model, beta0);
end