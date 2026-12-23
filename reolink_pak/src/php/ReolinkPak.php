<?php
// This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

/**
 * A **Reolink PAK** file is a firmware update for Reolink IP cameras, NVRs and
 * home hubs. It contains images of flash partitions, such as a boot loader, a
 * kernel and file systems. The section table says where each image is in the
 * file, and the partition table says where it goes on the device.
 * 
 * This Kaitai Struct implementation requires each non-empty section to have
 * the same name as the partition with the same index. For empty sections, it
 * doesn't compare the names, because in all known files they have no name,
 * while most of their partitions have one (such as `NOUSE`). As far as we
 * know, Reolink's updater checks the names too, but if they differ, it only
 * skips writing the partition instead of rejecting the file.
 * 
 * There are two variants, with 32-bit or 64-bit fields in the header and the
 * section table (see `is_64`). The partition table is the same in both. Files
 * of either variant start with `13 59 72 32` or `23 59 72 32` (see `magic`).
 * 
 * "Known files" in the `doc`s of this Kaitai Struct implementation are the 723
 * different PAK files examined for it in December 2026:
 * 
 * * 719 PAK files: all those that the links in
 *   [reolink-fw-archive 2026.11.04](https://github.com/AT0myks/reolink-fw-archive/blob/15eb44c3c9d6b904f0f83e6787a106096832a709/pak_info.json)
 *   lead to, except those available only after a login or on Google Drive,
 *   MediaFire or Dropbox,
 * * the 3 PAK files in
 *   [platima/reolink-firmwares](https://github.com/platima/reolink-firmwares/tree/6038642749f0d69edfb4dc02ab252421c497f298)
 *   that reolink-fw-archive doesn't list,
 * * the Swann NVR8-7400 firmware from
 *   [a discussion in reolink-fw-archive](https://github.com/AT0myks/reolink-fw-archive/discussions/17).
 * 
 * The links in reolink-fw-archive also lead to 112 `.paks` files, which have
 * a different format and aren't counted.
 * 
 * The statements in the `doc`s about known files can be checked with just the
 * size and the first 4 KiB of each file, which contain the header and both
 * tables. The Reolink model names in the `doc`s are as in `pak_info.json` of
 * reolink-fw-archive.
 * 
 * Some devices of the brand Swann use the same format.
 * [pakler](https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/README.md?plain=1#L3-L4)
 * is made for "`.pak` firmware files used by Swann and Reolink devices", and
 * the Swann NVR8-7400 firmware among the known files is a 32-bit PAK file.
 */

namespace {
    class ReolinkPak extends \Kaitai\Struct\Struct {
        public function __construct(\Kaitai\Struct\Stream $_io, ?\Kaitai\Struct\Struct $_parent = null, ?\ReolinkPak $_root = null) {
            parent::__construct($_io, $_parent, $_root === null ? $this : $_root);
            $this->_read();
        }

        private function _read() {
            $this->_m_magic = $this->_io->readBytes(4);
            if (!( (($this->_m_magic == "\x13\x59\x72\x32") || ($this->_m_magic == "\x23\x59\x72\x32")) )) {
                throw new \Kaitai\Struct\Error\ValidationNotAnyOfError($this->_m_magic, $this->_io, "/seq/0");
            }
            switch ($this->is64()) {
                case true:
                    $this->_m_header = new \ReolinkPak\Header64($this->_io, $this, $this->_root);
                    break;
                default:
                    $this->_m_header = new \ReolinkPak\Header32($this->_io, $this, $this->_root);
                    break;
            }
            $this->_m_sections = [];
            $n = $this->numSections();
            for ($i = 0; $i < $n; $i++) {
                $this->_m_sections[] = new \ReolinkPak\Section(($i != 0 ? $this->sections()[$i - 1]->ofsEnd() : $this->ofsSectionData()), $this->_io, $this, $this->_root);
            }
            $this->_m_partitions = [];
            $n = $this->numSections();
            for ($i = 0; $i < $n; $i++) {
                $this->_m_partitions[] = new \ReolinkPak\Partition($this->sections()[$i]->name(), $this->sections()[$i]->lenSection(), $this->_io, $this, $this->_root);
            }
            if ($this->is64()) {
                $this->_m_padding = $this->_io->readBytes($this->ofsSectionData() - $this->_io()->pos());
            }
        }
        protected $_m_headerCrc32;

