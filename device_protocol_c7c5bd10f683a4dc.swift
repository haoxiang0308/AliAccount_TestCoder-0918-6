import Foundation

/// Protocolo para dispositivos que pueden conectarse
protocol ConnectableDevice {
    /// Indica si el dispositivo está actualmente conectado
    var isConnected: Bool { get }
    
    /// Nombre del dispositivo
    var deviceName: String { get }
    
    /// ID único del dispositivo
    var deviceId: String { get }
    
    /// Método para conectar al dispositivo
    func connect() async throws
    
    /// Método para desconectar del dispositivo
    func disconnect()
    
    /// Método para verificar la conectividad
    func checkConnection() async throws -> Bool
}

/// Extensión con implementación por defecto opcional
extension ConnectableDevice {
    func checkConnection() async throws -> Bool {
        // Implementación por defecto que simplemente devuelve el estado actual
        return isConnected
    }
}