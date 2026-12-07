#pragma once

// This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

class dfu_t;

#include "kaitai/kaitaistruct.h"
#include <stdint.h>
#include <memory>
#include <vector>

#if KAITAI_STRUCT_VERSION < 11000L
#error "Incompatible Kaitai Struct C++/STL API: version 0.11 or later is required"
#endif

/**
 * A **DFU (Device Firmware Upgrade) file** contains firmware for a USB
 * device that supports DFU, the USB device class for firmware updates.
 * Host tools such as [dfu-util](https://dfu-util.sourceforge.net/)
 * and [fwupd](https://github.com/fwupd/fwupd)
 * check the file and write the firmware to the device. STM32
 * microcontrollers, System76 Launch keyboards and the Flipper Zero are
 * among the devices updated this way.
 * 
 * This Kaitai Struct implementation parses two DFU formats, both with the
 * `.dfu` extension:
 * 
 * * A **plain DFU file** is the firmware followed by the DFU suffix. The
 *   suffix contains the USB vendor ID and product ID of the device to be
 *   updated and ends with a CRC.
 * * **DfuSe** is an extension of DFU by STMicroelectronics (ST). A DfuSe file
 *   starts with a prefix that begins with `DfuSe`. Then come the targets,
 *   which ST's specification UM0391
 *   [calls images](https://rc.fdr.hu/UM0391.pdf#page=5).
 *   Each target contains elements, and each element is a block of data with
 *   its address on the device. The file ends with the same DFU suffix as a
 *   plain DFU file.
 * 
 * A file that starts with `DfuSe` is parsed as a DfuSe file, and any other
 * file as a plain DFU file. This implementation reads a DfuSe file from the
 * start and stops right after the suffix, so a DfuSe file can also be parsed
 * at the start of a larger stream, e.g. when carving the DfuSe file out of a
 * larger file. In contrast, a plain DFU file has no length field at its
 * start, so this implementation reads the suffix from the end of the stream.
 * Therefore, a plain DFU file **must end where the stream ends**.
 * 
 * For plain DFU files, this implementation checks the `UFD` signature and
 * that `len_suffix` is at least 16 and at most the file size, as dfu-util
 * does. There are two differences from dfu-util:
 * 
 * * The CRC isn't checked.
 * * `dfu_version` must be 0x0100, as DFU 1.1 specifies. dfu-util accepts
 *   any value.
 * 
 * For DfuSe files, this Kaitai Struct implementation checks what ST's own
 * reader (the `STDFUFiles` library of ST's DfuSe Demo) checks, with these
 * differences:
 * 
 * * The CRC isn't checked.
 * * ST's reader takes the suffix from the last 16 bytes of the file, while
 *   this Kaitai Struct implementation reads the suffix right after the last
 *   target. ST's reader therefore rejects a file with extra bytes after the
 *   suffix, but this implementation ignores such bytes. Extra bytes between
 *   the last target and the suffix are the opposite case: ST's reader
 *   doesn't notice them, but this implementation rejects them.
 * * `len_file`, `len_elements` and `has_name_raw` are checked, although ST's
 *   reader doesn't check them.
 * * Target names are decoded as ASCII, so in some Kaitai Struct target
 *   languages (e.g. Python), a name with a byte above 0x7F would fail to
 *   parse.
 * 
 * UM0391 says that the fields of the
 * [prefix](https://rc.fdr.hu/UM0391.pdf#page=4)
 * and of the
 * [targets and elements](https://rc.fdr.hu/UM0391.pdf#page=6)
 * are big-endian. However, ST's own code, dfu-util, fwupd and all files
 * examined use little-endian, and so does this Kaitai Struct implementation.
 * 
 * Test files:
 * 
 * * <https://github.com/STMicroelectronics/STM32CubeF0/blob/693b250128d3505fe0ecf00c6271e2fa1d38f74f/Projects/STM32F072B-Discovery/Applications/USB_Device/DFU_Standalone/Binary/STM32F072B-Discovery_SysTick_0x08007000.dfu> -
 *   a DfuSe file from ST's examples for the STM32F072B-Discovery board.
 * * <https://micropython.org/download/ESPRUINO_PICO/> - DfuSe files with
 *   MicroPython for the Espruino Pico board. The download pages of many
 *   other STM32 boards have such files too.
 * * <https://github.com/particle-iot/device-os/releases/download/spark_11/core-firmware.dfu> -
 *   a plain DFU file with the firmware for Particle's Core board.
 * * <https://github.com/fwupd/fwupd-test-firmware/tree/e4ed048a3d5bbd1f1df08702052277959cca7e80/ci-tests/plugins/dfu/tests> -
 *   fwupd's plain DFU test files.
 * \sa https://www.usb.org/sites/default/files/DFU_1.1.pdf#page=40 USB DFU 1.1, Appendix B "DFU File Suffix"
 * \sa https://rc.fdr.hu/UM0391.pdf UM0391 "DfuSe File Format Specification" (ST, Rev 1)
 * \sa https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/STDFUFiles/DFUFILE.CPP ST's DfuSe reader and writer (DfuSe Demo V3.0.6, mirrored by Gadgetoid)
 * \sa https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_file.c dfu-util's DFU file reader (Git tag "v0.11")
 */

