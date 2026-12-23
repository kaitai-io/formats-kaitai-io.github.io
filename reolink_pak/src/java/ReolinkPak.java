// This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

import io.kaitai.struct.ByteBufferKaitaiStream;
import io.kaitai.struct.KaitaiStruct;
import io.kaitai.struct.KaitaiStream;
import java.io.IOException;
import java.util.Arrays;
import java.util.ArrayList;
import java.nio.charset.StandardCharsets;
import java.util.List;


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
 * @see <a href="https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/pakler/structure.py#L37-L146">Source</a>
 */
public class ReolinkPak extends KaitaiStruct {
    public static ReolinkPak fromFile(String fileName) throws IOException {
        return new ReolinkPak(new ByteBufferKaitaiStream(fileName));
    }

    public ReolinkPak(KaitaiStream _io) {
        this(_io, null, null);
    }

    public ReolinkPak(KaitaiStream _io, KaitaiStruct _parent) {
        this(_io, _parent, null);
    }

    public ReolinkPak(KaitaiStream _io, KaitaiStruct _parent, ReolinkPak _root) {
        super(_io);
        this._parent = _parent;
        this._root = _root == null ? this : _root;
        _read();
    }
    private void _read() {
        this.magic = this._io.readBytes(4);
        if (!( ((Arrays.equals(this.magic, new byte[] { 19, 89, 114, 50 })) || (Arrays.equals(this.magic, new byte[] { 35, 89, 114, 50 }))) )) {
            throw new KaitaiStream.ValidationNotAnyOfError(this.magic, this._io, "/seq/0");
        }
        {
            boolean on = is64();
            if (on == true) {
                this.header = new Header64(this._io, this, _root);
            }
            else {
                this.header = new Header32(this._io, this, _root);
            }
        }
        this.sections = new ArrayList<Section>();
        for (int i = 0; i < numSections(); i++) {
            this.sections.add(new Section(this._io, this, _root, (i != 0 ? sections().get(((Number) (i - 1)).intValue()).ofsEnd() : ofsSectionData())));
        }
        this.partitions = new ArrayList<Partition>();
        for (int i = 0; i < numSections(); i++) {
            this.partitions.add(new Partition(this._io, this, _root, sections().get(((Number) (i)).intValue()).name(), sections().get(((Number) (i)).intValue()).lenSection()));
        }
        if (is64()) {
            this.padding = this._io.readBytes(ofsSectionData() - _io().pos());
        }
    }

    public void _fetchInstances() {
        {
            boolean on = is64();
            if (on == true) {
                ((Header64) (this.header))._fetchInstances();
            }
            else {
                ((Header32) (this.header))._fetchInstances();
            }
        }
        for (int i = 0; i < this.sections.size(); i++) {
            this.sections.get(((Number) (i)).intValue())._fetchInstances();
        }
        for (int i = 0; i < this.partitions.size(); i++) {
            this.partitions.get(((Number) (i)).intValue())._fetchInstances();
        }
        if (is64()) {
        }
        headerCrc32();
        if (this.headerCrc32 != null) {
        }
        ofsFirstSection();
        if (this.ofsFirstSection != null) {
            {
                boolean on = is64();
                if (on == true) {
                }
                else {
                }
            }
        }
    }
    public static class Header32 extends KaitaiStruct {
        public static Header32 fromFile(String fileName) throws IOException {
            return new Header32(new ByteBufferKaitaiStream(fileName));
        }

        public Header32(KaitaiStream _io) {
            this(_io, null, null);
        }

        public Header32(KaitaiStream _io, ReolinkPak _parent) {
            this(_io, _parent, null);
        }

        public Header32(KaitaiStream _io, ReolinkPak _parent, ReolinkPak _root) {
            super(_io);
            this._parent = _parent;
            this._root = _root;
            _read();
        }
        private void _read() {
            this.crc32 = this._io.readU4le();
            this.type = this._io.readU1();
            this.boardType = this._io.readU1();
            this.reserved = this._io.readBytes(2);
        }

        public void _fetchInstances() {
        }
        private long crc32;
        private int type;
        private int boardType;
        private byte[] reserved;
        private ReolinkPak _root;
        private ReolinkPak _parent;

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
        public long crc32() { return crc32; }

        /**
         * Its value is 2 in all known files. As far as we know, Reolink's
         * updater doesn't check it.
         */
        public int type() { return type; }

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
        public int boardType() { return boardType; }

        /**
         * These bytes are zero in all known files. As far as we know,
         * Reolink's updater doesn't check them.
         */
        public byte[] reserved() { return reserved; }
        public ReolinkPak _root() { return _root; }
        public ReolinkPak _parent() { return _parent; }
    }
    public static class Header64 extends KaitaiStruct {
        public static Header64 fromFile(String fileName) throws IOException {
            return new Header64(new ByteBufferKaitaiStream(fileName));
        }