        /**
         * The 4 bytes at offset 4 as an integer, read before `header` so that
         * `is_64` can tell 32-bit and 64-bit files apart. These bytes are
         * `<header32>.crc32` in 32-bit files and `<header64>.magic_high` in 64-bit
         * files.
         */
        public function headerCrc32() {
            if ($this->_m_headerCrc32 !== null)
                return $this->_m_headerCrc32;
            $_pos = $this->_io->pos();
            $this->_io->seek(4);
            $this->_m_headerCrc32 = $this->_io->readU4le();
            $this->_io->seek($_pos);
            return $this->_m_headerCrc32;
        }
        protected $_m_is64;

        /**
         * True for 64-bit files, recognized by the four zero bytes at offset 4
         * (`<header64>.magic_high`). In 32-bit files, these bytes are
         * `<header32>.crc32`, so a 32-bit file whose CRC is 0 would be taken for a
         * 64-bit file. The chance that the CRC of a file is 0 is about 1 in 4.3
         * billion (`2**32`).
         */
        public function is64() {
            if ($this->_m_is64 !== null)
                return $this->_m_is64;
            $this->_m_is64 = $this->headerCrc32() == 0;
            return $this->_m_is64;
        }
        protected $_m_isOfflineFw;

        /**
         * Whether the file starts with `23 59 72 32` instead of `13 59 72 32`.
         * 
         * Reolink's updater `update` takes an argument that its usage message calls
         * `offline_fw`. If this argument isn't 0, `update` accepts only files with
         * `23 59 72 32`, and otherwise only files with `13 59 72 32`. As far as we
         * know, `offline_fw` is 1 on devices whose firmware has the setting
         * `offline_product="1"` in its configuration file `dvr.xml`, and 0 on all
         * others.
         * 
         * Known files with `23 59 72 32` are for models such as "Duo Series P750",
         * which runs on the same hardware as "Reolink Duo 3 PoE" (whose files have
         * `13 59 72 32`). These are probably the models sold in brick-and-mortar
         * retail stores, hence "offline".
         */
        public function isOfflineFw() {
            if ($this->_m_isOfflineFw !== null)
                return $this->_m_isOfflineFw;
            $this->_m_isOfflineFw = $this->magic() == "\x23\x59\x72\x32";
            return $this->_m_isOfflineFw;
        }
        protected $_m_lenFile;

        /**
         * The expected file size, computed from the section table: the end of the
         * last non-empty section. All known files have exactly this size.
         * 
         * This Kaitai Struct implementation stops parsing after the tables (and
         * `padding`) and reads the data of each section (`<section>.section`)
         * lazily, i.e. only on demand. Without reading the data, you can use this
         * expected file size to check whether the file has been truncated, to
         * carve the file out of a larger one, etc.
         */
        public function lenFile() {
            if ($this->_m_lenFile !== null)
                return $this->_m_lenFile;
            $this->_m_lenFile = $this->sections()[count($this->sections()) - 1]->ofsEnd();
            return $this->_m_lenFile;
        }
        protected $_m_numSections;

        /**
         * The number of entries in each of the two tables, from 7 to 15 in known
         * files.
         * 
         * The number isn't stored in the file. As far as we know, Reolink's updater
         * on each device has it built in and always reads that many entries of each
         * table.
         * 
         * This Kaitai Struct implementation derives the number from the
         * `ofs_section` of the first section (`ofs_first_section`), so the first
         * section must start right after the tables (and `padding`). In all known
         * files, the first section starts there and isn't empty.
         */
        public function numSections() {
            if ($this->_m_numSections !== null)
                return $this->_m_numSections;
            $this->_m_numSections = intval(($this->ofsFirstSection() - $this->ofsSections()) / (($this->is64() ? 72 : 64) + 76));
            return $this->_m_numSections;
        }
        protected $_m_ofsFirstSection;

