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

static NSString *text(const uint8_t *s, size_t len) { return [[NSString alloc] initWithBytes:s length:len encoding:NSUTF8StringEncoding]; }

// Puts the chosen folder in `out` and returns its length: 0 if it was cancelled, -1 if there's no
// way to ask.
int32_t perigee_choose_folder(const uint8_t *from, size_t from_len, uint8_t *out, size_t out_len) {
    @autoreleasepool {
        if (NSApp == nil || ![NSThread isMainThread]) return -1;
        NSOpenPanel *panel = [NSOpenPanel openPanel];
        panel.canChooseFiles = NO;
        panel.canChooseDirectories = YES;
        panel.message = @"Choose a project, or the folder you keep your projects in";
        panel.prompt = @"Use this folder";
        NSString *start = text(from, from_len);
        if (start.length > 0) panel.directoryURL = [NSURL fileURLWithPath:start isDirectory:YES];
        if ([panel runModal] != NSModalResponseOK || panel.URL.path == nil) return 0;
        NSData *path = [panel.URL.path dataUsingEncoding:NSUTF8StringEncoding];
        if (path.length > out_len) return 0;
        memcpy(out, path.bytes, path.length);
        return (int32_t)path.length;
    }
}

int32_t perigee_open_page(const uint8_t *url, size_t len) {
    @autoreleasepool {
        NSString *s = text(url, len);
        NSURL *page = s ? [NSURL URLWithString:s] : nil;
        return page != nil && [[NSWorkspace sharedWorkspace] openURL:page];
    }
}

int32_t perigee_reveal(const uint8_t *path, size_t len) {
    @autoreleasepool {
        NSString *s = text(path, len);
        if (s == nil || ![[NSFileManager defaultManager] fileExistsAtPath:s]) return 0;
        [[NSWorkspace sharedWorkspace] activateFileViewerSelectingURLs:@[ [NSURL fileURLWithPath:s] ]];
        return 1;
    }
}
