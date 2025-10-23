C     Fortran subroutine to calculate dot product of two vectors
      SUBROUTINE DOT_PRODUCT_VEC(A, B, N, RESULT)
C
C     Calculate the dot product of two vectors A and B of length N
C
      IMPLICIT NONE
      INTEGER N
      REAL A(N), B(N), RESULT
      INTEGER I
C
      RESULT = 0.0
      DO I = 1, N
        RESULT = RESULT + A(I) * B(I)
      END DO
C
      RETURN
      END
C
C     Example program to demonstrate the subroutine
      PROGRAM TEST_DOT_PRODUCT
      IMPLICIT NONE
      INTEGER N
      PARAMETER (N = 5)
      REAL VEC1(N), VEC2(N), DOT_RESULT
      INTEGER I
C
C     Initialize test vectors
      DO I = 1, N
        VEC1(I) = REAL(I)
        VEC2(I) = REAL(I * 2)
      END DO
C
C     Call the dot product subroutine
      CALL DOT_PRODUCT_VEC(VEC1, VEC2, N, DOT_RESULT)
C
C     Print the result
      PRINT *, 'Dot product result: ', DOT_RESULT
C
C     Expected result: 1*2 + 2*4 + 3*6 + 4*8 + 5*10 = 2 + 8 + 18 + 32 + 50 = 110
      PRINT *, 'Expected result: 110.0'
C
      STOP
      END