        /**
         * The `ofs_section` of the first entry in `sections`. In the entry, it
         * comes after `name` (32 bytes) and `version` (24 bytes).
         * 
         * There must be room for at least one entry of each table between `header`
         * and the first section. Otherwise, `num_sections` would be below 1, and
         * such data isn't a PAK file.
         */
        public function ofsFirstSection() {
            if ($this->_m_ofsFirstSection !== null)
                return $this->_m_ofsFirstSection;
            $_pos = $this->_io->pos();
            $this->_io->seek(($this->ofsSections() + 32) + 24);
            switch ($this->is64()) {
                case true:
                    $this->_m_ofsFirstSection = $this->_io->readU8le();
                    break;
                default:
                    $this->_m_ofsFirstSection = $this->_io->readU4le();
                    break;
            }
            if (!($this->_m_ofsFirstSection >= ($this->ofsSections() + ($this->is64() ? 72 : 64)) + 76)) {
                throw new \Kaitai\Struct\Error\ValidationLessThanError(($this->ofsSections() + ($this->is64() ? 72 : 64)) + 76, $this->_m_ofsFirstSection, $this->_io, "/instances/ofs_first_section");
            }
            $this->_io->seek($_pos);
            return $this->_m_ofsFirstSection;
        }
        protected $_m_ofsSectionData;

        /**
         * The offset where the first non-empty section must start, right after the
         * tables and `padding`.
         */
        public function ofsSectionData() {
            if ($this->_m_ofsSectionData !== null)
                return $this->_m_ofsSectionData;
            $this->_m_ofsSectionData = ($this->ofsSections() + ($this->is64() ? (72 + 76) * $this->numSections() + 4 * \Kaitai\Struct\Stream::mod($this->numSections(), 2) : (64 + 76) * $this->numSections()));
            return $this->_m_ofsSectionData;
        }
        protected $_m_ofsSections;

        /**
         * The offset where the section table (`sections`) starts, after `magic`
         * and `header`.
         */
        public function ofsSections() {
            if ($this->_m_ofsSections !== null)
                return $this->_m_ofsSections;
            $this->_m_ofsSections = 4 + ($this->is64() ? 20 : 8);
            return $this->_m_ofsSections;
        }
        protected $_m_magic;
        protected $_m_header;
        protected $_m_sections;
        protected $_m_partitions;
        protected $_m_padding;

        /**
         * Most known files start with `13 59 72 32`. Files with `23 59 72 32` have
         * the same layout. Reolink's updater accepts only one of the two, depending
         * on one of its arguments (see `is_offline_fw`).
         */
        public function magic() { return $this->_m_magic; }
        public function header() { return $this->_m_header; }
        public function sections() { return $this->_m_sections; }
        public function partitions() { return $this->_m_partitions; }

        /**
         * In 64-bit files, padding to an offset that is a multiple of 8: 4 bytes if
         * the number of sections is odd, otherwise none. Its bytes are zero in all
         * known files.
         */
        public function padding() { return $this->_m_padding; }
    }
}

namespace ReolinkPak {
    class Header32 extends \Kaitai\Struct\Struct {
        public function __construct(\Kaitai\Struct\Stream $_io, ?\ReolinkPak $_parent = null, ?\ReolinkPak $_root = null) {
            parent::__construct($_io, $_parent, $_root);
            $this->_read();
        }

        private function _read() {
            $this->_m_crc32 = $this->_io->readU4le();
            $this->_m_type = $this->_io->readU1();
            $this->_m_boardType = $this->_io->readU1();
            $this->_m_reserved = $this->_io->readBytes(2);
        }
        protected $_m_crc32;
        protected $_m_type;
        protected $_m_boardType;
        protected $_m_reserved;

