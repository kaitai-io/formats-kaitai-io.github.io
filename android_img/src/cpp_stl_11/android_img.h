#pragma once

// This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

class android_img_t;

#include "kaitai/kaitaistruct.h"
#include <stdint.h>
#include <memory>

#if KAITAI_STRUCT_VERSION < 11000L
#error "Incompatible Kaitai Struct C++/STL API: version 0.11 or later is required"
#endif

/**
 * An **Android boot image** contains the kernel and the ramdisk that the
 * bootloader of an Android device loads, together with a header that describes
 * them. Recovery images have the same format, and so do
 * [`init_boot` images](https://source.android.com/docs/core/architecture/partitions/generic-boot),
 * which devices launching with Android 13 or later use for the ramdisk.
 * 
 * Header versions 0 to 2 have a configurable page size and optional parts, such
 * as a second-stage bootloader or a device tree blob. Versions 3 and 4 use
 * 4096-byte pages and drop these optional parts. The device tree blob moved to a
 * separate vendor boot image, which this Kaitai Struct implementation doesn't
 * parse. Version 4 can declare a boot signature in the header.
 * 
 * For versions 3 and 4, parsing ends where the parts declared in the header end,
 * so the image can be carved out of a partition dump. Data appended after
 * these parts isn't read, for example:
 * 
 * * the 16 KiB boot signature that Generic Kernel Image (GKI) certification
 *   [appends](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/gki/certify_bootimg.py#79)
 *   without declaring it in the header
 * * the footer that Android Verified Boot (AVB) adds at the end of the
 *   partition
 * \sa https://source.android.com/docs/core/architecture/bootloader/boot-image-header Source
 * \sa https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h Git tag "android-17.0.0_r2"
 */

class android_img_t : public kaitai::kstruct {

public:
    class body_v0_v1_v2_t;
    class body_v3_v4_t;
    class header_v3_v4_t;
    class load_t;
    class load_long_t;
    class os_version_t;
    class size_offset_t;

    android_img_t(kaitai::kstream* p__io, kaitai::kstruct* p__parent = nullptr, android_img_t* p__root = nullptr);

private:
    void _read();
    void _clean_up();

public:
    ~android_img_t();

    class body_v0_v1_v2_t : public kaitai::kstruct {

    public:

        body_v0_v1_v2_t(kaitai::kstream* p__io, android_img_t* p__parent = nullptr, android_img_t* p__root = nullptr);

    private:
        void _read();
        void _clean_up();

    public:
        ~body_v0_v1_v2_t();

    private:
        bool f_base;
        int32_t m_base;

    public:

        /**
         * base loading address
         */
        int32_t base();

    private:
        bool f_dtb_img;
        std::string m_dtb_img;
        bool n_dtb_img;

    public:
        bool _is_null_dtb_img() { dtb_img(); return n_dtb_img; };

    private:

    public:
        std::string dtb_img();

    private:
        bool f_dtb_offset;
        int32_t m_dtb_offset;
        bool n_dtb_offset;

    public:
        bool _is_null_dtb_offset() { dtb_offset(); return n_dtb_offset; };

    private:

    public:

        /**
         * dtb offset from base
         */
        int32_t dtb_offset();

    private:
        bool f_kernel_img;
        std::string m_kernel_img;

    public:
        std::string kernel_img();

    private:
        bool f_kernel_offset;
        int32_t m_kernel_offset;

    public:

        /**
         * kernel offset from base
         */
        int32_t kernel_offset();

    private:
        bool f_ramdisk_img;
        std::string m_ramdisk_img;
        bool n_ramdisk_img;

    public:
        bool _is_null_ramdisk_img() { ramdisk_img(); return n_ramdisk_img; };

    private:

    public:
        std::string ramdisk_img();

    private:
        bool f_ramdisk_offset;
        int32_t m_ramdisk_offset;

    public:

        /**
         * ramdisk offset from base
         */
        int32_t ramdisk_offset();

