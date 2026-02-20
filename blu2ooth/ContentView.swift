//
//  ContentView.swift
//  blu2ooth
//
//  Created by Jordan Austin on 2/20/26.
//

import SwiftUI
import CoreBluetooth
import Observation

/*
 
    <key>NSBluetoothAlwaysUsageDescription</key>
 
*/

struct ContentView: View {
    
    @State var bluetoothManager = BluetoothManager()
    
    var body: some View {
        VStack(spacing: 12) {
            HStack {
                Text("State: \(bluetoothManager.state.title)")
                Spacer()
                if let connected = bluetoothManager.connected {
                    Text("Connected to: \(connected)")
                        .foregroundStyle(.secondary)
                }
            }
            HStack {
                Button(bluetoothManager.scanning ? "Stop Scanning" : "Start Scanning") {
                    if bluetoothManager.scanning {
                        bluetoothManager.stopScanning()
                    } else {
                        bluetoothManager.startScanning()
                    }
                }
                .buttonStyle(.borderedProminent)
                .tint(bluetoothManager.scanning ? .red : .blue)
                Spacer()
            }
            List(bluetoothManager.devices) { device in
                HStack {
                    Text(device.name)
                    Spacer()
                    Button("Connect to Device") {
                        bluetoothManager.connect(device)
                    }
                }
                
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