        /**
         * A CRC-32 like zlib's, but with the initial value 0 and no final XOR.
         * In Python, it's `zlib.crc32(data, 0xffffffff) ^ 0xffffffff`, because
         * `zlib.crc32` inverts both its `value` argument and its result. In
         * this expression, `data` consists of, in this order:
         * 
         * 1. the bytes from `ofs_section_data` to the end of the file (to
         *    `len_file` in all known files),
         * 2. the bytes `02 00 00 00` in place of `type`, `board_type` and
         *    `reserved`,
         * 3. the section table, from the start of `sections` to the start of
         *    `partitions`.
         * 
         * It doesn't cover `magic`, `crc32`, the stored values of `type`,
         * `board_type` and `reserved`, or the partition table.
         * 
         * Instead of `02 00 00 00`,
         * [the unpacker in hn/reolink-camera](https://github.com/hn/reolink-camera/blob/c21a26aed2b1544a55d214be4417a640ef8116f9/unpack-novatek-firmware.pl#L115-L126)
         * hashes the stored `type` and `reserved`, with a zero byte in place of
         * `board_type`. This gives the same CRC, because `type` is 2 and
         * `reserved` is zero in all known files.
         */
        public function crc32() { return $this->_m_crc32; }

        /**
         * Its value is 2 in all known files. As far as we know, Reolink's
         * updater doesn't check it.
         */
        public function type() { return $this->_m_type; }

        /**
         * The board type of the devices that the file is for. As far as we
         * know, Reolink's updater rejects the file unless this is 1 or the
         * device's board type, which is built into the updater. No known file
         * has the value 1.
         * 
         * This number isn't the `board_type` in `pak_info.json` of
         * reolink-fw-archive, a string such as `IPC_51516M5M`. The two don't
         * correspond one to one: files with different strings there can have
         * the same number here, and files with the same string there can have
         * different numbers here.
         */
        public function boardType() { return $this->_m_boardType; }

        /**
         * These bytes are zero in all known files. As far as we know,
         * Reolink's updater doesn't check them.
         */
        public function reserved() { return $this->_m_reserved; }
    }
}

namespace ReolinkPak {
    class Header64 extends \Kaitai\Struct\Struct {
        public function __construct(\Kaitai\Struct\Stream $_io, ?\ReolinkPak $_parent = null, ?\ReolinkPak $_root = null) {
            parent::__construct($_io, $_parent, $_root);
            $this->_read();
        }

        private function _read() {
            $this->_m_magicHigh = $this->_io->readBytes(4);
            if (!($this->_m_magicHigh == "\x00\x00\x00\x00")) {
                throw new \Kaitai\Struct\Error\ValidationNotEqualError("\x00\x00\x00\x00", $this->_m_magicHigh, $this->_io, "/types/header64/seq/0");
            }
            $this->_m_crc32 = $this->_io->readU4le();
            $this->_m_crc32High = $this->_io->readBytes(4);
            if (!($this->_m_crc32High == "\x00\x00\x00\x00")) {
                throw new \Kaitai\Struct\Error\ValidationNotEqualError("\x00\x00\x00\x00", $this->_m_crc32High, $this->_io, "/types/header64/seq/2");
            }
            $this->_m_type = $this->_io->readU1();
            $this->_m_boardType = $this->_io->readU1();
            $this->_m_reserved = $this->_io->readBytes(6);
        }
        protected $_m_magicHigh;
        protected $_m_crc32;
        protected $_m_crc32High;
        protected $_m_type;
        protected $_m_boardType;
        protected $_m_reserved;

        /**
         * Four zero bytes, by which the value instance `is_64` recognizes
         * 64-bit files.
         * [pakler](https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/pakler/structure.py#L60-L65)
         * reads `magic` and these four bytes as the low and high halves of one
         * 64-bit little-endian magic.
         */
        public function magicHigh() { return $this->_m_magicHigh; }

        /**
         * Like `<header32>.crc32`, except that `type`, `board_type` and
         * `reserved` together have 8 bytes here, so the CRC is computed with
         * the 8 bytes `02 00 00 00 00 00 00 00` in their place. It doesn't
         * cover `magic_high`, `crc32_high` or `padding` either.
         * 
         * [pakler](https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/pakler/__init__.py#L115-L116)
         * hashes `02 00 00 00` instead of `02 00 00 00 00 00 00 00`, so the
         * CRC that it computes for a 64-bit file doesn't match `crc32`.
         */
        public function crc32() { return $this->_m_crc32; }

