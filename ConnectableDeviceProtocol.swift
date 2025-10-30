import Foundation

/// Protocolo para dispositivos que pueden conectarse
protocol ConnectableDevice {
    /// Estado de conexión del dispositivo
    var isConnected: Bool { get }
    
    /// Nombre del dispositivo
    var deviceName: String { get }
    
    /// ID único del dispositivo
    var deviceId: String { get }
    
    /**
     Conecta al dispositivo
     - Returns: Bool indicando si la conexión fue exitosa
     */
    func connect() -> Bool
    
    /**
     Desconecta del dispositivo
     - Returns: Bool indicando si la desconexión fue exitosa
     */
    func disconnect() -> Bool
    
    /**
     Envía datos al dispositivo
     - Parameter data: Datos a enviar
     - Returns: Bool indicando si el envío fue exitoso
     */
    func sendData(_ data: Data) -> Bool
    
    /**
     Recibe datos del dispositivo
     - Returns: Datos recibidos o nil si no hay datos
     */
    func receiveData() -> Data?
}

// Ejemplo de implementación
class BluetoothDevice: ConnectableDevice {
    var isConnected: Bool = false
    let deviceName: String
    let deviceId: String
    
    init(name: String, id: String) {
        self.deviceName = name
        self.deviceId = id
    }
    
    func connect() -> Bool {
        print("Conectando al dispositivo \(deviceName)...")
        // Lógica de conexión
        isConnected = true
        return isConnected
    }
    
    func disconnect() -> Bool {
        print("Desconectando del dispositivo \(deviceName)...")
        // Lógica de desconexión
        isConnected = false
        return true
    }
    
    func sendData(_ data: Data) -> Bool {
        guard isConnected else {
            print("Error: El dispositivo no está conectado")
            return false
        }
        print("Enviando datos al dispositivo \(deviceName)")
        // Lógica para enviar datos
        return true
    }
    
    func receiveData() -> Data? {
        guard isConnected else {
            print("Error: El dispositivo no está conectado")
            return nil
        }
        print("Recibiendo datos del dispositivo \(deviceName)")
        // Lógica para recibir datos
        return Data()
    }
}