<?php
// This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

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
 */

namespace {
    class AndroidImg extends \Kaitai\Struct\Struct {
        public function __construct(\Kaitai\Struct\Stream $_io, ?\Kaitai\Struct\Struct $_parent = null, ?\AndroidImg $_root = null) {
            parent::__construct($_io, $_parent, $_root === null ? $this : $_root);
            $this->_read();
        }

        private function _read() {
            $this->_m_magic = $this->_io->readBytes(8);
            if (!($this->_m_magic == "\x41\x4E\x44\x52\x4F\x49\x44\x21")) {
                throw new \Kaitai\Struct\Error\ValidationNotEqualError("\x41\x4E\x44\x52\x4F\x49\x44\x21", $this->_m_magic, $this->_io, "/seq/0");
            }
            switch ( (($this->headerVersion() < 3) || ($this->headerVersion() > 8)) ) {
                case true:
                    $this->_m_body = new \AndroidImg\BodyV0V1V2($this->_io, $this, $this->_root);
                    break;
                default:
                    $this->_m_body = new \AndroidImg\BodyV3V4($this->_io, $this, $this->_root);
                    break;
            }
        }
        protected $_m_headerVersion;
        public function headerVersion() {
            if ($this->_m_headerVersion !== null)
                return $this->_m_headerVersion;
            $_pos = $this->_io->pos();
            $this->_io->seek(40);
            $this->_m_headerVersion = $this->_io->readU4le();
            $_ = $this->_m_headerVersion;
            if (!( (($_ <= 4) || ($_ > 8)) )) {
                throw new \Kaitai\Struct\Error\ValidationExprError($this->_m_headerVersion, $this->_io, "/instances/header_version");
            }
            $this->_io->seek($_pos);
            return $this->_m_headerVersion;
        }
        protected $_m_magic;
        protected $_m_body;
        public function magic() { return $this->_m_magic; }
        public function body() { return $this->_m_body; }
    }
}

namespace AndroidImg {
    class BodyV0V1V2 extends \Kaitai\Struct\Struct {
        public function __construct(\Kaitai\Struct\Stream $_io, ?\AndroidImg $_parent = null, ?\AndroidImg $_root = null) {
            parent::__construct($_io, $_parent, $_root);
            $this->_read();
        }

