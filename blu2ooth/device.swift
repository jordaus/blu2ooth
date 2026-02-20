//
//  device.swift
//  blu2ooth
//
//  Created by Jordan Austin on 2/20/26.
//

import Foundation
import CoreBluetooth

struct device: Identifiable {
    // set up the device struct that will be used to represent a bluetooth device that has been found by the bluetooth manager
    let id: UUID
    let name: String
    let peripheral: CBPeripheral
}
