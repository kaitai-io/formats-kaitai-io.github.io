// This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

import io.kaitai.struct.ByteBufferKaitaiStream;
import io.kaitai.struct.KaitaiStruct;
import io.kaitai.struct.KaitaiStream;
import java.io.IOException;
import java.util.Arrays;
import java.nio.charset.StandardCharsets;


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
 * @see <a href="https://source.android.com/docs/core/architecture/bootloader/boot-image-header">Source</a>
 * @see <a href="https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h">Git tag "android-17.0.0_r2"</a>
 */
public class AndroidImg extends KaitaiStruct {
    public static AndroidImg fromFile(String fileName) throws IOException {
        return new AndroidImg(new ByteBufferKaitaiStream(fileName));
    }

    public AndroidImg(KaitaiStream _io) {
        this(_io, null, null);
    }

    public AndroidImg(KaitaiStream _io, KaitaiStruct _parent) {
        this(_io, _parent, null);
    }

    public AndroidImg(KaitaiStream _io, KaitaiStruct _parent, AndroidImg _root) {
        super(_io);
        this._parent = _parent;
        this._root = _root == null ? this : _root;
        _read();
    }
    private void _read() {
        this.magic = this._io.readBytes(8);
        if (!(Arrays.equals(this.magic, new byte[] { 65, 78, 68, 82, 79, 73, 68, 33 }))) {
            throw new KaitaiStream.ValidationNotEqualError(new byte[] { 65, 78, 68, 82, 79, 73, 68, 33 }, this.magic, this._io, "/seq/0");
        }
        {
            boolean on = headerVersion() < 3;
            if (on == true) {
                this.body = new BodyV0V1V2(this._io, this, _root);
            }
            else {
                this.body = new BodyV3V4(this._io, this, _root);
            }
        }
    }

    public void _fetchInstances() {
        {
            boolean on = headerVersion() < 3;
            if (on == true) {
                ((BodyV0V1V2) (this.body))._fetchInstances();
            }
            else {
                ((BodyV3V4) (this.body))._fetchInstances();
            }
        }
        headerVersion();
        if (this.headerVersion != null) {
        }
    }
    public static class BodyV0V1V2 extends KaitaiStruct {
        public static BodyV0V1V2 fromFile(String fileName) throws IOException {
            return new BodyV0V1V2(new ByteBufferKaitaiStream(fileName));
        }

        public BodyV0V1V2(KaitaiStream _io) {
            this(_io, null, null);
        }

        public BodyV0V1V2(KaitaiStream _io, AndroidImg _parent) {
            this(_io, _parent, null);
        }

        public BodyV0V1V2(KaitaiStream _io, AndroidImg _parent, AndroidImg _root) {
            super(_io);
            this._parent = _parent;
            this._root = _root;
            _read();
        }
        private void _read() {
            this.kernel = new Load(this._io, this, _root);
            this.ramdisk = new Load(this._io, this, _root);
            this.second = new Load(this._io, this, _root);
            this.tagsLoad = this._io.readU4le();
            this.pageSize = this._io.readU4le();
            this.headerVersion = this._io.readU4le();
            this.osVersion = new OsVersion(this._io, this, _root);
            this.name = new String(KaitaiStream.bytesTerminate(this._io.readBytes(16), (byte) 0, false), StandardCharsets.US_ASCII);
            this.cmdline = new String(KaitaiStream.bytesTerminate(this._io.readBytes(512), (byte) 0, false), StandardCharsets.US_ASCII);
            this.sha = this._io.readBytes(32);
            this.extraCmdline = new String(KaitaiStream.bytesTerminate(this._io.readBytes(1024), (byte) 0, false), StandardCharsets.US_ASCII);
            if (headerVersion() > 0) {
                this.recoveryDtbo = new SizeOffset(this._io, this, _root);
            }
            if (headerVersion() > 0) {
                this.bootHeaderSize = this._io.readU4le();
            }
            if (headerVersion() > 1) {
                this.dtb = new LoadLong(this._io, this, _root);
            }
        }

