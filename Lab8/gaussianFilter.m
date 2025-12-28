function [NI] = gaussianFilter(image, D0, type)
    
    [H, W,L] = size(image);
    filter = zeros(H, W,L);
    
    for i = 1:H
        for j = 1:W
            dis = sqrt((i - (H/2)).^2 + (j - (W/2)).^2);
            
            if (type == 0) % Low Pass
                filter(i,j) = exp(-(dis^2) / (2*(D0^2)));
            else % High Pass
                filter(i,j) = 1 - exp(-(dis^2) / (2*(D0^2)));
            end
        end
    end
    
    fimage = fft2(double(image));
    fimage = fftshift(fimage);
    
    reall = real(fimage);
    imagin = imag(fimage);
    
    nreall = filter .* reall;
    nimagin = filter .* imagin;
    
    NI = nreall(:,:) + 1i * nimagin(:,:);
    
    NI = ifftshift(NI);
    NI = ifft2(NI);
    NI = abs(NI);
    NI = log(1 + NI); 
    NI = mat2gray(NI);
end