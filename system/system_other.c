#include <stddef.h>
#include <stdint.h>
#ifdef _WIN32
#include <windows.h>
#endif

int32_t perigee_set_icon(const uint8_t *path, size_t len) { (void)path; (void)len; return 0; }

int32_t perigee_dark_mode(void) {
#ifdef _WIN32
    DWORD light = 1, size = sizeof light;
    LSTATUS r = RegGetValueW(HKEY_CURRENT_USER, L"Software\\Microsoft\\Windows\\CurrentVersion\\Themes\\Personalize",
                             L"AppsUseLightTheme", RRF_RT_REG_DWORD, NULL, &light, &size);
    return r == ERROR_SUCCESS ? light == 0 : 0;
#else
    return -1;
#endif
}
