C     Subprogram to calculate the dot product of two vectors
      SUBROUTINE DOT_PRODUCT_VEC(A, B, N, RESULT)
      IMPLICIT NONE
      INTEGER N, I
      REAL A(N), B(N), RESULT
      
      RESULT = 0.0
      DO I = 1, N
        RESULT = RESULT + A(I) * B(I)
      END DO
      
      RETURN
      END
      
C     Example program to demonstrate the subprogram
      PROGRAM TEST_DOT_PRODUCT
      IMPLICIT NONE
      INTEGER N
      PARAMETER (N = 5)
      REAL VEC1(N), VEC2(N), DOT_RES
      
C     Initialize test vectors
      DATA VEC1 /1.0, 2.0, 3.0, 4.0, 5.0/
      DATA VEC2 /2.0, 3.0, 4.0, 5.0, 6.0/
      
C     Calculate dot product
      CALL DOT_PRODUCT_VEC(VEC1, VEC2, N, DOT_RES)
      
C     Print result
      PRINT *, 'Dot product result: ', DOT_RES
      
      STOP
      END