function [noisy_image] = rayleigh_noise(image, a, b)
    [h, w, c] = size(image);
    image = double(image);
    
    R = rand(h, w, c);
    noise = a + sqrt(-b * log(1 - R));
    
    noisy_image = image + noise;
    
    noisy_image(noisy_image > 255) = 255;
    noisy_image = uint8(noisy_image);
    
    figure;
    subplot(1, 2, 1); imshow(uint8(image)); title('Original');
    subplot(1, 2, 2); imshow(noisy_image); title('Rayleigh Noise');
end