        public Header64(KaitaiStream _io) {
            this(_io, null, null);
        }

        public Header64(KaitaiStream _io, ReolinkPak _parent) {
            this(_io, _parent, null);
        }

        public Header64(KaitaiStream _io, ReolinkPak _parent, ReolinkPak _root) {
            super(_io);
            this._parent = _parent;
            this._root = _root;
            _read();
        }
        private void _read() {
            this.magicHigh = this._io.readBytes(4);
            if (!(Arrays.equals(this.magicHigh, new byte[] { 0, 0, 0, 0 }))) {
                throw new KaitaiStream.ValidationNotEqualError(new byte[] { 0, 0, 0, 0 }, this.magicHigh, this._io, "/types/header64/seq/0");
            }
            this.crc32 = this._io.readU4le();
            this.crc32High = this._io.readBytes(4);
            if (!(Arrays.equals(this.crc32High, new byte[] { 0, 0, 0, 0 }))) {
                throw new KaitaiStream.ValidationNotEqualError(new byte[] { 0, 0, 0, 0 }, this.crc32High, this._io, "/types/header64/seq/2");
            }
            this.type = this._io.readU1();
            this.boardType = this._io.readU1();
            this.reserved = this._io.readBytes(6);
        }

        public void _fetchInstances() {
        }
        private byte[] magicHigh;
        private long crc32;
        private byte[] crc32High;
        private int type;
        private int boardType;
        private byte[] reserved;
        private ReolinkPak _root;
        private ReolinkPak _parent;

        /**
         * Four zero bytes, by which the value instance `is_64` recognizes
         * 64-bit files.
         * [pakler](https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/pakler/structure.py#L60-L65)
         * reads `magic` and these four bytes as the low and high halves of one
         * 64-bit little-endian magic.
         */
        public byte[] magicHigh() { return magicHigh; }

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
        public long crc32() { return crc32; }

        /**
         * The upper half of the 8-byte CRC field, after `crc32`. As far as we
         * know, Reolink's updater compares all 8 bytes with the 32-bit CRC, so
         * these four bytes must be zero, as they are in all known files.
         */
        public byte[] crc32High() { return crc32High; }

        /**
         * Like `<header32>.type`.
         */
        public int type() { return type; }

        /**
         * Like `<header32>.board_type`.
         */
        public int boardType() { return boardType; }

        /**
         * Like `<header32>.reserved`.
         */
        public byte[] reserved() { return reserved; }
        public ReolinkPak _root() { return _root; }
        public ReolinkPak _parent() { return _parent; }
    }
    public static class Partition extends KaitaiStruct {

        public Partition(KaitaiStream _io, String sectionName, long lenSection) {
            this(_io, null, null, sectionName, lenSection);
        }

        public Partition(KaitaiStream _io, ReolinkPak _parent, String sectionName, long lenSection) {
            this(_io, _parent, null, sectionName, lenSection);
        }

        public Partition(KaitaiStream _io, ReolinkPak _parent, ReolinkPak _root, String sectionName, long lenSection) {
            super(_io);
            this._parent = _parent;
            this._root = _root;
            this.sectionName = sectionName;
            this.lenSection = lenSection;
            _read();
        }
        private void _read() {
            this.name = new String(KaitaiStream.bytesTerminate(this._io.readBytes(32), (byte) 0, false), StandardCharsets.US_ASCII);
            {
                String _it = this.name;
                if (!( ((lenSection() == 0) || (_it.equals(sectionName()))) )) {
                    throw new KaitaiStream.ValidationExprError(this.name, this._io, "/types/partition/seq/0");
                }
            }
            this.ofsPartition = this._io.readU4le();
            this.mtd = new String(KaitaiStream.bytesTerminate(this._io.readBytes(32), (byte) 0, false), StandardCharsets.US_ASCII);
            this.startAddress = this._io.readU4le();
            this.lenPartition = this._io.readU4le();
        }

        public void _fetchInstances() {
        }
        private String name;
        private long ofsPartition;
        private String mtd;
        private long startAddress;
        private long lenPartition;
        private String sectionName;
        private long lenSection;
        private ReolinkPak _root;
        private ReolinkPak _parent;
        public String name() { return name; }

        /**
         * An offset on the device, equal to `start_address` in all known files
         * except 15. In these, `ofs_partition` and `start_address` differ only
         * for the partition `para`, whose section is empty. As far as we know,
         * Reolink's updater writes the data at `start_address` and only prints
         * `ofs_partition`.
         */
        public long ofsPartition() { return ofsPartition; }