    private:
        bool f_recovery_dtbo_img;
        std::string m_recovery_dtbo_img;
        bool n_recovery_dtbo_img;

    public:
        bool _is_null_recovery_dtbo_img() { recovery_dtbo_img(); return n_recovery_dtbo_img; };

    private:

    public:
        std::string recovery_dtbo_img();

    private:
        bool f_second_img;
        std::string m_second_img;
        bool n_second_img;

    public:
        bool _is_null_second_img() { second_img(); return n_second_img; };

    private:

    public:
        std::string second_img();

    private:
        bool f_second_offset;
        int32_t m_second_offset;

    public:

        /**
         * 2nd bootloader offset from base
         */
        int32_t second_offset();

    private:
        bool f_tags_offset;
        int32_t m_tags_offset;

    public:

        /**
         * tags offset from base
         */
        int32_t tags_offset();

    private:
        std::unique_ptr<load_t> m_kernel;
        std::unique_ptr<load_t> m_ramdisk;
        std::unique_ptr<load_t> m_second;
        uint32_t m_tags_load;
        uint32_t m_page_size;
        uint32_t m_header_version;
        std::unique_ptr<os_version_t> m_os_version;
        std::string m_name;
        std::string m_cmdline;
        std::string m_sha;
        std::string m_extra_cmdline;
        std::unique_ptr<size_offset_t> m_recovery_dtbo;
        bool n_recovery_dtbo;

    public:
        bool _is_null_recovery_dtbo() { recovery_dtbo(); return n_recovery_dtbo; };

    private:
        uint32_t m_boot_header_size;
        bool n_boot_header_size;

    public:
        bool _is_null_boot_header_size() { boot_header_size(); return n_boot_header_size; };

    private:
        std::unique_ptr<load_long_t> m_dtb;
        bool n_dtb;

    public:
        bool _is_null_dtb() { dtb(); return n_dtb; };

    private:
        android_img_t* m__root;
        android_img_t* m__parent;

    public:
        load_t* kernel() const { return m_kernel.get(); }
        load_t* ramdisk() const { return m_ramdisk.get(); }
        load_t* second() const { return m_second.get(); }
        uint32_t tags_load() const { return m_tags_load; }
        uint32_t page_size() const { return m_page_size; }
        uint32_t header_version() const { return m_header_version; }
        os_version_t* os_version() const { return m_os_version.get(); }
        std::string name() const { return m_name; }
        std::string cmdline() const { return m_cmdline; }
        std::string sha() const { return m_sha; }
        std::string extra_cmdline() const { return m_extra_cmdline; }
        size_offset_t* recovery_dtbo() const { return m_recovery_dtbo.get(); }
        uint32_t boot_header_size() const { return m_boot_header_size; }
        load_long_t* dtb() const { return m_dtb.get(); }
        android_img_t* _root() const { return m__root; }
        android_img_t* _parent() const { return m__parent; }
    };

    /**
     * \sa https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#218 Git tag "android-17.0.0_r2"
     * \sa https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#324 Git tag "android-17.0.0_r2"
     */

    class body_v3_v4_t : public kaitai::kstruct {

    public:

        body_v3_v4_t(kaitai::kstream* p__io, android_img_t* p__parent = nullptr, android_img_t* p__root = nullptr);

    private:
        void _read();
        void _clean_up();

    public:
        ~body_v3_v4_t();

    private:
        std::unique_ptr<header_v3_v4_t> m_header;
        std::string m_kernel_img;
        std::string m_kernel_padding;
        std::string m_ramdisk_img;
        std::string m_ramdisk_padding;
        std::string m_boot_signature;
        bool n_boot_signature;

    public:
        bool _is_null_boot_signature() { boot_signature(); return n_boot_signature; };

    private:
        std::string m_boot_signature_padding;
        bool n_boot_signature_padding;

    public:
        bool _is_null_boot_signature_padding() { boot_signature_padding(); return n_boot_signature_padding; };