        /**
         * The upper half of the 8-byte CRC field, after `crc32`. As far as we
         * know, Reolink's updater compares all 8 bytes with the 32-bit CRC, so
         * these four bytes must be zero, as they are in all known files.
         */
        public function crc32High() { return $this->_m_crc32High; }

        /**
         * Like `<header32>.type`.
         */
        public function type() { return $this->_m_type; }

        /**
         * Like `<header32>.board_type`.
         */
        public function boardType() { return $this->_m_boardType; }

        /**
         * Like `<header32>.reserved`.
         */
        public function reserved() { return $this->_m_reserved; }
    }
}

namespace ReolinkPak {
    class Partition extends \Kaitai\Struct\Struct {
        public function __construct(string $sectionName, int $lenSection, \Kaitai\Struct\Stream $_io, ?\ReolinkPak $_parent = null, ?\ReolinkPak $_root = null) {
            parent::__construct($_io, $_parent, $_root);
            $this->_m_sectionName = $sectionName;
            $this->_m_lenSection = $lenSection;
            $this->_read();
        }

        private function _read() {
            $this->_m_name = \Kaitai\Struct\Stream::bytesToStr(\Kaitai\Struct\Stream::bytesTerminate($this->_io->readBytes(32), 0, false), "ASCII");
            $_ = $this->_m_name;
            if (!( (($this->lenSection() == 0) || ($_ == $this->sectionName())) )) {
                throw new \Kaitai\Struct\Error\ValidationExprError($this->_m_name, $this->_io, "/types/partition/seq/0");
            }
            $this->_m_ofsPartition = $this->_io->readU4le();
            $this->_m_mtd = \Kaitai\Struct\Stream::bytesToStr(\Kaitai\Struct\Stream::bytesTerminate($this->_io->readBytes(32), 0, false), "ASCII");
            $this->_m_startAddress = $this->_io->readU4le();
            $this->_m_lenPartition = $this->_io->readU4le();
        }
        protected $_m_name;
        protected $_m_ofsPartition;
        protected $_m_mtd;
        protected $_m_startAddress;
        protected $_m_lenPartition;
        protected $_m_sectionName;
        protected $_m_lenSection;
        public function name() { return $this->_m_name; }

        /**
         * An offset on the device, equal to `start_address` in all known files
         * except 15. In these, `ofs_partition` and `start_address` differ only
         * for the partition `para`, whose section is empty. As far as we know,
         * Reolink's updater writes the data at `start_address` and only prints
         * `ofs_partition`.
         */
        public function ofsPartition() { return $this->_m_ofsPartition; }

        /**
         * The path of an MTD device, such as `/dev/mtd12`, or an empty string.
         * As far as we know, Reolink's updater falls back to this device if its
         * own search finds no MTD device (see `start_address`).
         */
        public function mtd() { return $this->_m_mtd; }

        /**
         * As far as we know, Reolink's updater writes the data of the section
         * with the same index as this partition at this offset in the largest
         * MTD device that it finds. If it finds none, it uses the MTD device
         * `mtd`.
         * 
         * The partition `ptzmcu` is an exception: as far as we know, the
         * updater doesn't write its section, but waits for another program to
         * update the microcontroller of the pan-tilt-zoom (PTZ) unit. In all
         * 422 known files with a partition `ptzmcu`, its `start_address` is
         * 0xFFFFFFFF, including the 42 where its section isn't empty.
         */
        public function startAddress() { return $this->_m_startAddress; }
        public function lenPartition() { return $this->_m_lenPartition; }
        public function sectionName() { return $this->_m_sectionName; }
        public function lenSection() { return $this->_m_lenSection; }
    }
}