        public void _fetchInstances() {
            this.kernel._fetchInstances();
            this.ramdisk._fetchInstances();
            this.second._fetchInstances();
            this.osVersion._fetchInstances();
            if (headerVersion() > 0) {
                this.recoveryDtbo._fetchInstances();
            }
            if (headerVersion() > 0) {
            }
            if (headerVersion() > 1) {
                this.dtb._fetchInstances();
            }
            dtbImg();
            if (this.dtbImg != null) {
            }
            kernelImg();
            if (this.kernelImg != null) {
            }
            ramdiskImg();
            if (this.ramdiskImg != null) {
            }
            recoveryDtboImg();
            if (this.recoveryDtboImg != null) {
            }
            secondImg();
            if (this.secondImg != null) {
            }
        }
        private Integer base;

        /**
         * base loading address
         */
        public Integer base() {
            if (this.base != null)
                return this.base;
            this.base = ((Number) (kernel().addr() - 32768)).intValue();
            return this.base;
        }
        private byte[] dtbImg;
        public byte[] dtbImg() {
            if (this.dtbImg != null)
                return this.dtbImg;
            if ( ((headerVersion() > 1) && (dtb().size() > 0)) ) {
                long _pos = this._io.pos();
                this._io.seek((((((((pageSize() + kernel().size()) + ramdisk().size()) + second().size()) + recoveryDtbo().size()) + pageSize()) - 1) / pageSize()) * pageSize());
                this.dtbImg = this._io.readBytes(dtb().size());
                this._io.seek(_pos);
            }
            return this.dtbImg;
        }
        private Integer dtbOffset;

        /**
         * dtb offset from base
         */
        public Integer dtbOffset() {
            if (this.dtbOffset != null)
                return this.dtbOffset;
            if (headerVersion() > 1) {
                this.dtbOffset = ((Number) ((dtb().addr() > 0 ? dtb().addr() - base() : 0))).intValue();
            }
            return this.dtbOffset;
        }
        private byte[] kernelImg;
        public byte[] kernelImg() {
            if (this.kernelImg != null)
                return this.kernelImg;
            long _pos = this._io.pos();
            this._io.seek(pageSize());
            this.kernelImg = this._io.readBytes(kernel().size());
            this._io.seek(_pos);
            return this.kernelImg;
        }
        private Integer kernelOffset;

        /**
         * kernel offset from base
         */
        public Integer kernelOffset() {
            if (this.kernelOffset != null)
                return this.kernelOffset;
            this.kernelOffset = ((Number) (kernel().addr() - base())).intValue();
            return this.kernelOffset;
        }
        private byte[] ramdiskImg;
        public byte[] ramdiskImg() {
            if (this.ramdiskImg != null)
                return this.ramdiskImg;
            if (ramdisk().size() > 0) {
                long _pos = this._io.pos();
                this._io.seek(((((pageSize() + kernel().size()) + pageSize()) - 1) / pageSize()) * pageSize());
                this.ramdiskImg = this._io.readBytes(ramdisk().size());
                this._io.seek(_pos);
            }
            return this.ramdiskImg;
        }
        private Integer ramdiskOffset;

        /**
         * ramdisk offset from base
         */
        public Integer ramdiskOffset() {
            if (this.ramdiskOffset != null)
                return this.ramdiskOffset;
            this.ramdiskOffset = ((Number) ((ramdisk().addr() > 0 ? ramdisk().addr() - base() : 0))).intValue();
            return this.ramdiskOffset;
        }
        private byte[] recoveryDtboImg;
        public byte[] recoveryDtboImg() {
            if (this.recoveryDtboImg != null)
                return this.recoveryDtboImg;
            if ( ((headerVersion() > 0) && (recoveryDtbo().size() > 0)) ) {
                long _pos = this._io.pos();
                this._io.seek(recoveryDtbo().offset());
                this.recoveryDtboImg = this._io.readBytes(recoveryDtbo().size());
                this._io.seek(_pos);
            }
            return this.recoveryDtboImg;
        }
        private byte[] secondImg;
        public byte[] secondImg() {
            if (this.secondImg != null)
                return this.secondImg;
            if (second().size() > 0) {
                long _pos = this._io.pos();
                this._io.seek((((((pageSize() + kernel().size()) + ramdisk().size()) + pageSize()) - 1) / pageSize()) * pageSize());
                this.secondImg = this._io.readBytes(second().size());
                this._io.seek(_pos);
            }
            return this.secondImg;
        }
        private Integer secondOffset;

        /**
         * 2nd bootloader offset from base
         */
        public Integer secondOffset() {
            if (this.secondOffset != null)
                return this.secondOffset;
            this.secondOffset = ((Number) ((second().addr() > 0 ? second().addr() - base() : 0))).intValue();
            return this.secondOffset;
        }
        private Integer tagsOffset;

