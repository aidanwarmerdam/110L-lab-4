


function beta0 = estimate_initials(Fluorescence, Temperature_K)

    [peak_fluorescence, peak_idx] = max(Fluorescence);



    pre_indices = 1:7;
    pre_temps = Temperature_K(pre_indices);
    pre_fluors = Fluorescence(pre_indices);
    

    p_native = polyfit(pre_temps, pre_fluors, 1);
    mN_guess = p_native(1);
    bN_guess = p_native(2);

    start_post = max(1, peak_idx - 3);
    end_post = min(length(Fluorescence), peak_idx + 3);
    
    post_indices = start_post:end_post;
    post_temps = Temperature_K(post_indices);
    post_fluors = Fluorescence(post_indices);


    p_unfolded = polyfit(post_temps, post_fluors, 1);
    mU_guess = p_unfolded(1);
    bU_guess = p_unfolded(2);


    min_fluorescence = min(Fluorescence);
    max_fluorescence = peak_fluorescence; 
    mid_fluorescence = (min_fluorescence + max_fluorescence) / 2;

    [~, mid_idx] = min(abs(Fluorescence - mid_fluorescence));
    Tm_guess = Temperature_K(mid_idx);

    dH_guess = 600000; 

   
    beta0 = [mN_guess, bN_guess, mU_guess, bU_guess, Tm_guess, dH_guess];
    end 
