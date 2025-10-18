1.

AX = B
solve for X
A is square nxn
X and B are size nxm

so that the problem is the determination of the solution of a linear system subject to several right hand sides

equivalently, if x_j is the jth column of X an b_j is the jth column of B, then we require to solve Ax_j = b_j for j = 1:m

note A c- R^nxn, B,, X,,


a. psuedocode

    % part 1: lu factorization
    % 
    n = rows in A
    I = identity matrix of size nxn
    U = A

    % for each column
    for k=1 to n-1
        % for each row
        for i=k+1 to n
            L(i,k) = U(i,k) / U(k,k)

            for j=k to n
                U(i,j) = U(i,j) - L(i,k)*U(k,j)

Algorithm A

    a. psuedocode

    % part 1: lu factorization, expand out more in psuedocode?
    L = nxn identity matrix
    U = A

    % go through pviot columns
    for k = 1 to n-1
        % go through rows
        for i = k+1 to n
            % calc multiplier
            L(i,k) = U(i,k) / U(k,k)
            % from curr columns index to end
            for j = k to n
                % gaussian elimination
                U(i,j) = U(i,j) - L(i,k) * U(k,j)

    X = empty matrix size mxn

    % part 2: substitutions

    % forward subsitution: solve L y = b
    for j=1 to m
        b = jth column of B

        % forward substituions
        y = empty vector of size n
        
        for i=1 to n
            sum = 0
            for k = 1 to i-1
                sum = sum + L(i,k) * y(k)
            
            y(i) = (b(i) - sum) / L(i,i)

        % backwards substituion
        x = empty vector of size n
        for i=n to 1
            sum = 0
            for k=i+1 to n
                sum = sum + U(i,k) * x(k)

            x(i) = (y(i) - sum) / U(i,i)

        col j of X = x

    b. Explain the steps of the algorithm (in mathematics)

        The two major steps of the algorithm are to first decompose A into a lower triagnular matrix L and an upper triangular matrix U such that A = LU and then to solve for each column of X using forward and backward subsitution.

        Starting with the LU factorization of A:
            To decomose A into L and U using gaussian elimination, you start by picking a pivot number on the diagonal of A. For every number below that pivot, calculate the multiplier. The multipliers for each column are stored as entries below the diag in L. Then, multiply the multiplier by the pivot row from each row below the pivot and subtract that from the pivot. Once all numbers below the pivot are done, the resluting L and U matrices will be complete.

            Thus, the resulting equation is A = L * U.

        This new equality for A can be substituted into the orignal equation to get:

            (L * U) * X = B

        This equation can be converted into the following forms to be used for forward and backward substituion:

            L * Y = B

            U * X = Y

        Once L and U are obtained, forward and backward substituion can be used to solve for each column of X.

        Forward Substitution:
            Working forward from the first row to the last, the equation LY = B can be solved. Start with the first element of the first row and multiply it times 
        
        Backward Substitution:

