// This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

import io.kaitai.struct.ByteBufferKaitaiStream;
import io.kaitai.struct.KaitaiStruct;
import io.kaitai.struct.KaitaiStream;
import java.io.IOException;
import java.util.Arrays;
import java.util.ArrayList;
import java.util.List;
import java.nio.charset.StandardCharsets;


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
 * @see <a href="https://www.usb.org/sites/default/files/DFU_1.1.pdf#page=40">USB DFU 1.1, Appendix B "DFU File Suffix"</a>
 * @see <a href="https://rc.fdr.hu/UM0391.pdf">UM0391 "DfuSe File Format Specification" (ST, Rev 1)</a>
 * @see <a href="https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/STDFUFiles/DFUFILE.CPP">ST's DfuSe reader and writer (DfuSe Demo V3.0.6, mirrored by Gadgetoid)</a>
 * @see <a href="https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_file.c">dfu-util's DFU file reader (Git tag "v0.11")</a>
 */
public class Dfu extends KaitaiStruct {
    public static Dfu fromFile(String fileName) throws IOException {
        return new Dfu(new ByteBufferKaitaiStream(fileName));
    }

    public Dfu(KaitaiStream _io) {
        this(_io, null, null);
    }

    public Dfu(KaitaiStream _io, KaitaiStruct _parent) {
        this(_io, _parent, null);
    }

    public Dfu(KaitaiStream _io, KaitaiStruct _parent, Dfu _root) {
        super(_io);
        this._parent = _parent;
        this._root = _root == null ? this : _root;
        _read();
    }
    private void _read() {
        if (isDfuse()) {
            this.dfuse = new Dfuse(this._io, this, _root);
        }
        if (!(isDfuse())) {
            this.firmware = this._io.readBytes(_io().size() - lenSuffixAtEnd());
        }
        this.suffix = new Suffix(this._io, this, _root, isDfuse());
    }

    public void _fetchInstances() {
        if (isDfuse()) {
            this.dfuse._fetchInstances();
        }
        if (!(isDfuse())) {
        }
        this.suffix._fetchInstances();
        bytesLookahead();
        if (this.bytesLookahead != null) {
        }
        lenSuffixAtEnd();
        if (this.lenSuffixAtEnd != null) {
        }
    }

    /**
     * The DfuSe prefix (`DFUPREFIX` in UM0391 and ST's code) and the
     * targets.
     */
    public static class Dfuse extends KaitaiStruct {
        public static Dfuse fromFile(String fileName) throws IOException {
            return new Dfuse(new ByteBufferKaitaiStream(fileName));
        }

        public Dfuse(KaitaiStream _io) {
            this(_io, null, null);
        }

        public Dfuse(KaitaiStream _io, Dfu _parent) {
            this(_io, _parent, null);
        }

        public Dfuse(KaitaiStream _io, Dfu _parent, Dfu _root) {
            super(_io);
            this._parent = _parent;
            this._root = _root;
            _read();
        }
        private void _read() {
            this.magic = this._io.readBytes(5);
            if (!(Arrays.equals(this.magic, new byte[] { 68, 102, 117, 83, 101 }))) {
                throw new KaitaiStream.ValidationNotEqualError(new byte[] { 68, 102, 117, 83, 101 }, this.magic, this._io, "/types/dfuse/seq/0");
            }
            this.version = this._io.readU1();
            if (!(this.version == 1)) {
                throw new KaitaiStream.ValidationNotEqualError(1, this.version, this._io, "/types/dfuse/seq/1");
            }
            this.lenFile = this._io.readU4le();
            this.numTargets = this._io.readU1();
            this.targets = new ArrayList<Target>();
            for (int i = 0; i < numTargets(); i++) {
                this.targets.add(new Target(this._io, this, _root));
            }
            this._unnamed5 = this._io.readBytes(0);
            {
                byte[] _it = this._unnamed5;
                if (!( ((lenFile() == _io().pos()) || (lenFile() == _io().pos() + 16)) )) {
                    throw new KaitaiStream.ValidationExprError(this._unnamed5, this._io, "/types/dfuse/seq/5");
                }
            }
        }

