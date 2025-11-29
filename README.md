# SuperVPNKitAppExtension

Network Extension provider for SuperVPN - a Swift library for creating VPN tunnel providers.

## Overview

This package contains the Network Extension components for SuperVPN. It provides the `SuperVPNTunnelProvider` base class that handles OpenVPN tunnel management in app extensions.

## Features

- 🔒 OpenVPN tunnel provider with automatic stats tracking
- 📊 Real-time connection statistics via shared UserDefaults
- 🛠️ Configurable logging for debug and release builds
- 🔍 Comprehensive logging with NSLog for extension debugging

## Installation

### Swift Package Manager

Add SuperVPNKitAppExtension as a dependency to your `Package.swift`:

```swift
dependencies: [
    .package(path: "../SuperVPNKitAppExtension")
]
```

Or add it locally in Xcode:
1. File → Add Packages
2. Choose "Add Local..."
3. Select the SuperVPNKitAppExtension folder

## Usage

### Creating a Tunnel Provider

Create a subclass of `SuperVPNTunnelProvider` in your Network Extension target:

```swift
import NetworkExtension
import SuperVPNKitAppExtension

class MyVPNTunnelProvider: SuperVPNTunnelProvider {
    // Your custom implementation here
    // The base class handles all the OpenVPN tunnel logic
}
```

### Info.plist Configuration

In your Network Extension's Info.plist, set the principal class:

```xml
<key>NSExtensionPrincipalClass</key>
<string>$(PRODUCT_MODULE_NAME).MyVPNTunnelProvider</string>
```

### Features Provided by SuperVPNTunnelProvider

The base class automatically provides:

- **Stats Tracking**: Connection statistics (bytes sent/received) are automatically written to shared UserDefaults every 3 seconds
- **Debug Logging**: Comprehensive logging in debug builds, minimal logging in release builds
- **Configuration Management**: Automatic handling of OpenVPN configuration from the main app
- **Lifecycle Management**: Proper setup and teardown of tunnel resources

### Accessing Connection Stats

From your main app, read stats from shared UserDefaults:

```swift
let appGroup = "group.your.app.id"
guard let sharedDefaults = UserDefaults(suiteName: appGroup) else { return }

let bytesReceived = sharedDefaults.object(forKey: "vpn_bytes_received") as? UInt64 ?? 0
let bytesSent = sharedDefaults.object(forKey: "vpn_bytes_sent") as? UInt64 ?? 0
let lastUpdate = sharedDefaults.object(forKey: "vpn_stats_updated_at") as? TimeInterval ?? 0
```

### Logging

The extension includes `VPNLogExtension` for simple logging:

```swift
import SuperVPNKitAppExtension

VPNLogExtension.debug("Debug message")
VPNLogExtension.info("Info message")
VPNLogExtension.warning("Warning message")
VPNLogExtension.error("Error message")
```

## Architecture

### SuperVPNTunnelProvider

The main class that inherits from TunnelKit's `OpenVPNTunnelProvider` and adds:

- Automatic stats collection and sharing
- Timer-based periodic updates
- Session-based byte counting (resets on each connection)
- Shared UserDefaults integration for cross-process communication

## Requirements

- iOS 15.0+
- macOS 14.0+
- Swift 5.9+
- Xcode 15.0+

## Dependencies

- TunnelKit (OpenVPNAppExtension) - OpenVPN implementation for Network Extensions

## Related Packages

- **SuperVPNKit** - Main app-side VPN management library

## License

[Your License Here]