class dfu_t : public kaitai::kstruct {

public:
    class dfuse_t;
    class element_t;
    class suffix_t;
    class target_t;

    dfu_t(kaitai::kstream* p__io, kaitai::kstruct* p__parent = nullptr, dfu_t* p__root = nullptr);

private:
    void _read();
    void _clean_up();

public:
    ~dfu_t();

    /**
     * The DfuSe prefix (`DFUPREFIX` in UM0391 and ST's code) and the
     * targets.
     */

    class dfuse_t : public kaitai::kstruct {

    public:

        dfuse_t(kaitai::kstream* p__io, dfu_t* p__parent = nullptr, dfu_t* p__root = nullptr);

    private:
        void _read();
        void _clean_up();

    public:
        ~dfuse_t();

    private:
        std::string m_magic;
        uint8_t m_version;
        uint32_t m_len_file;
        uint8_t m_num_targets;
        std::unique_ptr<std::vector<std::unique_ptr<target_t>>> m_targets;
        std::string m__unnamed5;
        dfu_t* m__root;
        dfu_t* m__parent;

    public:
        std::string magic() const { return m_magic; }
        uint8_t version() const { return m_version; }

        /**
         * Length of the file, either with or without the 16-byte suffix
         * (writers differ).
         */
        uint32_t len_file() const { return m_len_file; }
        uint8_t num_targets() const { return m_num_targets; }
        std::vector<std::unique_ptr<target_t>>* targets() const { return m_targets.get(); }
        std::string _unnamed5() const { return m__unnamed5; }
        dfu_t* _root() const { return m__root; }
        dfu_t* _parent() const { return m__parent; }
    };

    class element_t : public kaitai::kstruct {

    public:

        element_t(kaitai::kstream* p__io, dfu_t::target_t* p__parent = nullptr, dfu_t* p__root = nullptr);

    private:
        void _read();
        void _clean_up();

    public:
        ~element_t();

    private:
        uint32_t m_address;
        uint32_t m_len_data;
        std::string m_data;
        dfu_t* m__root;
        dfu_t::target_t* m__parent;

    public:

        /**
         * Address on the device where `data` is written.
         */
        uint32_t address() const { return m_address; }
        uint32_t len_data() const { return m_len_data; }
        std::string data() const { return m_data; }
        dfu_t* _root() const { return m__root; }
        dfu_t::target_t* _parent() const { return m__parent; }
    };

    class suffix_t : public kaitai::kstruct {

    public:

        suffix_t(bool p_is_dfuse, kaitai::kstream* p__io, dfu_t* p__parent = nullptr, dfu_t* p__root = nullptr);

    private:
        void _read();
        void _clean_up();

    public:
        ~suffix_t();

    private:
        std::string m_extra;
        bool n_extra;

    public:
        bool _is_null_extra() { extra(); return n_extra; };

