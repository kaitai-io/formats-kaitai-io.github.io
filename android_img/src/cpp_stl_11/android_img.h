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
 * Some images use a variant of the version 0 header. In place of the header
 * version, this variant contains the size (`dt_size`) of a device tree image,
 * which is stored after the other parts. Qualcomm's LK bootloader reads this
 * variant if built without the `OSVERSION_IN_BOOTIMAGE` build option, and
 * tools such as `mkbootimg.py` of LineageOS 22.2 (with `--dt`) write it.
 * 
 * Each part is padded to a whole page. Parsing stops after the padding of the
 * last part that the header declares, so the image can be carved out of a
 * partition dump. Data appended after the image isn't read, for example:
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
    class os_version_t;
    class padded_part_t;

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
        uint32_t m_len_kernel;
        uint32_t m_kernel_addr;
        uint32_t m_len_ramdisk;
        uint32_t m_ramdisk_addr;
        uint32_t m_len_second;
        uint32_t m_second_addr;
        uint32_t m_tags_addr;
        uint32_t m_page_size;
        uint32_t m_header_version;
        std::unique_ptr<os_version_t> m_os_version;
        std::string m_name;
        std::string m_cmdline;
        std::string m_id;
        std::string m_extra_cmdline;
        uint32_t m_len_recovery_dtbo;
        bool n_len_recovery_dtbo;

    public:
        bool _is_null_len_recovery_dtbo() { len_recovery_dtbo(); return n_len_recovery_dtbo; };

    private:
        uint64_t m_ofs_recovery_dtbo;
        bool n_ofs_recovery_dtbo;

    public:
        bool _is_null_ofs_recovery_dtbo() { ofs_recovery_dtbo(); return n_ofs_recovery_dtbo; };

    private:
        uint32_t m_len_header;
        bool n_len_header;

    public:
        bool _is_null_len_header() { len_header(); return n_len_header; };

    private:
        uint32_t m_len_dtb;
        bool n_len_dtb;

    public:
        bool _is_null_len_dtb() { len_dtb(); return n_len_dtb; };

    private:
        uint64_t m_dtb_addr;
        bool n_dtb_addr;

    public:
        bool _is_null_dtb_addr() { dtb_addr(); return n_dtb_addr; };

    private:
        std::string m_header_padding;
        std::unique_ptr<padded_part_t> m_kernel_img;
        std::unique_ptr<padded_part_t> m_ramdisk_img;
        std::unique_ptr<padded_part_t> m_second_img;
        std::unique_ptr<padded_part_t> m_dt_img;
        bool n_dt_img;

    public:
        bool _is_null_dt_img() { dt_img(); return n_dt_img; };

    private:
        std::string m_recovery_dtbo_offset_check;
        bool n_recovery_dtbo_offset_check;

    public:
        bool _is_null_recovery_dtbo_offset_check() { recovery_dtbo_offset_check(); return n_recovery_dtbo_offset_check; };

    private:
        std::unique_ptr<padded_part_t> m_recovery_dtbo_img;
        bool n_recovery_dtbo_img;

    public:
        bool _is_null_recovery_dtbo_img() { recovery_dtbo_img(); return n_recovery_dtbo_img; };

    private:
        std::unique_ptr<padded_part_t> m_dtb_img;
        bool n_dtb_img;

    public:
        bool _is_null_dtb_img() { dtb_img(); return n_dtb_img; };

    private:
        android_img_t* m__root;
        android_img_t* m__parent;

    public:
        uint32_t len_kernel() const { return m_len_kernel; }
        uint32_t kernel_addr() const { return m_kernel_addr; }
        uint32_t len_ramdisk() const { return m_len_ramdisk; }
        uint32_t ramdisk_addr() const { return m_ramdisk_addr; }
        uint32_t len_second() const { return m_len_second; }
        uint32_t second_addr() const { return m_second_addr; }
        uint32_t tags_addr() const { return m_tags_addr; }

        /**
         * The header and each part start at a multiple of the page size, as
         * the [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#69)
         * says ("all entities are page_size aligned in flash").
         */
        uint32_t page_size() const { return m_page_size; }

        /**
         * Header version (0, 1 or 2). In the variant with a device tree image
         * (`dt_img`), this field contains the size of that image (`dt_size`)
         * instead. This Kaitai Struct implementation takes values above 8 as
         * such a size.
         */
        uint32_t header_version() const { return m_header_version; }

        /**
         * OS version (`major`.`minor`.`patch`) and security patch level
         * (`year`-`month`), packed into 32 bits as the
         * [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#99)
         * describes.
         * 
         * `os_version` is zero if `mkbootimg.py` is given neither an OS
         * version nor a patch level (both
         * [default to 0](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#528)).
         */
        os_version_t* os_version() const { return m_os_version.get(); }
        std::string name() const { return m_name; }
        std::string cmdline() const { return m_cmdline; }

        /**
         * AOSP's `mkbootimg.py`
         * [stores a SHA-1 hash](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#229)
         * of all parts and their sizes in this field. The hash is padded with
         * zeros to 32 bytes.
         * 
         * Other tools may store something else. The
         * [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#121)
         * lists "timestamp / checksum / sha1 / etc", and osm0sis's `mkbootimg`
         * can store a
         * [SHA-256 hash](https://github.com/osm0sis/mkbootimg/blob/2375c167cbcb10d1ea2c357b7f0a90625462f9be/mkbootimg.c#L150)
         * instead.
         */
        std::string id() const { return m_id; }

        /**
         * Continuation of `cmdline`. Only the bytes before the first null byte
         * are kept, or all 1024 bytes if there is none.
         * 
         * It's read as bytes and not as text because some images have
         * non-ASCII bytes in this field. For example, TWRP images for the
         * recovery partition of the Barnes & Noble Nook Tablet, such as
         * [`twrp-3.0.0-0-acclaim.img`](https://dl.twrp.me/acclaim/twrp-3.0.0-0-acclaim.img.html)
         * ([archived image](https://web.archive.org/web/20261210185130/https://dl.twrp.me/acclaim/twrp-3.0.0-0-acclaim.img)),
         * have 1024 `FF` bytes in this field. The field was
         * [added in 2013](https://android.googlesource.com/platform/system/core/+/d35ce3563b4d86702cec4c8f7031fb8a1c55cac2%5E%21/);
         * before that, these bytes were part of the padding after the header.
         */
        std::string extra_cmdline() const { return m_extra_cmdline; }
        uint32_t len_recovery_dtbo() const { return m_len_recovery_dtbo; }
        uint64_t ofs_recovery_dtbo() const { return m_ofs_recovery_dtbo; }
        uint32_t len_header() const { return m_len_header; }
        uint32_t len_dtb() const { return m_len_dtb; }
        uint64_t dtb_addr() const { return m_dtb_addr; }
        std::string header_padding() const { return m_header_padding; }
        padded_part_t* kernel_img() const { return m_kernel_img.get(); }
        padded_part_t* ramdisk_img() const { return m_ramdisk_img.get(); }
        padded_part_t* second_img() const { return m_second_img.get(); }

        /**
         * Device tree image, e.g. a Qualcomm
         * [`QCDT`](https://git.codelinaro.org/clo/la/kernel/lk/-/blob/2fc1e3d6a9a4b89faabbd763e4a662965789f951/platform/msm_shared/include/dev_tree.h#L37)
         * or a Samsung [`DTBH`](https://github.com/LineageOS/android_hardware_samsung/blob/66790eac14548304f400261bdd4fa9659b141a9c/dtbhtool/dtbimg.c#L285)
         * table. For example, the TWRP image
         * [`twrp-3.0.0-0-hima.img`](https://dl.twrp.me/hima/twrp-3.0.0-0-hima.img.html)
         * ([archived image](https://web.archive.org/web/20261211152406/https://dl.twrp.me/hima/twrp-3.0.0-0-hima.img))
         * for the HTC One M9 has a `QCDT` table.
         * 
         * Images with this field use a variant of the version 0 header, which
         * has the size of the device tree image (`dt_size`) in place of
         * `header_version`. Qualcomm's LK bootloader
         * [declares `dt_size`](https://git.codelinaro.org/clo/la/kernel/lk/-/blob/2fc1e3d6a9a4b89faabbd763e4a662965789f951/app/aboot/bootimg.h#L60-66)
         * when built without `OSVERSION_IN_BOOTIMAGE`, and it
         * [reads the device tree image right after the second stage](https://git.codelinaro.org/clo/la/kernel/lk/-/blob/2fc1e3d6a9a4b89faabbd763e4a662965789f951/app/aboot/aboot.c#L2038).
         * [`mkbootimg.py --dt`](https://github.com/LineageOS/android_system_tools_mkbootimg/blob/68697756a3ad6a2f123534b21ad55b9d4a97f0b5/mkbootimg.py#L222)
         * of LineageOS 22.2 and osm0sis's
         * [`mkbootimg --dt`](https://github.com/osm0sis/mkbootimg/blob/2375c167cbcb10d1ea2c357b7f0a90625462f9be/mkbootimg.c#L446)
         * write this variant.
         */
        padded_part_t* dt_img() const { return m_dt_img.get(); }
        std::string recovery_dtbo_offset_check() const { return m_recovery_dtbo_offset_check; }

        /**
         * Recovery DTBO or ACPIO image: a device tree or ACPI overlay image.
         * Recovery images of non-A/B devices need it, as the
         * [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#157)
         * says. When such a device boots into recovery, the bootloader
         * [can load this overlay](https://source.android.com/docs/core/architecture/bootloader/recovery-images).
         */
        padded_part_t* recovery_dtbo_img() const { return m_recovery_dtbo_img.get(); }
        padded_part_t* dtb_img() const { return m_dtb_img.get(); }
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
        std::unique_ptr<padded_part_t> m_kernel_img;
        std::unique_ptr<padded_part_t> m_ramdisk_img;
        std::unique_ptr<padded_part_t> m_boot_signature;
        bool n_boot_signature;

    public:
        bool _is_null_boot_signature() { boot_signature(); return n_boot_signature; };

    private:
        android_img_t* m__root;
        android_img_t* m__parent;
        std::string m__raw_header;
        std::unique_ptr<kaitai::kstream> m__io__raw_header;

    public:
        header_v3_v4_t* header() const { return m_header.get(); }
        padded_part_t* kernel_img() const { return m_kernel_img.get(); }
        padded_part_t* ramdisk_img() const { return m_ramdisk_img.get(); }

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
        padded_part_t* boot_signature() const { return m_boot_signature.get(); }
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

    class padded_part_t : public kaitai::kstruct {

    public:

        padded_part_t(uint32_t p_len_data, uint32_t p_page_size, kaitai::kstream* p__io, kaitai::kstruct* p__parent = nullptr, android_img_t* p__root = nullptr);

    private:
        void _read();
        void _clean_up();

    public:
        ~padded_part_t();

    private:
        std::string m_data;
        std::string m_padding;
        uint32_t m_len_data;
        uint32_t m_page_size;
        android_img_t* m__root;
        kaitai::kstruct* m__parent;

    public:
        std::string data() const { return m_data; }
        std::string padding() const { return m_padding; }
        uint32_t len_data() const { return m_len_data; }
        uint32_t page_size() const { return m_page_size; }
        android_img_t* _root() const { return m__root; }
        kaitai::kstruct* _parent() const { return m__parent; }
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