        public void _fetchInstances() {
            for (int i = 0; i < this.targets.size(); i++) {
                this.targets.get(((Number) (i)).intValue())._fetchInstances();
            }
        }
        private byte[] magic;
        private int version;
        private long lenFile;
        private int numTargets;
        private List<Target> targets;
        private byte[] _unnamed5;
        private Dfu _root;
        private Dfu _parent;
        public byte[] magic() { return magic; }
        public int version() { return version; }

        /**
         * Length of the file, either with or without the 16-byte suffix
         * (writers differ).
         */
        public long lenFile() { return lenFile; }
        public int numTargets() { return numTargets; }
        public List<Target> targets() { return targets; }
        public byte[] _unnamed5() { return _unnamed5; }
        public Dfu _root() { return _root; }
        public Dfu _parent() { return _parent; }
    }
    public static class Element extends KaitaiStruct {
        public static Element fromFile(String fileName) throws IOException {
            return new Element(new ByteBufferKaitaiStream(fileName));
        }

        public Element(KaitaiStream _io) {
            this(_io, null, null);
        }

        public Element(KaitaiStream _io, Dfu.Target _parent) {
            this(_io, _parent, null);
        }

        public Element(KaitaiStream _io, Dfu.Target _parent, Dfu _root) {
            super(_io);
            this._parent = _parent;
            this._root = _root;
            _read();
        }
        private void _read() {
            this.address = this._io.readU4le();
            this.lenData = this._io.readU4le();
            this.data = this._io.readBytes(lenData());
        }

        public void _fetchInstances() {
        }
        private long address;
        private long lenData;
        private byte[] data;
        private Dfu _root;
        private Dfu.Target _parent;

        /**
         * Address on the device where `data` is written.
         */
        public long address() { return address; }
        public long lenData() { return lenData; }
        public byte[] data() { return data; }
        public Dfu _root() { return _root; }
        public Dfu.Target _parent() { return _parent; }
    }
    public static class Suffix extends KaitaiStruct {

        public Suffix(KaitaiStream _io, boolean isDfuse) {
            this(_io, null, null, isDfuse);
        }

        public Suffix(KaitaiStream _io, Dfu _parent, boolean isDfuse) {
            this(_io, _parent, null, isDfuse);
        }

        public Suffix(KaitaiStream _io, Dfu _parent, Dfu _root, boolean isDfuse) {
            super(_io);
            this._parent = _parent;
            this._root = _root;
            this.isDfuse = isDfuse;
            _read();
        }
        private void _read() {
            if (!(isDfuse())) {
                this.extra = this._io.readBytes(_parent().lenSuffixAtEnd() - 16);
            }
            this.firmwareVersion = this._io.readU2le();
            this.productId = this._io.readU2le();
            this.vendorId = this._io.readU2le();
            this.dfuVersion = this._io.readU2le();
            if (!(this.dfuVersion == (isDfuse() ? 282 : 256))) {
                throw new KaitaiStream.ValidationNotEqualError((isDfuse() ? 282 : 256), this.dfuVersion, this._io, "/types/suffix/seq/4");
            }
            this.magic = this._io.readBytes(3);
            if (!(Arrays.equals(this.magic, new byte[] { 85, 70, 68 }))) {
                throw new KaitaiStream.ValidationNotEqualError(new byte[] { 85, 70, 68 }, this.magic, this._io, "/types/suffix/seq/5");
            }
            this.lenSuffix = this._io.readU1();
            if (!(this.lenSuffix == (isDfuse() ? 16 : _parent().lenSuffixAtEnd()))) {
                throw new KaitaiStream.ValidationNotEqualError((isDfuse() ? 16 : _parent().lenSuffixAtEnd()), this.lenSuffix, this._io, "/types/suffix/seq/6");
            }
            this.crc32 = this._io.readU4le();
        }

        public void _fetchInstances() {
            if (!(isDfuse())) {
            }
        }
        private byte[] extra;
        private int firmwareVersion;
        private int productId;
        private int vendorId;
        private int dfuVersion;
        private byte[] magic;
        private int lenSuffix;
        private long crc32;
        private boolean isDfuse;
        private Dfu _root;
        private Dfu _parent;

        /**
         * Fields that vendors or later revisions of DFU add before the
         * standard fields of the suffix, as
         * [DFU 1.1](https://www.usb.org/sites/default/files/DFU_1.1.pdf#page=40)
         * allows. fwupd's test file
         * [`metadata.dfu`](https://github.com/fwupd/fwupd-test-firmware/blob/e4ed048a3d5bbd1f1df08702052277959cca7e80/ci-tests/plugins/dfu/tests/metadata.dfu)
         * has 13 bytes here.
         */
        public byte[] extra() { return extra; }

        /**
         * Version of the firmware as a BCD number, or 0xFFFF if none is
         * given.
         */
        public int firmwareVersion() { return firmwareVersion; }

        /**
         * USB product ID of the device to be updated, or 0xFFFF for any
         * product of the vendor.
         */
        public int productId() { return productId; }

        /**
         * USB vendor ID of the device to be updated, or 0xFFFF for any
         * device. Vendor and product IDs are listed at
         * <http://www.linux-usb.org/usb.ids>.
         */
        public int vendorId() { return vendorId; }

        /**
         * Version of the DFU specification: 0x0100 in plain DFU files and
         * 0x011A in DfuSe files. dfu-util
         * [calls 0x011A](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfuse.c#l758)
         * "DfuSe file version 1.1a".
         */
        public int dfuVersion() { return dfuVersion; }
        public byte[] magic() { return magic; }

        /**
         * Length of the suffix, from `extra` (if any) to `crc32`.
         */
        public int lenSuffix() { return lenSuffix; }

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
        public long crc32() { return crc32; }
        public boolean isDfuse() { return isDfuse; }
        public Dfu _root() { return _root; }
        public Dfu _parent() { return _parent; }
    }

    /**
     * The target prefix (`TARGETPREFIX` in ST's code) and the elements.
     * UM0391 calls this a DFU image.
     */
    public static class Target extends KaitaiStruct {
        public static Target fromFile(String fileName) throws IOException {
            return new Target(new ByteBufferKaitaiStream(fileName));
        }

        public Target(KaitaiStream _io) {
            this(_io, null, null);
        }

        public Target(KaitaiStream _io, Dfu.Dfuse _parent) {
            this(_io, _parent, null);
        }

        public Target(KaitaiStream _io, Dfu.Dfuse _parent, Dfu _root) {
            super(_io);
            this._parent = _parent;
            this._root = _root;
            _read();
        }
        private void _read() {
            this.magic = this._io.readBytes(6);
            if (!(Arrays.equals(this.magic, new byte[] { 84, 97, 114, 103, 101, 116 }))) {
                throw new KaitaiStream.ValidationNotEqualError(new byte[] { 84, 97, 114, 103, 101, 116 }, this.magic, this._io, "/types/target/seq/0");
            }
            this.altSetting = this._io.readU1();
            this.hasNameRaw = this._io.readU4le();
            if (!( ((this.hasNameRaw == 0) || (this.hasNameRaw == 1)) )) {
                throw new KaitaiStream.ValidationNotAnyOfError(this.hasNameRaw, this._io, "/types/target/seq/2");
            }
            if (hasName()) {
                this.name = new String(KaitaiStream.bytesTerminate(this._io.readBytes(255), (byte) 0, false), StandardCharsets.US_ASCII);
            }
            if (!(hasName())) {
                this.unusedName = this._io.readBytes(255);
            }
            this.lenElements = this._io.readU4le();
            this.numElements = this._io.readU4le();
            if (ofsElements() < 0) {
                this._unnamed7 = this._io.readBytes(0);
            }
            this.elements = new ArrayList<Element>();
            for (int i = 0; i < numElements(); i++) {
                this.elements.add(new Element(this._io, this, _root));
            }
            this._unnamed9 = this._io.readBytes(0);
            {
                byte[] _it = this._unnamed9;
                if (!(_io().pos() - ofsElements() == lenElements())) {
                    throw new KaitaiStream.ValidationExprError(this._unnamed9, this._io, "/types/target/seq/9");
                }
            }
        }

        public void _fetchInstances() {
            if (hasName()) {
            }
            if (!(hasName())) {
            }
            if (ofsElements() < 0) {
            }
            for (int i = 0; i < this.elements.size(); i++) {
                this.elements.get(((Number) (i)).intValue())._fetchInstances();
            }
        }
        private Boolean hasName;
        public Boolean hasName() {
            if (this.hasName != null)
                return this.hasName;
            this.hasName = hasNameRaw() != 0;
            return this.hasName;
        }
        private Integer ofsElements;
        public Integer ofsElements() {
            if (this.ofsElements != null)
                return this.ofsElements;
            this.ofsElements = ((Number) (_io().pos())).intValue();
            return this.ofsElements;
        }
        private byte[] magic;
        private int altSetting;
        private long hasNameRaw;
        private String name;
        private byte[] unusedName;
        private long lenElements;
        private long numElements;
        private byte[] _unnamed7;
        private List<Element> elements;
        private byte[] _unnamed9;
        private Dfu _root;
        private Dfu.Dfuse _parent;
        public byte[] magic() { return magic; }

        /**
         * Alternate setting of the device's DFU interface to use when writing
         * the target.
         */
        public int altSetting() { return altSetting; }
        public long hasNameRaw() { return hasNameRaw; }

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
        public String name() { return name; }

        /**
         * The name field of a target without a name. Readers ignore it.
         */
        public byte[] unusedName() { return unusedName; }

        /**
         * Length of `elements` in bytes.
         */
        public long lenElements() { return lenElements; }
        public long numElements() { return numElements; }
        public byte[] _unnamed7() { return _unnamed7; }
        public List<Element> elements() { return elements; }
        public byte[] _unnamed9() { return _unnamed9; }
        public Dfu _root() { return _root; }
        public Dfu.Dfuse _parent() { return _parent; }
    }
    private byte[] bytesLookahead;
    public byte[] bytesLookahead() {
        if (this.bytesLookahead != null)
            return this.bytesLookahead;
        long _pos = this._io.pos();
        this._io.seek(0);
        this.bytesLookahead = this._io.readBytes(5);
        this._io.seek(_pos);
        return this.bytesLookahead;
    }
    private Boolean isDfuse;
    public Boolean isDfuse() {
        if (this.isDfuse != null)
            return this.isDfuse;
        this.isDfuse = Arrays.equals(bytesLookahead(), new byte[] { 68, 102, 117, 83, 101 });
        return this.isDfuse;
    }
    private Integer lenSuffixAtEnd;

    /**
     * `<suffix>.len_suffix`, read from the end of a plain DFU file to find
     * where the firmware ends.
     */
    public Integer lenSuffixAtEnd() {
        if (this.lenSuffixAtEnd != null)
            return this.lenSuffixAtEnd;
        if (!(isDfuse())) {
            long _pos = this._io.pos();
            this._io.seek(_io().size() - 5);
            this.lenSuffixAtEnd = this._io.readU1();
            if (!(this.lenSuffixAtEnd >= 16)) {
                throw new KaitaiStream.ValidationLessThanError(16, this.lenSuffixAtEnd, this._io, "/instances/len_suffix_at_end");
            }
            if (!(this.lenSuffixAtEnd <= _io().size())) {
                throw new KaitaiStream.ValidationGreaterThanError(_io().size(), this.lenSuffixAtEnd, this._io, "/instances/len_suffix_at_end");
            }
            this._io.seek(_pos);
        }
        return this.lenSuffixAtEnd;
    }
    private Dfuse dfuse;
    private byte[] firmware;
    private Suffix suffix;
    private Dfu _root;
    private KaitaiStruct _parent;
    public Dfuse dfuse() { return dfuse; }

    /**
     * The firmware. dfu-util
     * [sends](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_load.c#l113)
     * everything before the suffix to the device. Some devices expect a
     * prefix of their own at the start of the firmware, e.g. TI Stellaris
     * and NXP LPC microcontrollers. dfu-util's `dfu-prefix` tool
     * [can add either of these prefixes](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_file.c#l381).
     * This Kaitai Struct implementation leaves such a prefix in `firmware`.
     */
    public byte[] firmware() { return firmware; }
    public Suffix suffix() { return suffix; }
    public Dfu _root() { return _root; }
    public KaitaiStruct _parent() { return _parent; }
}