        /**
         * The path of an MTD device, such as `/dev/mtd12`, or an empty string.
         * As far as we know, Reolink's updater falls back to this device if its
         * own search finds no MTD device (see `start_address`).
         */
        public String mtd() { return mtd; }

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
        public long startAddress() { return startAddress; }
        public long lenPartition() { return lenPartition; }
        public String sectionName() { return sectionName; }
        public long lenSection() { return lenSection; }
        public ReolinkPak _root() { return _root; }
        public ReolinkPak _parent() { return _parent; }
    }
    public static class Section extends KaitaiStruct {

        public Section(KaitaiStream _io, long prevOfsEnd) {
            this(_io, null, null, prevOfsEnd);
        }

        public Section(KaitaiStream _io, ReolinkPak _parent, long prevOfsEnd) {
            this(_io, _parent, null, prevOfsEnd);
        }

        public Section(KaitaiStream _io, ReolinkPak _parent, ReolinkPak _root, long prevOfsEnd) {
            super(_io);
            this._parent = _parent;
            this._root = _root;
            this.prevOfsEnd = prevOfsEnd;
            _read();
        }
        private void _read() {
            this.name = new String(KaitaiStream.bytesTerminate(this._io.readBytes(32), (byte) 0, false), StandardCharsets.US_ASCII);
            this.version = new String(KaitaiStream.bytesTerminate(this._io.readBytes(24), (byte) 0, false), StandardCharsets.US_ASCII);
            {
                boolean on = _root().is64();
                if (on == true) {
                    this.ofsSection = this._io.readU8le();
                }
                else {
                    this.ofsSection = ((Number) (this._io.readU4le())).longValue();
                }
            }
            if (!( ((this.ofsSection == prevOfsEnd()) || (this.ofsSection == 0)) )) {
                throw new KaitaiStream.ValidationNotAnyOfError(this.ofsSection, this._io, "/types/section/seq/2");
            }
            {
                boolean on = _root().is64();
                if (on == true) {
                    this.lenSection = this._io.readU8le();
                }
                else {
                    this.lenSection = ((Number) (this._io.readU4le())).longValue();
                }
            }
            {
                long _it = this.lenSection;
                if (!( ((_it == 0) || (ofsSection() != 0)) )) {
                    throw new KaitaiStream.ValidationExprError(this.lenSection, this._io, "/types/section/seq/3");
                }
            }
        }

        public void _fetchInstances() {
            {
                boolean on = _root().is64();
                if (on == true) {
                }
                else {
                }
            }
            {
                boolean on = _root().is64();
                if (on == true) {
                }
                else {
                }
            }
            section();
            if (this.section != null) {
            }
        }
        private Long ofsEnd;

        /**
         * The offset where the next non-empty section must start: the end of
         * this section, or `prev_ofs_end` if this section is empty.
         */
        public Long ofsEnd() {
            if (this.ofsEnd != null)
                return this.ofsEnd;
            this.ofsEnd = ((Number) ((lenSection() != 0 ? ((Number) (ofsSection() + lenSection())).longValue() : prevOfsEnd()))).longValue();
            return this.ofsEnd;
        }
        private byte[] section;

        /**
         * The data of the section, for the partition with the same index.
         */
        public byte[] section() {
            if (this.section != null)
                return this.section;
            KaitaiStream io = _root()._io();
            long _pos = io.pos();
            io.seek(ofsSection());
            this.section = io.readBytes(lenSection());
            io.seek(_pos);
            return this.section;
        }
        private String name;
        private String version;
        private long ofsSection;
        private long lenSection;
        private long prevOfsEnd;
        private ReolinkPak _root;
        private ReolinkPak _parent;
        public String name() { return name; }

        /**
         * In known files, it's an empty string in empty sections and
         * `v1.0.0.1` or `v1.0.0.0` in most others, so it isn't the version of
         * the firmware. Most of the exceptions, such as `v1.0.0.30`, are in
         * sections of the partition `ptzmcu`.
         */
        public String version() { return version; }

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
        public long ofsSection() { return ofsSection; }

        /**
         * A section with `len_section` 0 is empty. A non-empty section can't
         * start at offset 0, where `magic` is.
         */
        public long lenSection() { return lenSection; }
        public long prevOfsEnd() { return prevOfsEnd; }
        public ReolinkPak _root() { return _root; }
        public ReolinkPak _parent() { return _parent; }
    }
    private Long headerCrc32;

