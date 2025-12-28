function [new_img] = noise_gaussian(img, v, m)
    img = double(img);
    [h, w, l] = size(img);

    for i = 1:255
        prob = (exp(-( (i - m)^2 / (2 * v^2)))) / (sqrt(2 * pi * v^2));
        nom_of_pixel = round(prob * h * w);
        
        for x = 1:nom_of_pixel
            row = ceil(rand * h);
            col = ceil(rand * w);
            img(row, col) = img(row, col) + i;
        end
    end

    new_img = zeros(h, w, l);
    for k = 1:l
        current_layer = img(:,:,k);
        
        mn = min(current_layer(:)); 
        mx = max(current_layer(:));
        
        new_img(:,:,k) = ((current_layer - mn) / (mx - mn)) * 255;
    end

    new_img = uint8(new_img);
    
    figure;
    subplot(1,2,1); imshow(uint8(img)); title('Original (Approx)');
    subplot(1,2,2); imshow(new_img); title('Gaussian Noise Result');
end