        /**
         * tags offset from base
         */
        public Integer tagsOffset() {
            if (this.tagsOffset != null)
                return this.tagsOffset;
            this.tagsOffset = ((Number) (tagsLoad() - base())).intValue();
            return this.tagsOffset;
        }
        private Load kernel;
        private Load ramdisk;
        private Load second;
        private long tagsLoad;
        private long pageSize;
        private long headerVersion;
        private OsVersion osVersion;
        private String name;
        private String cmdline;
        private byte[] sha;
        private String extraCmdline;
        private SizeOffset recoveryDtbo;
        private Long bootHeaderSize;
        private LoadLong dtb;
        private AndroidImg _root;
        private AndroidImg _parent;
        public Load kernel() { return kernel; }
        public Load ramdisk() { return ramdisk; }
        public Load second() { return second; }
        public long tagsLoad() { return tagsLoad; }
        public long pageSize() { return pageSize; }
        public long headerVersion() { return headerVersion; }
        public OsVersion osVersion() { return osVersion; }
        public String name() { return name; }
        public String cmdline() { return cmdline; }
        public byte[] sha() { return sha; }
        public String extraCmdline() { return extraCmdline; }
        public SizeOffset recoveryDtbo() { return recoveryDtbo; }
        public Long bootHeaderSize() { return bootHeaderSize; }
        public LoadLong dtb() { return dtb; }
        public AndroidImg _root() { return _root; }
        public AndroidImg _parent() { return _parent; }
    }

    /**
     * @see <a href="https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#218">Git tag "android-17.0.0_r2"</a>
     * @see <a href="https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#324">Git tag "android-17.0.0_r2"</a>
     */
    public static class BodyV3V4 extends KaitaiStruct {
        public static BodyV3V4 fromFile(String fileName) throws IOException {
            return new BodyV3V4(new ByteBufferKaitaiStream(fileName));
        }

        public BodyV3V4(KaitaiStream _io) {
            this(_io, null, null);
        }

        public BodyV3V4(KaitaiStream _io, AndroidImg _parent) {
            this(_io, _parent, null);
        }

        public BodyV3V4(KaitaiStream _io, AndroidImg _parent, AndroidImg _root) {
            super(_io);
            this._parent = _parent;
            this._root = _root;
            _read();
        }
        private void _read() {
            KaitaiStream _io_header = this._io.substream(4096 - 8);
            this.header = new HeaderV3V4(_io_header, this, _root);
            this.kernelImg = this._io.readBytes(header().lenKernel());
            this.kernelPadding = this._io.readBytes(KaitaiStream.mod(4096 - KaitaiStream.mod(header().lenKernel(), 4096), 4096));
            this.ramdiskImg = this._io.readBytes(header().lenRamdisk());
            this.ramdiskPadding = this._io.readBytes(KaitaiStream.mod(4096 - KaitaiStream.mod(header().lenRamdisk(), 4096), 4096));
            if (header().headerVersion() > 3) {
                this.bootSignature = this._io.readBytes(header().lenSignature());
            }
            if (header().headerVersion() > 3) {
                this.bootSignaturePadding = this._io.readBytes(KaitaiStream.mod(4096 - KaitaiStream.mod(header().lenSignature(), 4096), 4096));
            }
        }

        public void _fetchInstances() {
            this.header._fetchInstances();
            if (header().headerVersion() > 3) {
            }
            if (header().headerVersion() > 3) {
            }
        }
        private HeaderV3V4 header;
        private byte[] kernelImg;
        private byte[] kernelPadding;
        private byte[] ramdiskImg;
        private byte[] ramdiskPadding;
        private byte[] bootSignature;
        private byte[] bootSignaturePadding;
        private AndroidImg _root;
        private AndroidImg _parent;
        public HeaderV3V4 header() { return header; }
        public byte[] kernelImg() { return kernelImg; }
        public byte[] kernelPadding() { return kernelPadding; }
        public byte[] ramdiskImg() { return ramdiskImg; }
        public byte[] ramdiskPadding() { return ramdiskPadding; }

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
        public byte[] bootSignature() { return bootSignature; }
        public byte[] bootSignaturePadding() { return bootSignaturePadding; }
        public AndroidImg _root() { return _root; }
        public AndroidImg _parent() { return _parent; }
    }

