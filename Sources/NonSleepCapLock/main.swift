import AppKit

let app = NSApplication.shared
let delegate = NonSleepCapLock()
app.delegate = delegate
app.run()
