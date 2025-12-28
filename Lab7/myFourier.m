function [out] = myFourier(img, option)
    if size(img, 3) == 3
        img = rgb2gray(img);
    end
    
    img = double(img);
    F = fft2(img);
    F_shift = fftshift(F);
    
    if option == 1
        
        magnitude = abs(F_shift);
        out = log(1 + magnitude);
    elseif option == 2
       
        out = angle(F_shift);
    end
    
    figure;
    subplot(1,2,1); imshow(uint8(img)); title('Original Image');
    subplot(1,2,2); imshow(out, []); 
    titles = {'Magnitude Spectrum', 'Phase Spectrum'};
    title(titles{option});
end