    /**
     * @see <a href="https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#263">Git tag "android-17.0.0_r2"</a>
     * @see <a href="https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#413">Git tag "android-17.0.0_r2"</a>
     */
    public static class HeaderV3V4 extends KaitaiStruct {
        public static HeaderV3V4 fromFile(String fileName) throws IOException {
            return new HeaderV3V4(new ByteBufferKaitaiStream(fileName));
        }

        public HeaderV3V4(KaitaiStream _io) {
            this(_io, null, null);
        }

        public HeaderV3V4(KaitaiStream _io, AndroidImg.BodyV3V4 _parent) {
            this(_io, _parent, null);
        }

        public HeaderV3V4(KaitaiStream _io, AndroidImg.BodyV3V4 _parent, AndroidImg _root) {
            super(_io);
            this._parent = _parent;
            this._root = _root;
            _read();
        }
        private void _read() {
            this.lenKernel = this._io.readU4le();
            this.lenRamdisk = this._io.readU4le();
            this.osVersion = new OsVersion(this._io, this, _root);
            this.lenHeader = this._io.readU4le();
            this.reserved = this._io.readBytes(16);
            this.headerVersion = this._io.readU4le();
            this.cmdline = new String(KaitaiStream.bytesTerminate(this._io.readBytes(1536), (byte) 0, false), StandardCharsets.US_ASCII);
            if (headerVersion() > 3) {
                this.lenSignature = this._io.readU4le();
            }
        }

        public void _fetchInstances() {
            this.osVersion._fetchInstances();
            if (headerVersion() > 3) {
            }
        }
        private long lenKernel;
        private long lenRamdisk;
        private OsVersion osVersion;
        private long lenHeader;
        private byte[] reserved;
        private long headerVersion;
        private String cmdline;
        private Long lenSignature;
        private AndroidImg _root;
        private AndroidImg.BodyV3V4 _parent;
        public long lenKernel() { return lenKernel; }
        public long lenRamdisk() { return lenRamdisk; }

        /**
         * OS version and security patch level, as in versions 0 to 2.
         * 
         * GKI boot images from Android 13 on set `os_version` to zero, as
         * [documented](https://source.android.com/docs/core/architecture/kernel/gki-android13-5_10-release-builds#boot-image-os-version-spl)
         * for GKI releases. Device builds store the OS version and the security
         * patch level in AVB properties instead.
         */
        public OsVersion osVersion() { return osVersion; }
        public long lenHeader() { return lenHeader; }
        public byte[] reserved() { return reserved; }
        public long headerVersion() { return headerVersion; }
        public String cmdline() { return cmdline; }
        public Long lenSignature() { return lenSignature; }
        public AndroidImg _root() { return _root; }
        public AndroidImg.BodyV3V4 _parent() { return _parent; }
    }
    public static class Load extends KaitaiStruct {
        public static Load fromFile(String fileName) throws IOException {
            return new Load(new ByteBufferKaitaiStream(fileName));
        }

        public Load(KaitaiStream _io) {
            this(_io, null, null);
        }

        public Load(KaitaiStream _io, AndroidImg.BodyV0V1V2 _parent) {
            this(_io, _parent, null);
        }

        public Load(KaitaiStream _io, AndroidImg.BodyV0V1V2 _parent, AndroidImg _root) {
            super(_io);
            this._parent = _parent;
            this._root = _root;
            _read();
        }
        private void _read() {
            this.size = this._io.readU4le();
            this.addr = this._io.readU4le();
        }

        public void _fetchInstances() {
        }
        private long size;
        private long addr;
        private AndroidImg _root;
        private AndroidImg.BodyV0V1V2 _parent;
        public long size() { return size; }
        public long addr() { return addr; }
        public AndroidImg _root() { return _root; }
        public AndroidImg.BodyV0V1V2 _parent() { return _parent; }
    }
    public static class LoadLong extends KaitaiStruct {
        public static LoadLong fromFile(String fileName) throws IOException {
            return new LoadLong(new ByteBufferKaitaiStream(fileName));
        }

        public LoadLong(KaitaiStream _io) {
            this(_io, null, null);
        }

        public LoadLong(KaitaiStream _io, AndroidImg.BodyV0V1V2 _parent) {
            this(_io, _parent, null);
        }

