import Foundation

/// Protocolo para dispositivos que pueden conectarse
protocol ConnectableDevice {
    /// Nombre del dispositivo
    var name: String { get }
    
    /// Estado de conexión del dispositivo
    var isConnected: Bool { get }
    
    /// Conecta al dispositivo
    func connect() -> Bool
    
    /// Desconecta del dispositivo
    func disconnect()
    
    /// Verifica si el dispositivo está disponible
    func isAvailable() -> Bool
}

/// Ejemplo de implementación del protocolo
class BluetoothDevice: ConnectableDevice {
    let name: String
    var isConnected: Bool = false
    private var isDeviceAvailable: Bool = true
    
    init(name: String) {
        self.name = name
    }
    
    func connect() -> Bool {
        if isAvailable() {
            isConnected = true
            print("Conectado al dispositivo: \(name)")
            return true
        }
        print("No se puede conectar al dispositivo: \(name) - no disponible")
        return false
    }
    
    func disconnect() {
        isConnected = false
        print("Desconectado del dispositivo: \(name)")
    }
    
    func isAvailable() -> Bool {
        return isDeviceAvailable
    }
    
    /// Método específico para dispositivos Bluetooth
    func pair() {
        print("Emparejando dispositivo: \(name)")
    }
}