    private:
        android_img_t* m__root;
        android_img_t* m__parent;
        std::string m__raw_header;
        std::unique_ptr<kaitai::kstream> m__io__raw_header;

    public:
        header_v3_v4_t* header() const { return m_header.get(); }
        std::string kernel_img() const { return m_kernel_img; }
        std::string kernel_padding() const { return m_kernel_padding; }
        std::string ramdisk_img() const { return m_ramdisk_img; }
        std::string ramdisk_padding() const { return m_ramdisk_padding; }

        /**
         * Boot signature declared in the header.
         * 
         * In GKI boot images signed with the
         * [deprecated `--gki_signing_*` options](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#552)
         * of `mkbootimg.py`, the boot signature is an AVB vbmeta image that
         * [certifies](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#597)
         * the header, the kernel and the ramdisk.
         * 
         * The header is written and certified before the signature exists, so
         * `mkbootimg.py` declares a
         * [fixed size of 4096 bytes](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#138)
         * and [fills the rest of the signature with zeros](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#609).
         * 
         * `mkbootimg.py` from Android 12 declares these 4096 bytes in
         * [every version 4 image](https://android.googlesource.com/platform/system/tools/mkbootimg/+/865de6aa00d3e8523e832747921fb86f387e1954/mkbootimg.py#129)
         * and [writes only zeros](https://android.googlesource.com/platform/system/tools/mkbootimg/+/865de6aa00d3e8523e832747921fb86f387e1954/mkbootimg.py#580)
         * if no signing key is given, e.g. in TWRP recovery images. Since
         * Android 13, `mkbootimg.py`
         * [declares no boot signature](https://android.googlesource.com/platform/system/tools/mkbootimg/+/6cb944b82c819b691bc21d8228e155f1db07a446/mkbootimg.py#136)
         * in unsigned images.
         */
        std::string boot_signature() const { return m_boot_signature; }
        std::string boot_signature_padding() const { return m_boot_signature_padding; }
        android_img_t* _root() const { return m__root; }
        android_img_t* _parent() const { return m__parent; }
        std::string _raw_header() const { return m__raw_header; }
        kaitai::kstream* _io__raw_header() const { return m__io__raw_header.get(); }
    };

    /**
     * \sa https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#263 Git tag "android-17.0.0_r2"
     * \sa https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#413 Git tag "android-17.0.0_r2"
     */

    class header_v3_v4_t : public kaitai::kstruct {

    public:

        header_v3_v4_t(kaitai::kstream* p__io, android_img_t::body_v3_v4_t* p__parent = nullptr, android_img_t* p__root = nullptr);

    private:
        void _read();
        void _clean_up();

    public:
        ~header_v3_v4_t();

    private:
        uint32_t m_len_kernel;
        uint32_t m_len_ramdisk;
        std::unique_ptr<os_version_t> m_os_version;
        uint32_t m_len_header;
        std::string m_reserved;
        uint32_t m_header_version;
        std::string m_cmdline;
        uint32_t m_len_signature;
        bool n_len_signature;

    public:
        bool _is_null_len_signature() { len_signature(); return n_len_signature; };

    private:
        android_img_t* m__root;
        android_img_t::body_v3_v4_t* m__parent;

    public:
        uint32_t len_kernel() const { return m_len_kernel; }
        uint32_t len_ramdisk() const { return m_len_ramdisk; }

        /**
         * OS version and security patch level, as in versions 0 to 2.
         * 
         * GKI boot images from Android 13 on set `os_version` to zero, as
         * [documented](https://source.android.com/docs/core/architecture/kernel/gki-android13-5_10-release-builds#boot-image-os-version-spl)
         * for GKI releases. Device builds store the OS version and the security
         * patch level in AVB properties instead.
         */
        os_version_t* os_version() const { return m_os_version.get(); }
        uint32_t len_header() const { return m_len_header; }
        std::string reserved() const { return m_reserved; }
        uint32_t header_version() const { return m_header_version; }
        std::string cmdline() const { return m_cmdline; }
        uint32_t len_signature() const { return m_len_signature; }
        android_img_t* _root() const { return m__root; }
        android_img_t::body_v3_v4_t* _parent() const { return m__parent; }
    };