    private:
        uint16_t m_firmware_version;
        uint16_t m_product_id;
        uint16_t m_vendor_id;
        uint16_t m_dfu_version;
        std::string m_magic;
        uint8_t m_len_suffix;
        uint32_t m_crc32;
        bool m_is_dfuse;
        dfu_t* m__root;
        dfu_t* m__parent;

    public:

        /**
         * Fields that vendors or later revisions of DFU add before the
         * standard fields of the suffix, as
         * [DFU 1.1](https://www.usb.org/sites/default/files/DFU_1.1.pdf#page=40)
         * allows. fwupd's test file
         * [`metadata.dfu`](https://github.com/fwupd/fwupd-test-firmware/blob/e4ed048a3d5bbd1f1df08702052277959cca7e80/ci-tests/plugins/dfu/tests/metadata.dfu)
         * has 13 bytes here.
         */
        std::string extra() const { return m_extra; }

        /**
         * Version of the firmware as a BCD number, or 0xFFFF if none is
         * given.
         */
        uint16_t firmware_version() const { return m_firmware_version; }

        /**
         * USB product ID of the device to be updated, or 0xFFFF for any
         * product of the vendor.
         */
        uint16_t product_id() const { return m_product_id; }

        /**
         * USB vendor ID of the device to be updated, or 0xFFFF for any
         * device. Vendor and product IDs are listed at
         * <http://www.linux-usb.org/usb.ids>.
         */
        uint16_t vendor_id() const { return m_vendor_id; }

        /**
         * Version of the DFU specification: 0x0100 in plain DFU files and
         * 0x011A in DfuSe files. dfu-util
         * [calls 0x011A](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfuse.c#l758)
         * "DfuSe file version 1.1a".
         */
        uint16_t dfu_version() const { return m_dfu_version; }
        std::string magic() const { return m_magic; }

        /**
         * Length of the suffix, from `extra` (if any) to `crc32`.
         */
        uint8_t len_suffix() const { return m_len_suffix; }

        /**
         * CRC-32 of all bytes of the file before this field, without the
         * final XOR of the usual CRC-32. In Python, this is
         * `zlib.crc32(data) ^ 0xffffffff`, where `data` contains these bytes.
         * 
         * This Kaitai Struct implementation doesn't check the CRC.
         * [ST's reader](https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/STDFUFiles/DFUFILE.CPP#L152),
         * [dfu-util](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_file.c#l301)
         * and
         * [fwupd](https://github.com/fwupd/fwupd/blob/27be80ac78856aeb297d7ce7b0c6eead6682d6ec/libfwupdplugin/fu-dfu-firmware.c#L253-L264)
         * do.
         */
        uint32_t crc32() const { return m_crc32; }
        bool is_dfuse() const { return m_is_dfuse; }
        dfu_t* _root() const { return m__root; }
        dfu_t* _parent() const { return m__parent; }
    };

    /**
     * The target prefix (`TARGETPREFIX` in ST's code) and the elements.
     * UM0391 calls this a DFU image.
     */

    class target_t : public kaitai::kstruct {

    public:

        target_t(kaitai::kstream* p__io, dfu_t::dfuse_t* p__parent = nullptr, dfu_t* p__root = nullptr);

    private:
        void _read();
        void _clean_up();

    public:
        ~target_t();

    private:
        bool f_has_name;
        bool m_has_name;

    public:
        bool has_name();

    private:
        bool f_ofs_elements;
        int32_t m_ofs_elements;

    public:
        int32_t ofs_elements();

    private:
        std::string m_magic;
        uint8_t m_alt_setting;
        uint32_t m_has_name_raw;
        std::string m_name;
        bool n_name;

    public:
        bool _is_null_name() { name(); return n_name; };

    private:
        std::string m_unused_name;
        bool n_unused_name;

    public:
        bool _is_null_unused_name() { unused_name(); return n_unused_name; };

    private:
        uint32_t m_len_elements;
        uint32_t m_num_elements;
        std::string m__unnamed7;
        bool n__unnamed7;

    public:
        bool _is_null__unnamed7() { _unnamed7(); return n__unnamed7; };

