% Este script calcula la suma de una serie numérica
% En este ejemplo, calculamos la suma de los primeros 100 números naturales

n = 100;  % Número de términos en la serie
suma = 0; % Inicializamos la suma a cero

% Bucle for para calcular la suma
for i = 1:n
    suma = suma + i;
end

% Mostrar el resultado
fprintf('La suma de los primeros %d números naturales es: %d\n', n, suma);

% Guardar el resultado en un archivo con nombre aleatorio
nombre_archivo = ['resultado_' num2str(randi(10000)) '.txt'];
fid = fopen(nombre_archivo, 'w');
fprintf(fid, 'La suma de los primeros %d números naturales es: %d\n', n, suma);
fclose(fid);

fprintf('Resultado guardado en: %s\n', nombre_archivo);