        public LoadLong(KaitaiStream _io, AndroidImg.BodyV0V1V2 _parent, AndroidImg _root) {
            super(_io);
            this._parent = _parent;
            this._root = _root;
            _read();
        }
        private void _read() {
            this.size = this._io.readU4le();
            this.addr = this._io.readU8le();
        }

        public void _fetchInstances() {
        }
        private long size;
        private long addr;
        private AndroidImg _root;
        private AndroidImg.BodyV0V1V2 _parent;
        public long size() { return size; }
        public long addr() { return addr; }
        public AndroidImg _root() { return _root; }
        public AndroidImg.BodyV0V1V2 _parent() { return _parent; }
    }
    public static class OsVersion extends KaitaiStruct {
        public static OsVersion fromFile(String fileName) throws IOException {
            return new OsVersion(new ByteBufferKaitaiStream(fileName));
        }

        public OsVersion(KaitaiStream _io) {
            this(_io, null, null);
        }

        public OsVersion(KaitaiStream _io, KaitaiStruct _parent) {
            this(_io, _parent, null);
        }

        public OsVersion(KaitaiStream _io, KaitaiStruct _parent, AndroidImg _root) {
            super(_io);
            this._parent = _parent;
            this._root = _root;
            _read();
        }
        private void _read() {
            this.version = this._io.readU4le();
        }

        public void _fetchInstances() {
        }
        private Integer major;
        public Integer major() {
            if (this.major != null)
                return this.major;
            this.major = ((Number) (version() >> 25 & 127)).intValue();
            return this.major;
        }
        private Integer minor;
        public Integer minor() {
            if (this.minor != null)
                return this.minor;
            this.minor = ((Number) (version() >> 18 & 127)).intValue();
            return this.minor;
        }
        private Integer month;
        public Integer month() {
            if (this.month != null)
                return this.month;
            this.month = ((Number) (version() & 15)).intValue();
            return this.month;
        }
        private Integer patch;
        public Integer patch() {
            if (this.patch != null)
                return this.patch;
            this.patch = ((Number) (version() >> 11 & 127)).intValue();
            return this.patch;
        }
        private Integer year;
        public Integer year() {
            if (this.year != null)
                return this.year;
            this.year = ((Number) ((version() >> 4 & 127) + 2000)).intValue();
            return this.year;
        }
        private long version;
        private AndroidImg _root;
        private KaitaiStruct _parent;
        public long version() { return version; }
        public AndroidImg _root() { return _root; }
        public KaitaiStruct _parent() { return _parent; }
    }
    public static class SizeOffset extends KaitaiStruct {
        public static SizeOffset fromFile(String fileName) throws IOException {
            return new SizeOffset(new ByteBufferKaitaiStream(fileName));
        }

        public SizeOffset(KaitaiStream _io) {
            this(_io, null, null);
        }

        public SizeOffset(KaitaiStream _io, AndroidImg.BodyV0V1V2 _parent) {
            this(_io, _parent, null);
        }

        public SizeOffset(KaitaiStream _io, AndroidImg.BodyV0V1V2 _parent, AndroidImg _root) {
            super(_io);
            this._parent = _parent;
            this._root = _root;
            _read();
        }
        private void _read() {
            this.size = this._io.readU4le();
            this.offset = this._io.readU8le();
        }

        public void _fetchInstances() {
        }
        private long size;
        private long offset;
        private AndroidImg _root;
        private AndroidImg.BodyV0V1V2 _parent;
        public long size() { return size; }
        public long offset() { return offset; }
        public AndroidImg _root() { return _root; }
        public AndroidImg.BodyV0V1V2 _parent() { return _parent; }
    }
    private Long headerVersion;
    public Long headerVersion() {
        if (this.headerVersion != null)
            return this.headerVersion;
        long _pos = this._io.pos();
        this._io.seek(40);
        this.headerVersion = this._io.readU4le();
        if (!(this.headerVersion <= 4)) {
            throw new KaitaiStream.ValidationGreaterThanError(4, this.headerVersion, this._io, "/instances/header_version");
        }
        this._io.seek(_pos);
        return this.headerVersion;
    }
    private byte[] magic;
    private KaitaiStruct body;
    private AndroidImg _root;
    private KaitaiStruct _parent;
    public byte[] magic() { return magic; }
    public KaitaiStruct body() { return body; }
    public AndroidImg _root() { return _root; }
    public KaitaiStruct _parent() { return _parent; }
}
