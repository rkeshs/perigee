#import <AppKit/AppKit.h>

// macOS picks an icon's light or dark version from its own icon setting, which most people never
// change. This lets the icon follow the theme chosen inside the app.
int32_t perigee_set_icon(const uint8_t *path, size_t len) {
    @autoreleasepool {
        if (NSApp == nil || ![NSThread isMainThread]) return 0;
        NSString *file = [[NSString alloc] initWithBytes:path length:len encoding:NSUTF8StringEncoding];
        NSImage *image = file ? [[NSImage alloc] initWithContentsOfFile:file] : nil;
        if (image == nil || !image.valid) return 0;
        NSApp.applicationIconImage = image;
        return 1;
    }
}

// Asks for the setting itself, because the app's own windows may be in the other theme.
int32_t perigee_dark_mode(void) {
    @autoreleasepool {
        CFPreferencesAppSynchronize(kCFPreferencesAnyApplication);
        NSString *style = CFBridgingRelease(CFPreferencesCopyAppValue(CFSTR("AppleInterfaceStyle"), kCFPreferencesAnyApplication));
        return [style isKindOfClass:[NSString class]] && [style isEqualToString:@"Dark"];
    }
}
