function [ p, f, r ] = BesselPoly( mm )
    %BESSEL_POLY Construct the bessel polynomial and factor it into irreducable polynomials over the reals.
    %
    % mm is the order or set of orders
    %  Note: MATLAB's root function is good to about 40th degree, but the 
    %  Bessel polynomial is ill-conditioned by the mid-20s. We check by
    %  evaluating the polynomial at the calculated roots and reporting the
    %  absolute and relative errors and issue a warning if the relative
    %  error is greater than eps('single').
    %
    % p is the polynomial in MATLAB representation (array of coefficients
    %   in increasing order)
    % f is a cell array of the factors
    % r the array of the roots
    %
    % See [1] for a discussion of how Bessel polynomials occur in the 
    % theory of traveling spherical waves and their relation to spherical
    % Bessel functions, which are the range-dependant term of the Fourier-
    % Bessel expansion of plane waves.
    %
    % See Sec 3.2 of [2] for how this applies to Ambisonic near-field
    % compensation (NFC) filters.
    
    % NOTE:
    % There is an error in Daniel's definition of the reverse Bessel
    % polynomial in Eqn 24, resulting in roots that are twice the
    % correct value.  The definition here is correct.  This has been
    % confirmed with Daniel.
    %
    %
    % [1]   H. L. Krall and O. Frink, "A New Class of Orthogonal
    %       Polynomials: The Bessel Polynomials," Transactions of the 
    %       American Mathematical Society, vol. 65, no. 1, pp. 100?115,
    %       Jan. 1949.
    %
    % [2]   J. Daniel, "Spatial Sound Encoding Including Near Field Effect:
    %       Introducing Distance Coding Filters and a Viable, New Ambisonic
    %       Format," Preprints 23rd AES International Conference,
    %       Copenhagen, 2003. (see note above)
    %
    % [3]   Weisstein, Eric W. "Bessel Polynomial." From MathWorld--A
    %       Wolfram Web Resource.
    %       http://mathworld.wolfram.com/BesselPolynomial.html
    
    %{
This file is part of the Ambisonic Decoder Toolbox (ADT).
Copyright (C) 2013, 2017  Aaron J. Heller

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU Affero General Public License as
published by the Free Software Foundation, either version 3 of the
License, or (at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU Affero General Public License for more details.
    
You should have received a copy of the GNU Affero General Public License
along with this program.  If not, see <http://www.gnu.org/licenses/>.
    %}
    
    %% build the polynomial
    p = [];
    for m = mm
        for i = 0:m
            p = [p, bessel_coeff(m,i)];
        end
    end
    
    %% find the roots
    r = roots(p);
    
    %% check the roots
    v = polyval(p, r);
    abs_error = max(abs(v(:)));
    % max/min is the condition number of the matrix
    rel_error = abs_error/(max(p)/min(p)); 
    
    if rel_error > eps('single')
        warning('excessive error %d', rel_error);
    end
    fprintf('max error absolute = %d, relative = %d\n', ...
        max(abs(v(:))), rel_error);
    
    %% construct the set of irreducable polynomial factors over the reals
    %   since the coefficients of the polynomial are real (in fact
    %   integers), by the fundamental theorem of algebra, the roots are
    %   either real or appear in complex conjugate pairs. So... the
    %   irreduciable polynomial factors will be first degree for the real
    %   roots and quadratic for complex roots.
    
    % pick out the real and complex roots with positive imaginary parts.
    
    % real roots
    real_root_index = find( imag(r)==0 );
    
    % complex roots with positive imaginary components
    complex_roots_index = find( imag(r)>0 );
    
    f = {};
    % add the quadratic factors to f
    for i = complex_roots_index(:).' % make sure it is a row vector
        f = [f, poly([r(i), conj(r(i))])];
    end
    % add the first-degree factors to f
    for i = real_root_index(:).' % make sure it is a row vector
        f = [f, poly(r(i))];
    end  
end

function a = bessel_coeff(m,i)
    %a = factorial(m+i)/factorial(m-i)/factorial(i)/2^i;
    
    % this is better numerically
    a = nchoosek(m,i) * ...
        prod( (m+(1:i)) ./ linspace(2,2,i) );
end

