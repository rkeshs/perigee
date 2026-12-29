#include <stddef.h>
#include <stdint.h>
#ifdef _WIN32
#define COBJMACROS
#include <windows.h>
#include <shellapi.h>
#include <shlobj.h>
#include <shobjidl.h>
#endif

int32_t perigee_set_icon(const uint8_t *path, size_t len) { (void)path; (void)len; return 0; }

#ifdef _WIN32

int32_t perigee_dark_mode(void) {
    DWORD light = 1, size = sizeof light;
    LSTATUS r = RegGetValueW(HKEY_CURRENT_USER, L"Software\\Microsoft\\Windows\\CurrentVersion\\Themes\\Personalize",
                             L"AppsUseLightTheme", RRF_RT_REG_DWORD, NULL, &light, &size);
    return r == ERROR_SUCCESS ? light == 0 : 0;
}

#define WIDE_MAX 32768

// Windows' own text, with its own slashes. The caller frees it.
static wchar_t *wide(const uint8_t *s, size_t len, int is_path) {
    if (len == 0 || len >= WIDE_MAX) return NULL;
    int n = MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS, (const char *)s, (int)len, NULL, 0);
    if (n <= 0) return NULL;
    wchar_t *w = HeapAlloc(GetProcessHeap(), 0, ((size_t)n + 1) * sizeof *w);
    if (!w) return NULL;
    MultiByteToWideChar(CP_UTF8, 0, (const char *)s, (int)len, w, n);
    w[n] = 0;
    if (is_path) for (int i = 0; i < n; i++) if (w[i] == L'/') w[i] = L'\\';
    return w;
}

static void release(wchar_t *w) { if (w) HeapFree(GetProcessHeap(), 0, w); }

int32_t perigee_choose_folder(const uint8_t *from, size_t from_len, uint8_t *out, size_t out_len) {
    HRESULT com = CoInitializeEx(NULL, COINIT_APARTMENTTHREADED | COINIT_DISABLE_OLE1DDE);
    IFileOpenDialog *d = NULL;
    int32_t got = -1;
    if (SUCCEEDED(CoCreateInstance(&CLSID_FileOpenDialog, NULL, CLSCTX_INPROC_SERVER, &IID_IFileOpenDialog, (void **)&d))) {
        DWORD how = 0;
        IFileOpenDialog_GetOptions(d, &how);
        IFileOpenDialog_SetOptions(d, how | FOS_PICKFOLDERS | FOS_FORCEFILESYSTEM | FOS_PATHMUSTEXIST);
        IFileOpenDialog_SetTitle(d, L"Choose a project, or the folder you keep your projects in");
        IFileOpenDialog_SetOkButtonLabel(d, L"Use this folder");
        wchar_t *start = wide(from, from_len, 1);
        IShellItem *item = NULL;
        if (start && SUCCEEDED(SHCreateItemFromParsingName(start, NULL, &IID_IShellItem, (void **)&item))) {
            IFileOpenDialog_SetFolder(d, item);
            IShellItem_Release(item);
        }
        release(start);
        got = 0;
        if (SUCCEEDED(IFileOpenDialog_Show(d, GetActiveWindow())) && SUCCEEDED(IFileOpenDialog_GetResult(d, &item))) {
            wchar_t *path = NULL;
            if (SUCCEEDED(IShellItem_GetDisplayName(item, SIGDN_FILESYSPATH, &path))) {
                int n = WideCharToMultiByte(CP_UTF8, 0, path, -1, NULL, 0, NULL, NULL) - 1;
                if (n > 0 && (size_t)n < out_len) { WideCharToMultiByte(CP_UTF8, 0, path, -1, (char *)out, n + 1, NULL, NULL); got = n; }
                CoTaskMemFree(path);
            }
            IShellItem_Release(item);
        }
        IFileOpenDialog_Release(d);
    }
    if (SUCCEEDED(com)) CoUninitialize();
    return got;
}

int32_t perigee_open_page(const uint8_t *url, size_t len) {
    wchar_t *w = wide(url, len, 0);
    int ok = w && (INT_PTR)ShellExecuteW(NULL, L"open", w, NULL, NULL, SW_SHOWNORMAL) > 32;
    release(w);
    return ok;
}

int32_t perigee_reveal(const uint8_t *path, size_t len) {
    HRESULT com = CoInitializeEx(NULL, COINIT_APARTMENTTHREADED | COINIT_DISABLE_OLE1DDE);
    wchar_t *w = wide(path, len, 1);
    PIDLIST_ABSOLUTE item = w ? ILCreateFromPathW(w) : NULL;
    int ok = item && SUCCEEDED(SHOpenFolderAndSelectItems(item, 0, NULL, 0));
    if (item) ILFree(item);
    release(w);
    if (SUCCEEDED(com)) CoUninitialize();
    return ok;
}

#else

// Linux has no single way to do any of these. The app runs the desktop's own programs instead.
int32_t perigee_dark_mode(void) { return -1; }
int32_t perigee_choose_folder(const uint8_t *from, size_t from_len, uint8_t *out, size_t out_len) { (void)from; (void)from_len; (void)out; (void)out_len; return -1; }
int32_t perigee_open_page(const uint8_t *url, size_t len) { (void)url; (void)len; return 0; }
int32_t perigee_reveal(const uint8_t *path, size_t len) { (void)path; (void)len; return 0; }

#endif