        private function _read() {
            $this->_m_lenKernel = $this->_io->readU4le();
            $this->_m_kernelAddr = $this->_io->readU4le();
            $this->_m_lenRamdisk = $this->_io->readU4le();
            $this->_m_ramdiskAddr = $this->_io->readU4le();
            $this->_m_lenSecond = $this->_io->readU4le();
            $this->_m_secondAddr = $this->_io->readU4le();
            $this->_m_tagsAddr = $this->_io->readU4le();
            $this->_m_pageSize = $this->_io->readU4le();
            if (!( (($this->_m_pageSize == 2048) || ($this->_m_pageSize == 4096) || ($this->_m_pageSize == 8192) || ($this->_m_pageSize == 16384) || ($this->_m_pageSize == 32768) || ($this->_m_pageSize == 65536) || ($this->_m_pageSize == 131072)) )) {
                throw new \Kaitai\Struct\Error\ValidationNotAnyOfError($this->_m_pageSize, $this->_io, "/types/body_v0_v1_v2/seq/7");
            }
            $this->_m_headerVersion = $this->_io->readU4le();
            $this->_m_osVersion = new \AndroidImg\OsVersion($this->_io, $this, $this->_root);
            $this->_m_name = \Kaitai\Struct\Stream::bytesToStr(\Kaitai\Struct\Stream::bytesTerminate($this->_io->readBytes(16), 0, false), "ASCII");
            $this->_m_cmdline = \Kaitai\Struct\Stream::bytesToStr(\Kaitai\Struct\Stream::bytesTerminate($this->_io->readBytes(512), 0, false), "ASCII");
            $this->_m_id = $this->_io->readBytes(32);
            $this->_m_extraCmdline = \Kaitai\Struct\Stream::bytesTerminate($this->_io->readBytes(1024), 0, false);
            if ( (($this->headerVersion() == 1) || ($this->headerVersion() == 2)) ) {
                $this->_m_lenRecoveryDtbo = $this->_io->readU4le();
            }
            if ( (($this->headerVersion() == 1) || ($this->headerVersion() == 2)) ) {
                $this->_m_ofsRecoveryDtbo = $this->_io->readU8le();
            }
            if ( (($this->headerVersion() == 1) || ($this->headerVersion() == 2)) ) {
                $this->_m_lenHeader = $this->_io->readU4le();
            }
            if ($this->headerVersion() == 2) {
                $this->_m_lenDtb = $this->_io->readU4le();
            }
            if ($this->headerVersion() == 2) {
                $this->_m_dtbAddr = $this->_io->readU8le();
            }
            $this->_m_headerPadding = $this->_io->readBytes($this->pageSize() - $this->_io()->pos());
            $this->_m_kernelImg = new \AndroidImg\PaddedPart($this->lenKernel(), $this->pageSize(), $this->_io, $this, $this->_root);
            $this->_m_ramdiskImg = new \AndroidImg\PaddedPart($this->lenRamdisk(), $this->pageSize(), $this->_io, $this, $this->_root);
            $this->_m_secondImg = new \AndroidImg\PaddedPart($this->lenSecond(), $this->pageSize(), $this->_io, $this, $this->_root);
            if ($this->headerVersion() > 8) {
                $this->_m_dtImg = new \AndroidImg\PaddedPart($this->headerVersion(), $this->pageSize(), $this->_io, $this, $this->_root);
            }
            if ( (( (($this->headerVersion() == 1) || ($this->headerVersion() == 2)) ) && ($this->lenRecoveryDtbo() != 0)) ) {
                $this->_m_recoveryDtboOffsetCheck = $this->_io->readBytes(0);
                $_ = $this->_m_recoveryDtboOffsetCheck;
                if (!($this->_io()->pos() == $this->ofsRecoveryDtbo())) {
                    throw new \Kaitai\Struct\Error\ValidationExprError($this->_m_recoveryDtboOffsetCheck, $this->_io, "/types/body_v0_v1_v2/seq/24");
                }
            }
            if ( (($this->headerVersion() == 1) || ($this->headerVersion() == 2)) ) {
                $this->_m_recoveryDtboImg = new \AndroidImg\PaddedPart($this->lenRecoveryDtbo(), $this->pageSize(), $this->_io, $this, $this->_root);
            }
            if ($this->headerVersion() == 2) {
                $this->_m_dtbImg = new \AndroidImg\PaddedPart($this->lenDtb(), $this->pageSize(), $this->_io, $this, $this->_root);
            }
        }
        protected $_m_lenKernel;
        protected $_m_kernelAddr;
        protected $_m_lenRamdisk;
        protected $_m_ramdiskAddr;
        protected $_m_lenSecond;
        protected $_m_secondAddr;
        protected $_m_tagsAddr;
        protected $_m_pageSize;
        protected $_m_headerVersion;
        protected $_m_osVersion;
        protected $_m_name;
        protected $_m_cmdline;
        protected $_m_id;
        protected $_m_extraCmdline;
        protected $_m_lenRecoveryDtbo;
        protected $_m_ofsRecoveryDtbo;
        protected $_m_lenHeader;
        protected $_m_lenDtb;
        protected $_m_dtbAddr;
        protected $_m_headerPadding;
        protected $_m_kernelImg;
        protected $_m_ramdiskImg;
        protected $_m_secondImg;
        protected $_m_dtImg;
        protected $_m_recoveryDtboOffsetCheck;
        protected $_m_recoveryDtboImg;
        protected $_m_dtbImg;
        public function lenKernel() { return $this->_m_lenKernel; }
        public function kernelAddr() { return $this->_m_kernelAddr; }
        public function lenRamdisk() { return $this->_m_lenRamdisk; }
        public function ramdiskAddr() { return $this->_m_ramdiskAddr; }
        public function lenSecond() { return $this->_m_lenSecond; }
        public function secondAddr() { return $this->_m_secondAddr; }
        public function tagsAddr() { return $this->_m_tagsAddr; }

        /**
         * The header and each part start at a multiple of the page size, as
         * the [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#69)
         * says ("all entities are page_size aligned in flash").
         */
        public function pageSize() { return $this->_m_pageSize; }