namespace ReolinkPak {
    class Section extends \Kaitai\Struct\Struct {
        public function __construct(int $prevOfsEnd, \Kaitai\Struct\Stream $_io, ?\ReolinkPak $_parent = null, ?\ReolinkPak $_root = null) {
            parent::__construct($_io, $_parent, $_root);
            $this->_m_prevOfsEnd = $prevOfsEnd;
            $this->_read();
        }

        private function _read() {
            $this->_m_name = \Kaitai\Struct\Stream::bytesToStr(\Kaitai\Struct\Stream::bytesTerminate($this->_io->readBytes(32), 0, false), "ASCII");
            $this->_m_version = \Kaitai\Struct\Stream::bytesToStr(\Kaitai\Struct\Stream::bytesTerminate($this->_io->readBytes(24), 0, false), "ASCII");
            switch ($this->_root()->is64()) {
                case true:
                    $this->_m_ofsSection = $this->_io->readU8le();
                    break;
                default:
                    $this->_m_ofsSection = $this->_io->readU4le();
                    break;
            }
            if (!( (($this->_m_ofsSection == $this->prevOfsEnd()) || ($this->_m_ofsSection == 0)) )) {
                throw new \Kaitai\Struct\Error\ValidationNotAnyOfError($this->_m_ofsSection, $this->_io, "/types/section/seq/2");
            }
            switch ($this->_root()->is64()) {
                case true:
                    $this->_m_lenSection = $this->_io->readU8le();
                    break;
                default:
                    $this->_m_lenSection = $this->_io->readU4le();
                    break;
            }
            $_ = $this->_m_lenSection;
            if (!( (($_ == 0) || ($this->ofsSection() != 0)) )) {
                throw new \Kaitai\Struct\Error\ValidationExprError($this->_m_lenSection, $this->_io, "/types/section/seq/3");
            }
        }
        protected $_m_ofsEnd;

        /**
         * The offset where the next non-empty section must start: the end of
         * this section, or `prev_ofs_end` if this section is empty.
         */
        public function ofsEnd() {
            if ($this->_m_ofsEnd !== null)
                return $this->_m_ofsEnd;
            $this->_m_ofsEnd = ($this->lenSection() != 0 ? ($this->ofsSection() + $this->lenSection()) : $this->prevOfsEnd());
            return $this->_m_ofsEnd;
        }
        protected $_m_section;

        /**
         * The data of the section, for the partition with the same index.
         */
        public function section() {
            if ($this->_m_section !== null)
                return $this->_m_section;
            $io = $this->_root()->_io();
            $_pos = $io->pos();
            $io->seek($this->ofsSection());
            $this->_m_section = $io->readBytes($this->lenSection());
            $io->seek($_pos);
            return $this->_m_section;
        }
        protected $_m_name;
        protected $_m_version;
        protected $_m_ofsSection;
        protected $_m_lenSection;
        protected $_m_prevOfsEnd;
        public function name() { return $this->_m_name; }

        /**
         * In known files, it's an empty string in empty sections and
         * `v1.0.0.1` or `v1.0.0.0` in most others, so it isn't the version of
         * the firmware. Most of the exceptions, such as `v1.0.0.30`, are in
         * sections of the partition `ptzmcu`.
         */
        public function version() { return $this->_m_version; }

        /**
         * A non-empty section must start where the previous non-empty section
         * ends. The first non-empty section must start at `ofs_section_data`,
         * right after the tables and `padding`. An empty section must have
         * either the `ofs_section` that a non-empty section in its place would
         * have, or 0. Both occur in known files, but never in the same file.
         * The first section can't have the offset 0 even if it is empty (see
         * `ofs_first_section`).
         * 
         * [pakler](https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/pakler/__init__.py#L125-L127)
         * reads each section from its `ofs_section` without such checks, so it
         * would accept files with gaps between sections, overlapping sections or
         * sections in another order, but no such file is known.
         */
        public function ofsSection() { return $this->_m_ofsSection; }

        /**
         * A section with `len_section` 0 is empty. A non-empty section can't
         * start at offset 0, where `magic` is.
         */
        public function lenSection() { return $this->_m_lenSection; }
        public function prevOfsEnd() { return $this->_m_prevOfsEnd; }
    }
}