    class load_t : public kaitai::kstruct {

    public:

        load_t(kaitai::kstream* p__io, android_img_t::body_v0_v1_v2_t* p__parent = nullptr, android_img_t* p__root = nullptr);

    private:
        void _read();
        void _clean_up();

    public:
        ~load_t();

    private:
        uint32_t m_size;
        uint32_t m_addr;
        android_img_t* m__root;
        android_img_t::body_v0_v1_v2_t* m__parent;

    public:
        uint32_t size() const { return m_size; }
        uint32_t addr() const { return m_addr; }
        android_img_t* _root() const { return m__root; }
        android_img_t::body_v0_v1_v2_t* _parent() const { return m__parent; }
    };

    class load_long_t : public kaitai::kstruct {

    public:

        load_long_t(kaitai::kstream* p__io, android_img_t::body_v0_v1_v2_t* p__parent = nullptr, android_img_t* p__root = nullptr);

    private:
        void _read();
        void _clean_up();

    public:
        ~load_long_t();

    private:
        uint32_t m_size;
        uint64_t m_addr;
        android_img_t* m__root;
        android_img_t::body_v0_v1_v2_t* m__parent;

    public:
        uint32_t size() const { return m_size; }
        uint64_t addr() const { return m_addr; }
        android_img_t* _root() const { return m__root; }
        android_img_t::body_v0_v1_v2_t* _parent() const { return m__parent; }
    };

    class os_version_t : public kaitai::kstruct {

    public:

        os_version_t(kaitai::kstream* p__io, kaitai::kstruct* p__parent = nullptr, android_img_t* p__root = nullptr);

    private:
        void _read();
        void _clean_up();

    public:
        ~os_version_t();

    private:
        bool f_major;
        int32_t m_major;

    public:
        int32_t major();

    private:
        bool f_minor;
        int32_t m_minor;

    public:
        int32_t minor();

    private:
        bool f_month;
        int32_t m_month;

    public:
        int32_t month();

    private:
        bool f_patch;
        int32_t m_patch;

    public:
        int32_t patch();

    private:
        bool f_year;
        int32_t m_year;

    public:
        int32_t year();

    private:
        uint32_t m_version;
        android_img_t* m__root;
        kaitai::kstruct* m__parent;

    public:
        uint32_t version() const { return m_version; }
        android_img_t* _root() const { return m__root; }
        kaitai::kstruct* _parent() const { return m__parent; }
    };

    class size_offset_t : public kaitai::kstruct {

    public:

        size_offset_t(kaitai::kstream* p__io, android_img_t::body_v0_v1_v2_t* p__parent = nullptr, android_img_t* p__root = nullptr);

    private:
        void _read();
        void _clean_up();

    public:
        ~size_offset_t();

    private:
        uint32_t m_size;
        uint64_t m_offset;
        android_img_t* m__root;
        android_img_t::body_v0_v1_v2_t* m__parent;

    public:
        uint32_t size() const { return m_size; }
        uint64_t offset() const { return m_offset; }
        android_img_t* _root() const { return m__root; }
        android_img_t::body_v0_v1_v2_t* _parent() const { return m__parent; }
    };

private:
    bool f_header_version;
    uint32_t m_header_version;

public:
    uint32_t header_version();

private:
    std::string m_magic;
    std::unique_ptr<kaitai::kstruct> m_body;
    android_img_t* m__root;
    kaitai::kstruct* m__parent;

public:
    std::string magic() const { return m_magic; }
    kaitai::kstruct* body() const { return m_body.get(); }
    android_img_t* _root() const { return m__root; }
    kaitai::kstruct* _parent() const { return m__parent; }
};
