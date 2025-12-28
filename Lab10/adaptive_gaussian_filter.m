function [out] = adaptive_gaussian_filter(img, nh, nw)
    I = double(img);
    [h, w] = size(I);
    out = zeros(h, w);
    
    ph = floor(nh / 2);
    pw = floor(nw / 2);
    padded_img = padarray(I, [ph, pw], 'replicate', 'both');

    % Estimate global noise variance (often the mean of all local variances)
    all_vars = [];
    
    % Step 1: Calculate local statistics
    for i = 1 : h
        for j = 1 : w
            subImg = padded_img(i:i+nh-1, j:j+nw-1);
            all_vars(i,j) = var(subImg(:));
        end
    end
    
    % Average noise variance estimate
    avg_noise_var = mean(all_vars(:));

    % Step 2: Apply the adaptive filtering
    for i = 1 : h
        for j = 1 : w
            subImg = padded_img(i:i+nh-1, j:j+nw-1);
            ml = mean(subImg(:));
            vl = all_vars(i,j);
            g_xy = I(i, j);
            
            if vl == 0
                out(i, j) = g_xy;
            else
                % Wiener-like Adaptive Filtering
                out(i, j) = ml + (max(0, vl - avg_noise_var) / max(vl, avg_noise_var)) * (g_xy - ml);
            end
        end
    end
    
    out = uint8(out);
    figure;
    imshow(out); title('Adaptive Gaussian Result');
end