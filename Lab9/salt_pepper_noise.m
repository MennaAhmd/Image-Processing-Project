function [noisy_img] = salt_pepper_noise(img, Ps, Pp)
    [rows, cols, ch] = size(img);
    noisy_img = img;

    for c = 1:ch
        salt_mask = rand(rows, cols) < Ps;
        pepper_mask = rand(rows, cols) < Pp;

        temp_plane = noisy_img(:,:,c);
        temp_plane(pepper_mask) = 0;
        temp_plane(salt_mask) = 255;
        
        noisy_img(:,:,c) = temp_plane;
    end
    
    figure;
    subplot(1,2,1); imshow(img); title('Original');
    subplot(1,2,2); imshow(noisy_img); title('With Salt & Pepper Noise');
end