        /**
         * Header version (0, 1 or 2). In the variant with a device tree image
         * (`dt_img`), this field contains the size of that image (`dt_size`)
         * instead. This Kaitai Struct implementation takes values above 8 as
         * such a size.
         */
        public function headerVersion() { return $this->_m_headerVersion; }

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
        public function osVersion() { return $this->_m_osVersion; }
        public function name() { return $this->_m_name; }
        public function cmdline() { return $this->_m_cmdline; }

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
        public function id() { return $this->_m_id; }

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
        public function extraCmdline() { return $this->_m_extraCmdline; }
        public function lenRecoveryDtbo() { return $this->_m_lenRecoveryDtbo; }
        public function ofsRecoveryDtbo() { return $this->_m_ofsRecoveryDtbo; }
        public function lenHeader() { return $this->_m_lenHeader; }
        public function lenDtb() { return $this->_m_lenDtb; }
        public function dtbAddr() { return $this->_m_dtbAddr; }
        public function headerPadding() { return $this->_m_headerPadding; }
        public function kernelImg() { return $this->_m_kernelImg; }
        public function ramdiskImg() { return $this->_m_ramdiskImg; }
        public function secondImg() { return $this->_m_secondImg; }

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
        public function dtImg() { return $this->_m_dtImg; }
        public function recoveryDtboOffsetCheck() { return $this->_m_recoveryDtboOffsetCheck; }

        /**
         * Recovery DTBO or ACPIO image: a device tree or ACPI overlay image.
         * Recovery images of non-A/B devices need it, as the
         * [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#157)
         * says. When such a device boots into recovery, the bootloader
         * [can load this overlay](https://source.android.com/docs/core/architecture/bootloader/recovery-images).
         */
        public function recoveryDtboImg() { return $this->_m_recoveryDtboImg; }
        public function dtbImg() { return $this->_m_dtbImg; }
    }
}

namespace AndroidImg {
    class BodyV3V4 extends \Kaitai\Struct\Struct {
        public function __construct(\Kaitai\Struct\Stream $_io, ?\AndroidImg $_parent = null, ?\AndroidImg $_root = null) {
            parent::__construct($_io, $_parent, $_root);
            $this->_read();
        }

        private function _read() {
            $this->_m__raw_header = $this->_io->readBytes(4096 - 8);
            $_io__raw_header = new \Kaitai\Struct\Stream($this->_m__raw_header);
            $this->_m_header = new \AndroidImg\HeaderV3V4($_io__raw_header, $this, $this->_root);
            $this->_m_kernelImg = new \AndroidImg\PaddedPart($this->header()->lenKernel(), 4096, $this->_io, $this, $this->_root);
            $this->_m_ramdiskImg = new \AndroidImg\PaddedPart($this->header()->lenRamdisk(), 4096, $this->_io, $this, $this->_root);
            if ($this->header()->headerVersion() > 3) {
                $this->_m_bootSignature = new \AndroidImg\PaddedPart($this->header()->lenSignature(), 4096, $this->_io, $this, $this->_root);
            }
        }
        protected $_m_header;
        protected $_m_kernelImg;
        protected $_m_ramdiskImg;
        protected $_m_bootSignature;
        protected $_m__raw_header;
        public function header() { return $this->_m_header; }
        public function kernelImg() { return $this->_m_kernelImg; }
        public function ramdiskImg() { return $this->_m_ramdiskImg; }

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
        public function bootSignature() { return $this->_m_bootSignature; }
        public function _raw_header() { return $this->_m__raw_header; }
    }
}

namespace AndroidImg {
    class HeaderV3V4 extends \Kaitai\Struct\Struct {
        public function __construct(\Kaitai\Struct\Stream $_io, ?\AndroidImg\BodyV3V4 $_parent = null, ?\AndroidImg $_root = null) {
            parent::__construct($_io, $_parent, $_root);
            $this->_read();
        }

