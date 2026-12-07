<?php
// This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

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
 */

namespace {
    class Dfu extends \Kaitai\Struct\Struct {
        public function __construct(\Kaitai\Struct\Stream $_io, ?\Kaitai\Struct\Struct $_parent = null, ?\Dfu $_root = null) {
            parent::__construct($_io, $_parent, $_root === null ? $this : $_root);
            $this->_read();
        }

        private function _read() {
            if ($this->isDfuse()) {
                $this->_m_dfuse = new \Dfu\Dfuse($this->_io, $this, $this->_root);
            }
            if (!($this->isDfuse())) {
                $this->_m_firmware = $this->_io->readBytes($this->_io()->size() - $this->lenSuffixAtEnd());
            }
            $this->_m_suffix = new \Dfu\Suffix($this->isDfuse(), $this->_io, $this, $this->_root);
        }
        protected $_m_bytesLookahead;
        public function bytesLookahead() {
            if ($this->_m_bytesLookahead !== null)
                return $this->_m_bytesLookahead;
            $_pos = $this->_io->pos();
            $this->_io->seek(0);
            $this->_m_bytesLookahead = $this->_io->readBytes(5);
            $this->_io->seek($_pos);
            return $this->_m_bytesLookahead;
        }
        protected $_m_isDfuse;
        public function isDfuse() {
            if ($this->_m_isDfuse !== null)
                return $this->_m_isDfuse;
            $this->_m_isDfuse = $this->bytesLookahead() == "\x44\x66\x75\x53\x65";
            return $this->_m_isDfuse;
        }
        protected $_m_lenSuffixAtEnd;

        /**
         * `<suffix>.len_suffix`, read from the end of a plain DFU file to find
         * where the firmware ends.
         */
        public function lenSuffixAtEnd() {
            if ($this->_m_lenSuffixAtEnd !== null)
                return $this->_m_lenSuffixAtEnd;
            if (!($this->isDfuse())) {
                $_pos = $this->_io->pos();
                $this->_io->seek($this->_io()->size() - 5);
                $this->_m_lenSuffixAtEnd = $this->_io->readU1();
                if (!($this->_m_lenSuffixAtEnd >= 16)) {
                    throw new \Kaitai\Struct\Error\ValidationLessThanError(16, $this->_m_lenSuffixAtEnd, $this->_io, "/instances/len_suffix_at_end");
                }
                if (!($this->_m_lenSuffixAtEnd <= $this->_io()->size())) {
                    throw new \Kaitai\Struct\Error\ValidationGreaterThanError($this->_io()->size(), $this->_m_lenSuffixAtEnd, $this->_io, "/instances/len_suffix_at_end");
                }
                $this->_io->seek($_pos);
            }
            return $this->_m_lenSuffixAtEnd;
        }
        protected $_m_dfuse;
        protected $_m_firmware;
        protected $_m_suffix;
        public function dfuse() { return $this->_m_dfuse; }

        /**
         * The firmware. dfu-util
         * [sends](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_load.c#l113)
         * everything before the suffix to the device. Some devices expect a
         * prefix of their own at the start of the firmware, e.g. TI Stellaris
         * and NXP LPC microcontrollers. dfu-util's `dfu-prefix` tool
         * [can add either of these prefixes](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_file.c#l381).
         * This Kaitai Struct implementation leaves such a prefix in `firmware`.
         */
        public function firmware() { return $this->_m_firmware; }
        public function suffix() { return $this->_m_suffix; }
    }
}

/**
 * The DfuSe prefix (`DFUPREFIX` in UM0391 and ST's code) and the
 * targets.
 */

namespace Dfu {
    class Dfuse extends \Kaitai\Struct\Struct {
        public function __construct(\Kaitai\Struct\Stream $_io, ?\Dfu $_parent = null, ?\Dfu $_root = null) {
            parent::__construct($_io, $_parent, $_root);
            $this->_read();
        }

        private function _read() {
            $this->_m_magic = $this->_io->readBytes(5);
            if (!($this->_m_magic == "\x44\x66\x75\x53\x65")) {
                throw new \Kaitai\Struct\Error\ValidationNotEqualError("\x44\x66\x75\x53\x65", $this->_m_magic, $this->_io, "/types/dfuse/seq/0");
            }
            $this->_m_version = $this->_io->readU1();
            if (!($this->_m_version == 1)) {
                throw new \Kaitai\Struct\Error\ValidationNotEqualError(1, $this->_m_version, $this->_io, "/types/dfuse/seq/1");
            }
            $this->_m_lenFile = $this->_io->readU4le();
            $this->_m_numTargets = $this->_io->readU1();
            $this->_m_targets = [];
            $n = $this->numTargets();
            for ($i = 0; $i < $n; $i++) {
                $this->_m_targets[] = new \Dfu\Target($this->_io, $this, $this->_root);
            }
            $this->_m__unnamed5 = $this->_io->readBytes(0);
            $_ = $this->_m__unnamed5;
            if (!( (($this->lenFile() == $this->_io()->pos()) || ($this->lenFile() == $this->_io()->pos() + 16)) )) {
                throw new \Kaitai\Struct\Error\ValidationExprError($this->_m__unnamed5, $this->_io, "/types/dfuse/seq/5");
            }
        }
        protected $_m_magic;
        protected $_m_version;
        protected $_m_lenFile;
        protected $_m_numTargets;
        protected $_m_targets;
        protected $_m__unnamed5;
        public function magic() { return $this->_m_magic; }
        public function version() { return $this->_m_version; }

