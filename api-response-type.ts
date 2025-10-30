// Definición de un tipo TypeScript para una respuesta de API
type ApiResponse<T> = {
  data: T;
  status: number;
  message: string;
  timestamp: string;
  success: boolean;
};

export default ApiResponse;