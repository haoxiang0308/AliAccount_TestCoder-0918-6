program leer_guardar_aleatorio
    implicit none
    integer, parameter :: max_datos = 100
    integer :: datos(max_datos)
    integer :: i, n_datos, io_status
    character(len=20) :: entrada_nombre = "datos_entrada.txt"
    character(len=50) :: salida_nombre
    real :: random_real
    integer :: random_num
    
    ! Leer datos del archivo de entrada
    open(unit=10, file=entrada_nombre, status='old', iostat=io_status)
    if (io_status /= 0) then
        print *, "Error: No se pudo abrir el archivo de entrada: ", entrada_nombre
        stop
    end if
    
    n_datos = 0
    do i = 1, max_datos
        read(10, *, iostat=io_status) datos(i)
        if (io_status /= 0) exit
        n_datos = n_datos + 1
    end do
    
    close(10)
    
    print *, "Se leyeron", n_datos, "datos del archivo."
    
    ! Generar un nombre aleatorio para el archivo de salida
    call random_seed()
    call random_number(random_real)
    random_num = int(random_real * 1000000)  ! Convertir a entero entre 0 y 999999
    write(salida_nombre, '(A,I0,A)') 'datos_salida_', random_num, '.txt'
    
    print *, "Nombre del archivo de salida generado: ", trim(salida_nombre)
    
    ! Escribir datos en el archivo de salida
    open(unit=20, file=salida_nombre, status='replace', iostat=io_status)
    if (io_status /= 0) then
        print *, "Error: No se pudo crear el archivo de salida: ", salida_nombre
        stop
    end if
    
    do i = 1, n_datos
        write(20, *) datos(i)
    end do
    
    close(20)
    
    print *, "Datos guardados en el archivo: ", trim(salida_nombre)
    
end program leer_guardar_aleatorio