        /**
         * Length of the file, either with or without the 16-byte suffix
         * (writers differ).
         */
        public function lenFile() { return $this->_m_lenFile; }
        public function numTargets() { return $this->_m_numTargets; }
        public function targets() { return $this->_m_targets; }
        public function _unnamed5() { return $this->_m__unnamed5; }
    }
}

namespace Dfu {
    class Element extends \Kaitai\Struct\Struct {
        public function __construct(\Kaitai\Struct\Stream $_io, ?\Dfu\Target $_parent = null, ?\Dfu $_root = null) {
            parent::__construct($_io, $_parent, $_root);
            $this->_read();
        }

        private function _read() {
            $this->_m_address = $this->_io->readU4le();
            $this->_m_lenData = $this->_io->readU4le();
            $this->_m_data = $this->_io->readBytes($this->lenData());
        }
        protected $_m_address;
        protected $_m_lenData;
        protected $_m_data;

        /**
         * Address on the device where `data` is written.
         */
        public function address() { return $this->_m_address; }
        public function lenData() { return $this->_m_lenData; }
        public function data() { return $this->_m_data; }
    }
}

namespace Dfu {
    class Suffix extends \Kaitai\Struct\Struct {
        public function __construct(bool $isDfuse, \Kaitai\Struct\Stream $_io, ?\Dfu $_parent = null, ?\Dfu $_root = null) {
            parent::__construct($_io, $_parent, $_root);
            $this->_m_isDfuse = $isDfuse;
            $this->_read();
        }

        private function _read() {
            if (!($this->isDfuse())) {
                $this->_m_extra = $this->_io->readBytes($this->_parent()->lenSuffixAtEnd() - 16);
            }
            $this->_m_firmwareVersion = $this->_io->readU2le();
            $this->_m_productId = $this->_io->readU2le();
            $this->_m_vendorId = $this->_io->readU2le();
            $this->_m_dfuVersion = $this->_io->readU2le();
            if (!($this->_m_dfuVersion == ($this->isDfuse() ? 282 : 256))) {
                throw new \Kaitai\Struct\Error\ValidationNotEqualError(($this->isDfuse() ? 282 : 256), $this->_m_dfuVersion, $this->_io, "/types/suffix/seq/4");
            }
            $this->_m_magic = $this->_io->readBytes(3);
            if (!($this->_m_magic == "\x55\x46\x44")) {
                throw new \Kaitai\Struct\Error\ValidationNotEqualError("\x55\x46\x44", $this->_m_magic, $this->_io, "/types/suffix/seq/5");
            }
            $this->_m_lenSuffix = $this->_io->readU1();
            if (!($this->_m_lenSuffix == ($this->isDfuse() ? 16 : $this->_parent()->lenSuffixAtEnd()))) {
                throw new \Kaitai\Struct\Error\ValidationNotEqualError(($this->isDfuse() ? 16 : $this->_parent()->lenSuffixAtEnd()), $this->_m_lenSuffix, $this->_io, "/types/suffix/seq/6");
            }
            $this->_m_crc32 = $this->_io->readU4le();
        }
        protected $_m_extra;
        protected $_m_firmwareVersion;
        protected $_m_productId;
        protected $_m_vendorId;
        protected $_m_dfuVersion;
        protected $_m_magic;
        protected $_m_lenSuffix;
        protected $_m_crc32;
        protected $_m_isDfuse;

        /**
         * Fields that vendors or later revisions of DFU add before the
         * standard fields of the suffix, as
         * [DFU 1.1](https://www.usb.org/sites/default/files/DFU_1.1.pdf#page=40)
         * allows. fwupd's test file
         * [`metadata.dfu`](https://github.com/fwupd/fwupd-test-firmware/blob/e4ed048a3d5bbd1f1df08702052277959cca7e80/ci-tests/plugins/dfu/tests/metadata.dfu)
         * has 13 bytes here.
         */
        public function extra() { return $this->_m_extra; }

        /**
         * Version of the firmware as a BCD number, or 0xFFFF if none is
         * given.
         */
        public function firmwareVersion() { return $this->_m_firmwareVersion; }

        /**
         * USB product ID of the device to be updated, or 0xFFFF for any
         * product of the vendor.
         */
        public function productId() { return $this->_m_productId; }

