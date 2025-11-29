# Migration Guide

## Migrating from Single Package to Split Packages

SuperVPNKit has been split into two separate packages for better modularity and cleaner dependency management.

### What Changed

**Before:**
- Single `SuperVPNKit` package with two targets:
  - `SuperVPNKit` (main app target)
  - `SuperVPNKitAppExtension` (network extension target)

**After:**
- Two separate packages:
  - `SuperVPNKit` - Main app-side VPN management
  - `SuperVPNKitAppExtension` - Network Extension components

### Why This Change?

1. **Cleaner Dependencies**: Network Extensions only need the minimal dependencies
2. **Better Modularity**: Each package has its own focused responsibilities
3. **Easier Maintenance**: Changes to app-side code don't affect extension code
4. **Smaller Extension Binary**: Network Extensions only link what they need

### How to Migrate

#### Step 1: Update Main App Target

Your main app target continues to use `SuperVPNKit` as before. No changes needed if you're only using the main package.

**Package.swift** (no change):
```swift
dependencies: [
    .package(path: "../SuperVPNKit")
]
```

#### Step 2: Update Network Extension Target

Add the new `SuperVPNKitAppExtension` package to your Network Extension target.

**Before** (when using single package):
```swift
dependencies: [
    .package(path: "../SuperVPNKit")
],
targets: [
    .target(
        name: "YourNetworkExtension",
        dependencies: [
            .product(name: "SuperVPNKitAppExtension", package: "SuperVPNKit")
        ]
    )
]
```

**After** (using separate packages):
```swift
dependencies: [
    .package(path: "../SuperVPNKitAppExtension")
],
targets: [
    .target(
        name: "YourNetworkExtension",
        dependencies: [
            .product(name: "SuperVPNKitAppExtension", package: "SuperVPNKitAppExtension")
        ]
    )
]
```

#### Step 3: Update Imports (if needed)

Import statements remain the same:

**Main App:**
```swift
import SuperVPNKit
```

**Network Extension:**
```swift
import SuperVPNKitAppExtension
```

#### Step 4: Xcode Project Setup

If you're adding packages via Xcode:

1. **Main App Target:**
   - File → Add Packages → Add Local
   - Select `SuperVPNKit` folder
   - Add to your main app target

2. **Network Extension Target:**
   - File → Add Packages → Add Local
   - Select `SuperVPNKitAppExtension` folder
   - Add to your Network Extension target

### Verification

Build both targets to ensure everything works:

```bash
# Build main package
cd SuperVPNKit
swift build

# Build extension package
cd ../SuperVPNKitAppExtension
swift build
```

### Breaking Changes

None! The API remains exactly the same. This is purely an organizational change.

### Need Help?

If you encounter issues during migration, please check:

1. Both packages are at the same location relative to your project
2. Package dependencies are correctly specified in Package.swift
3. Xcode has resolved all package dependencies (File → Packages → Resolve Package Versions)

### Rollback

If you need to rollback to the single package setup, you can temporarily use the old version before the split.