        private function _read() {
            $this->_m_lenKernel = $this->_io->readU4le();
            $this->_m_lenRamdisk = $this->_io->readU4le();
            $this->_m_osVersion = new \AndroidImg\OsVersion($this->_io, $this, $this->_root);
            $this->_m_lenHeader = $this->_io->readU4le();
            $this->_m_reserved = $this->_io->readBytes(16);
            $this->_m_headerVersion = $this->_io->readU4le();
            $this->_m_cmdline = \Kaitai\Struct\Stream::bytesToStr(\Kaitai\Struct\Stream::bytesTerminate($this->_io->readBytes(1536), 0, false), "ASCII");
            if ($this->headerVersion() > 3) {
                $this->_m_lenSignature = $this->_io->readU4le();
            }
        }
        protected $_m_lenKernel;
        protected $_m_lenRamdisk;
        protected $_m_osVersion;
        protected $_m_lenHeader;
        protected $_m_reserved;
        protected $_m_headerVersion;
        protected $_m_cmdline;
        protected $_m_lenSignature;
        public function lenKernel() { return $this->_m_lenKernel; }
        public function lenRamdisk() { return $this->_m_lenRamdisk; }

        /**
         * OS version and security patch level, as in versions 0 to 2.
         * 
         * GKI boot images from Android 13 on set `os_version` to zero, as
         * [documented](https://source.android.com/docs/core/architecture/kernel/gki-android13-5_10-release-builds#boot-image-os-version-spl)
         * for GKI releases. Device builds store the OS version and the security
         * patch level in AVB properties instead.
         */
        public function osVersion() { return $this->_m_osVersion; }
        public function lenHeader() { return $this->_m_lenHeader; }
        public function reserved() { return $this->_m_reserved; }
        public function headerVersion() { return $this->_m_headerVersion; }
        public function cmdline() { return $this->_m_cmdline; }
        public function lenSignature() { return $this->_m_lenSignature; }
    }
}

namespace AndroidImg {
    class OsVersion extends \Kaitai\Struct\Struct {
        public function __construct(\Kaitai\Struct\Stream $_io, ?\Kaitai\Struct\Struct $_parent = null, ?\AndroidImg $_root = null) {
            parent::__construct($_io, $_parent, $_root);
            $this->_read();
        }

        private function _read() {
            $this->_m_version = $this->_io->readU4le();
        }
        protected $_m_major;
        public function major() {
            if ($this->_m_major !== null)
                return $this->_m_major;
            $this->_m_major = $this->version() >> 25 & 127;
            return $this->_m_major;
        }
        protected $_m_minor;
        public function minor() {
            if ($this->_m_minor !== null)
                return $this->_m_minor;
            $this->_m_minor = $this->version() >> 18 & 127;
            return $this->_m_minor;
        }
        protected $_m_month;
        public function month() {
            if ($this->_m_month !== null)
                return $this->_m_month;
            $this->_m_month = $this->version() & 15;
            return $this->_m_month;
        }
        protected $_m_patch;
        public function patch() {
            if ($this->_m_patch !== null)
                return $this->_m_patch;
            $this->_m_patch = $this->version() >> 11 & 127;
            return $this->_m_patch;
        }
        protected $_m_year;
        public function year() {
            if ($this->_m_year !== null)
                return $this->_m_year;
            $this->_m_year = ($this->version() >> 4 & 127) + 2000;
            return $this->_m_year;
        }
        protected $_m_version;
        public function version() { return $this->_m_version; }
    }
}

namespace AndroidImg {
    class PaddedPart extends \Kaitai\Struct\Struct {
        public function __construct(int $lenData, int $pageSize, \Kaitai\Struct\Stream $_io, ?\Kaitai\Struct\Struct $_parent = null, ?\AndroidImg $_root = null) {
            parent::__construct($_io, $_parent, $_root);
            $this->_m_lenData = $lenData;
            $this->_m_pageSize = $pageSize;
            $this->_read();
        }

        private function _read() {
            $this->_m_data = $this->_io->readBytes($this->lenData());
            $this->_m_padding = $this->_io->readBytes(\Kaitai\Struct\Stream::mod($this->pageSize() - \Kaitai\Struct\Stream::mod($this->lenData(), $this->pageSize()), $this->pageSize()));
        }
        protected $_m_data;
        protected $_m_padding;
        protected $_m_lenData;
        protected $_m_pageSize;
        public function data() { return $this->_m_data; }
        public function padding() { return $this->_m_padding; }
        public function lenData() { return $this->_m_lenData; }
        public function pageSize() { return $this->_m_pageSize; }
    }
}