        /**
         * USB vendor ID of the device to be updated, or 0xFFFF for any
         * device. Vendor and product IDs are listed at
         * <http://www.linux-usb.org/usb.ids>.
         */
        public function vendorId() { return $this->_m_vendorId; }

        /**
         * Version of the DFU specification: 0x0100 in plain DFU files and
         * 0x011A in DfuSe files. dfu-util
         * [calls 0x011A](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfuse.c#l758)
         * "DfuSe file version 1.1a".
         */
        public function dfuVersion() { return $this->_m_dfuVersion; }
        public function magic() { return $this->_m_magic; }

        /**
         * Length of the suffix, from `extra` (if any) to `crc32`.
         */
        public function lenSuffix() { return $this->_m_lenSuffix; }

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
        public function crc32() { return $this->_m_crc32; }
        public function isDfuse() { return $this->_m_isDfuse; }
    }
}

/**
 * The target prefix (`TARGETPREFIX` in ST's code) and the elements.
 * UM0391 calls this a DFU image.
 */

namespace Dfu {
    class Target extends \Kaitai\Struct\Struct {
        public function __construct(\Kaitai\Struct\Stream $_io, ?\Dfu\Dfuse $_parent = null, ?\Dfu $_root = null) {
            parent::__construct($_io, $_parent, $_root);
            $this->_read();
        }

        private function _read() {
            $this->_m_magic = $this->_io->readBytes(6);
            if (!($this->_m_magic == "\x54\x61\x72\x67\x65\x74")) {
                throw new \Kaitai\Struct\Error\ValidationNotEqualError("\x54\x61\x72\x67\x65\x74", $this->_m_magic, $this->_io, "/types/target/seq/0");
            }
            $this->_m_altSetting = $this->_io->readU1();
            $this->_m_hasNameRaw = $this->_io->readU4le();
            if (!( (($this->_m_hasNameRaw == 0) || ($this->_m_hasNameRaw == 1)) )) {
                throw new \Kaitai\Struct\Error\ValidationNotAnyOfError($this->_m_hasNameRaw, $this->_io, "/types/target/seq/2");
            }
            if ($this->hasName()) {
                $this->_m_name = \Kaitai\Struct\Stream::bytesToStr(\Kaitai\Struct\Stream::bytesTerminate($this->_io->readBytes(255), 0, false), "ASCII");
            }
            if (!($this->hasName())) {
                $this->_m_unusedName = $this->_io->readBytes(255);
            }
            $this->_m_lenElements = $this->_io->readU4le();
            $this->_m_numElements = $this->_io->readU4le();
            if ($this->ofsElements() < 0) {
                $this->_m__unnamed7 = $this->_io->readBytes(0);
            }
            $this->_m_elements = [];
            $n = $this->numElements();
            for ($i = 0; $i < $n; $i++) {
                $this->_m_elements[] = new \Dfu\Element($this->_io, $this, $this->_root);
            }
            $this->_m__unnamed9 = $this->_io->readBytes(0);
            $_ = $this->_m__unnamed9;
            if (!($this->_io()->pos() - $this->ofsElements() == $this->lenElements())) {
                throw new \Kaitai\Struct\Error\ValidationExprError($this->_m__unnamed9, $this->_io, "/types/target/seq/9");
            }
        }
        protected $_m_hasName;
        public function hasName() {
            if ($this->_m_hasName !== null)
                return $this->_m_hasName;
            $this->_m_hasName = $this->hasNameRaw() != 0;
            return $this->_m_hasName;
        }
        protected $_m_ofsElements;
        public function ofsElements() {
            if ($this->_m_ofsElements !== null)
                return $this->_m_ofsElements;
            $this->_m_ofsElements = $this->_io()->pos();
            return $this->_m_ofsElements;
        }
        protected $_m_magic;
        protected $_m_altSetting;
        protected $_m_hasNameRaw;
        protected $_m_name;
        protected $_m_unusedName;
        protected $_m_lenElements;
        protected $_m_numElements;
        protected $_m__unnamed7;
        protected $_m_elements;
        protected $_m__unnamed9;
        public function magic() { return $this->_m_magic; }

        /**
         * Alternate setting of the device's DFU interface to use when writing
         * the target.
         */
        public function altSetting() { return $this->_m_altSetting; }
        public function hasNameRaw() { return $this->_m_hasNameRaw; }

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
        public function name() { return $this->_m_name; }

        /**
         * The name field of a target without a name. Readers ignore it.
         */
        public function unusedName() { return $this->_m_unusedName; }

        /**
         * Length of `elements` in bytes.
         */
        public function lenElements() { return $this->_m_lenElements; }
        public function numElements() { return $this->_m_numElements; }
        public function _unnamed7() { return $this->_m__unnamed7; }
        public function elements() { return $this->_m_elements; }
        public function _unnamed9() { return $this->_m__unnamed9; }
    }
}
