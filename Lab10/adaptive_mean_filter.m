function [out] = adaptive_mean_filter(img, nh, nw, noise_var)
    I = double(img);
    [h, w] = size(I);
    out = zeros(h, w);
    
    ph = floor(nh / 2);
    pw = floor(nw / 2);
    padded_img = padarray(I, [ph, pw], 'replicate', 'both');

    for i = 1 : h
        for j = 1 : w
            % Extract the local window
            subImg = padded_img(i:i+nh-1, j:j+nw-1);
            
            % Calculate local mean (ml) and local variance (vl)
            ml = mean(subImg(:));
            vl = var(subImg(:));
            
            % current pixel value (g_xy)
            g_xy = I(i, j);
            
            % Adaptive Formula logic:
            % f(x,y) = g(x,y) - (noise_var / local_var) * (g(x,y) - local_mean)
            if noise_var > vl
                out(i, j) = ml; % Case where noise variance is overestimated
            else
                out(i, j) = g_xy - (noise_var / vl) * (g_xy - ml);
            end
        end
    end
    
    out = uint8(out);
    figure;
    subplot(1,2,1); imshow(img); title('Noisy Image');
    subplot(1,2,2); imshow(out); title('Adaptive Mean Filter');
end