    /**
     * The 4 bytes at offset 4 as an integer, read before `header` so that
     * `is_64` can tell 32-bit and 64-bit files apart. These bytes are
     * `<header32>.crc32` in 32-bit files and `<header64>.magic_high` in 64-bit
     * files.
     */
    public Long headerCrc32() {
        if (this.headerCrc32 != null)
            return this.headerCrc32;
        long _pos = this._io.pos();
        this._io.seek(4);
        this.headerCrc32 = this._io.readU4le();
        this._io.seek(_pos);
        return this.headerCrc32;
    }
    private Boolean is64;

    /**
     * True for 64-bit files, recognized by the four zero bytes at offset 4
     * (`<header64>.magic_high`). In 32-bit files, these bytes are
     * `<header32>.crc32`, so a 32-bit file whose CRC is 0 would be taken for a
     * 64-bit file. The chance that the CRC of a file is 0 is about 1 in 4.3
     * billion (`2**32`).
     */
    public Boolean is64() {
        if (this.is64 != null)
            return this.is64;
        this.is64 = headerCrc32() == 0;
        return this.is64;
    }
    private Boolean isOfflineFw;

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
    public Boolean isOfflineFw() {
        if (this.isOfflineFw != null)
            return this.isOfflineFw;
        this.isOfflineFw = Arrays.equals(magic(), new byte[] { 35, 89, 114, 50 });
        return this.isOfflineFw;
    }
    private Long lenFile;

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
    public Long lenFile() {
        if (this.lenFile != null)
            return this.lenFile;
        this.lenFile = ((Number) (sections().get(sections().size() - 1).ofsEnd())).longValue();
        return this.lenFile;
    }
    private Long numSections;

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
    public Long numSections() {
        if (this.numSections != null)
            return this.numSections;
        this.numSections = ((Number) (((Number) ((ofsFirstSection() - ofsSections()) / ((is64() ? 72 : 64) + 76))).longValue())).longValue();
        return this.numSections;
    }
    private Long ofsFirstSection;

    /**
     * The `ofs_section` of the first entry in `sections`. In the entry, it
     * comes after `name` (32 bytes) and `version` (24 bytes).
     * 
     * There must be room for at least one entry of each table between `header`
     * and the first section. Otherwise, `num_sections` would be below 1, and
     * such data isn't a PAK file.
     */
    public Long ofsFirstSection() {
        if (this.ofsFirstSection != null)
            return this.ofsFirstSection;
        long _pos = this._io.pos();
        this._io.seek((ofsSections() + 32) + 24);
        {
            boolean on = is64();
            if (on == true) {
                this.ofsFirstSection = this._io.readU8le();
            }
            else {
                this.ofsFirstSection = ((Number) (this._io.readU4le())).longValue();
            }
        }
        if (!(this.ofsFirstSection >= (ofsSections() + (is64() ? 72 : 64)) + 76)) {
            throw new KaitaiStream.ValidationLessThanError((ofsSections() + (is64() ? 72 : 64)) + 76, this.ofsFirstSection, this._io, "/instances/ofs_first_section");
        }
        this._io.seek(_pos);
        return this.ofsFirstSection;
    }
    private Long ofsSectionData;

    /**
     * The offset where the first non-empty section must start, right after the
     * tables and `padding`.
     */
    public Long ofsSectionData() {
        if (this.ofsSectionData != null)
            return this.ofsSectionData;
        this.ofsSectionData = ((Number) (((Number) (ofsSections() + (is64() ? (72 + 76) * numSections() + 4 * KaitaiStream.mod(numSections(), 2) : (64 + 76) * numSections()))).longValue())).longValue();
        return this.ofsSectionData;
    }
    private Integer ofsSections;

    /**
     * The offset where the section table (`sections`) starts, after `magic`
     * and `header`.
     */
    public Integer ofsSections() {
        if (this.ofsSections != null)
            return this.ofsSections;
        this.ofsSections = ((Number) (4 + (is64() ? 20 : 8))).intValue();
        return this.ofsSections;
    }
    private byte[] magic;
    private KaitaiStruct header;
    private List<Section> sections;
    private List<Partition> partitions;
    private byte[] padding;
    private ReolinkPak _root;
    private KaitaiStruct _parent;

    /**
     * Most known files start with `13 59 72 32`. Files with `23 59 72 32` have
     * the same layout. Reolink's updater accepts only one of the two, depending
     * on one of its arguments (see `is_offline_fw`).
     */
    public byte[] magic() { return magic; }
    public KaitaiStruct header() { return header; }
    public List<Section> sections() { return sections; }
    public List<Partition> partitions() { return partitions; }

    /**
     * In 64-bit files, padding to an offset that is a multiple of 8: 4 bytes if
     * the number of sections is odd, otherwise none. Its bytes are zero in all
     * known files.
     */
    public byte[] padding() { return padding; }
    public ReolinkPak _root() { return _root; }
    public KaitaiStruct _parent() { return _parent; }
}
