function [NI] = butterworthFilter(image, D0, n, type)

    
    [H, W] = size(image);
    filter = zeros(H, W);
    
    for i = 1:H
        for j = 1:W
            dis = sqrt((i - (H/2)).^2 + (j - (W/2)).^2);
            
            if (type == 0) % Low Pass
                filter(i,j) = 1 / (1 + (dis/D0)^(2*n));
            else % High Pass
                if dis == 0
                    filter(i,j) = 0;
                else
                    filter(i,j) = 1 / (1 + (D0/dis)^(2*n));
                end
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