    private:
        std::unique_ptr<std::vector<std::unique_ptr<element_t>>> m_elements;
        std::string m__unnamed9;
        dfu_t* m__root;
        dfu_t::dfuse_t* m__parent;

    public:
        std::string magic() const { return m_magic; }

        /**
         * Alternate setting of the device's DFU interface to use when writing
         * the target.
         */
        uint8_t alt_setting() const { return m_alt_setting; }
        uint32_t has_name_raw() const { return m_has_name_raw; }

        /**
         * Name of the target, e.g. `Flipper Zero F7` or `ST...`. The three
         * dots are part of the name: `ST...` is the default name in
         * [ST's DfuFileMgr](https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/DfuFileMgr/DfuFileMgrDlg.cpp#L53)
         * and in dfu-util v0.11's
         * [`dfuse-pack.py`](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/dfuse-pack.py#l17).
         * 
         * ST's tools write names in the Windows ANSI code page of the
         * writer's system
         * ([build settings](https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/DfuFileMgr/DfuFileMgr.vcxproj#L28-L51)).
         * This Kaitai Struct implementation decodes names as ASCII, which all
         * Windows ANSI code pages share. All names in the files examined are
         * ASCII. In some Kaitai Struct target languages (e.g. Python), a name
         * with a byte above 0x7F would fail to parse.
         * 
         * The name ends at the first null byte. ST's writer
         * [leaves](https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/STDFUFiles/DFUFILE.CPP#L239)
         * uninitialized bytes after it, which this implementation ignores.
         */
        std::string name() const { return m_name; }

        /**
         * The name field of a target without a name. Readers ignore it.
         */
        std::string unused_name() const { return m_unused_name; }

        /**
         * Length of `elements` in bytes.
         */
        uint32_t len_elements() const { return m_len_elements; }
        uint32_t num_elements() const { return m_num_elements; }
        std::string _unnamed7() const { return m__unnamed7; }
        std::vector<std::unique_ptr<element_t>>* elements() const { return m_elements.get(); }
        std::string _unnamed9() const { return m__unnamed9; }
        dfu_t* _root() const { return m__root; }
        dfu_t::dfuse_t* _parent() const { return m__parent; }
    };

private:
    bool f_bytes_lookahead;
    std::string m_bytes_lookahead;

public:
    std::string bytes_lookahead();

private:
    bool f_is_dfuse;
    bool m_is_dfuse;

public:
    bool is_dfuse();

private:
    bool f_len_suffix_at_end;
    uint8_t m_len_suffix_at_end;
    bool n_len_suffix_at_end;

public:
    bool _is_null_len_suffix_at_end() { len_suffix_at_end(); return n_len_suffix_at_end; };

private:

public:

    /**
     * `<suffix>.len_suffix`, read from the end of a plain DFU file to find
     * where the firmware ends.
     */
    uint8_t len_suffix_at_end();

private:
    std::unique_ptr<dfuse_t> m_dfuse;
    bool n_dfuse;

public:
    bool _is_null_dfuse() { dfuse(); return n_dfuse; };

private:
    std::string m_firmware;
    bool n_firmware;

public:
    bool _is_null_firmware() { firmware(); return n_firmware; };

private:
    std::unique_ptr<suffix_t> m_suffix;
    dfu_t* m__root;
    kaitai::kstruct* m__parent;

public:
    dfuse_t* dfuse() const { return m_dfuse.get(); }

    /**
     * The firmware. dfu-util
     * [sends](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_load.c#l113)
     * everything before the suffix to the device. Some devices expect a
     * prefix of their own at the start of the firmware, e.g. TI Stellaris
     * and NXP LPC microcontrollers. dfu-util's `dfu-prefix` tool
     * [can add either of these prefixes](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_file.c#l381).
     * This Kaitai Struct implementation leaves such a prefix in `firmware`.
     */
    std::string firmware() const { return m_firmware; }
    suffix_t* suffix() const { return m_suffix.get(); }
    dfu_t* _root() const { return m__root; }
    kaitai::kstruct* _parent() const { return m__parent; }
};
