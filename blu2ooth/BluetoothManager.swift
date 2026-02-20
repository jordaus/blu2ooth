//
//  BluetoothManager.swift
//  blu2ooth
//
//  Created by Jordan Austin on 2/20/26.
//

import Foundation
import CoreBluetooth

@MainActor @Observable
final class BluetoothManager: NSObject {
    // set up the state of the bluetooth manager
    private(set) var state: CBManagerState = .unknown
    // set up weather the bluetooth manager is scanning for devices or not
    private(set) var scanning: Bool = false
    // set up the list of devices that the bluetooth manager has found and the device that is currently connected
    private(set) var devices: [device] = []
    // set up the name of the device that is currently connected
    private(set) var connected: String? = nil
    
    // set up the central manager that will be used to scan for devices and connect to them
    private var centralManager: CBCentralManager!
    
    // sets up the bluetooth manager and initializes the central manager with the bluetooth manager as its delegate on your device
    override init() {
        super.init()
        centralManager = CBCentralManager(delegate: self, queue: nil)
    }
    
    
    func startScanning() {
        devices.removeAll(); connected = nil
        centralManager.scanForPeripherals(withServices: nil)
        scanning = true
    }
    
    func stopScanning() {
        centralManager.stopScan()
        scanning = false
    }
    
    func connect(_ device: device) {
        centralManager.connect(device.peripheral)
    }
}

extension CBManagerState {
    var title: String {
        switch self {
        case .unknown: return "Unknown"
        case .resetting: return "Resetting"
        case .unsupported: return "Unsupported"
        case .unauthorized: return "Unauthorized"
        case .poweredOff: return "Powered Off"
        case .poweredOn: return "Powered On"
        @unknown default: fatalError()
        }
    }
}

extension BluetoothManager: CBCentralManagerDelegate {
    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        state = central.state
    }
    
    func centralManager(_ central: CBCentralManager, didDiscover peripheral: CBPeripheral, advertisementData: [String : Any], rssi RSSI: NSNumber) {
        let name = (advertisementData[CBAdvertisementDataLocalNameKey] as? String) ?? peripheral.name ?? "Unknown"
        let device = device(id: peripheral.identifier, name: name, peripheral: peripheral)
        if !devices.contains(where: { $0.id == device.id }) {
            devices.append(device)
        }
        
    }
    
    func centralManager(_ central: CBCentralManager, didConnect peripheral: CBPeripheral) {
        connected = peripheral.name ?? peripheral.identifier.uuidString
        stopScanning()
    }
}
