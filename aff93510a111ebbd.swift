import Foundation

/// Protocolo que define las capacidades básicas de un dispositivo conectable
protocol ConnectableDevice {
    /// Indica si el dispositivo está actualmente conectado
    var isConnected: Bool { get }
    
    /// Nombre del dispositivo
    var name: String { get }
    
    /// ID único del dispositivo
    var identifier: String { get }
    
    /// Método para conectar al dispositivo
    func connect() async throws
    
    /// Método para desconectar del dispositivo
    func disconnect()
    
    /// Método para verificar si el dispositivo está disponible
    func isAvailable() async throws -> Bool
}

/// Extensión con implementación por defecto opcional
extension ConnectableDevice {
    func isAvailable() async throws -> Bool {
        return isConnected
    }
}