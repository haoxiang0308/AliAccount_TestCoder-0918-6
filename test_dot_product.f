C     Test program for dot product subroutine
      PROGRAM TEST_DOT_PRODUCT
      INTEGER N
      PARAMETER (N = 5)
      REAL A(N), B(N), RESULT
      INTEGER I
      
      C Initialize test vectors
      DO I = 1, N
         A(I) = I * 1.0
         B(I) = (N - I + 1) * 1.0
      END DO
      
      C Call the dot product subroutine
      CALL DOT_PRODUCT_VEC(A, B, N, RESULT)
      
      C Print results
      WRITE(*,*) 'Vector A:'
      DO I = 1, N
         WRITE(*,*) A(I)
      END DO
      
      WRITE(*,*) 'Vector B:'
      DO I = 1, N
         WRITE(*,*) B(I)
      END DO
      
      WRITE(*,*) 'Dot product result:', RESULT
      
      STOP
      END
      
C     Fortran subprogram to calculate dot product of two vectors
      SUBROUTINE DOT_PRODUCT_VEC(A, B, N, RESULT)
      INTEGER N
      REAL A(N), B(N), RESULT
      INTEGER I
      
      RESULT = 0.0
      DO I = 1, N
         RESULT = RESULT + A(I) * B(I)
      END DO
      
      RETURN
      END