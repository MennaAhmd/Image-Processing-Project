function [noisy_img] = uniform_noise(img, a, b, perc)
    [h, w, c] = size(img);
    img = double(img);
    
    noise = a + (b - a) * rand(h, w, c);
    
    noisy_img = img + (perc * noise);
    
    noisy_img(noisy_img > 255) = 255;
    noisy_img(noisy_img < 0) = 0;
    
    noisy_img = uint8(noisy_img);
    
    figure;
    subplot(1,2,1); imshow(uint8(img)); title('Original');
    subplot(1,2,2); imshow(noisy_img); title('Uniform Noise Result');
end