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
            boolean on =  ((headerVersion() < 3) || (headerVersion() > 8)) ;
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
            boolean on =  ((headerVersion() < 3) || (headerVersion() > 8)) ;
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
            this.lenKernel = this._io.readU4le();
            this.kernelAddr = this._io.readU4le();
            this.lenRamdisk = this._io.readU4le();
            this.ramdiskAddr = this._io.readU4le();
            this.lenSecond = this._io.readU4le();
            this.secondAddr = this._io.readU4le();
            this.tagsAddr = this._io.readU4le();
            this.pageSize = this._io.readU4le();
            if (!( ((this.pageSize == 2048) || (this.pageSize == 4096) || (this.pageSize == 8192) || (this.pageSize == 16384) || (this.pageSize == 32768) || (this.pageSize == 65536) || (this.pageSize == 131072)) )) {
                throw new KaitaiStream.ValidationNotAnyOfError(this.pageSize, this._io, "/types/body_v0_v1_v2/seq/7");
            }
            this.headerVersion = this._io.readU4le();
            this.osVersion = new OsVersion(this._io, this, _root);
            this.name = new String(KaitaiStream.bytesTerminate(this._io.readBytes(16), (byte) 0, false), StandardCharsets.US_ASCII);
            this.cmdline = new String(KaitaiStream.bytesTerminate(this._io.readBytes(512), (byte) 0, false), StandardCharsets.US_ASCII);
            this.id = this._io.readBytes(32);
            this.extraCmdline = KaitaiStream.bytesTerminate(this._io.readBytes(1024), (byte) 0, false);
            if ( ((headerVersion() == 1) || (headerVersion() == 2)) ) {
                this.lenRecoveryDtbo = this._io.readU4le();
            }
            if ( ((headerVersion() == 1) || (headerVersion() == 2)) ) {
                this.ofsRecoveryDtbo = this._io.readU8le();
            }
            if ( ((headerVersion() == 1) || (headerVersion() == 2)) ) {
                this.lenHeader = this._io.readU4le();
            }
            if (headerVersion() == 2) {
                this.lenDtb = this._io.readU4le();
            }
            if (headerVersion() == 2) {
                this.dtbAddr = this._io.readU8le();
            }
            this.headerPadding = this._io.readBytes(pageSize() - _io().pos());
            this.kernelImg = new PaddedPart(this._io, this, _root, lenKernel(), pageSize());
            this.ramdiskImg = new PaddedPart(this._io, this, _root, lenRamdisk(), pageSize());
            this.secondImg = new PaddedPart(this._io, this, _root, lenSecond(), pageSize());
            if (headerVersion() > 8) {
                this.dtImg = new PaddedPart(this._io, this, _root, headerVersion(), pageSize());
            }
            if ( (( ((headerVersion() == 1) || (headerVersion() == 2)) ) && (lenRecoveryDtbo() != 0)) ) {
                this.recoveryDtboOffsetCheck = this._io.readBytes(0);
                {
                    byte[] _it = this.recoveryDtboOffsetCheck;
                    if (!(_io().pos() == ofsRecoveryDtbo())) {
                        throw new KaitaiStream.ValidationExprError(this.recoveryDtboOffsetCheck, this._io, "/types/body_v0_v1_v2/seq/24");
                    }
                }
            }
            if ( ((headerVersion() == 1) || (headerVersion() == 2)) ) {
                this.recoveryDtboImg = new PaddedPart(this._io, this, _root, lenRecoveryDtbo(), pageSize());
            }
            if (headerVersion() == 2) {
                this.dtbImg = new PaddedPart(this._io, this, _root, lenDtb(), pageSize());
            }
        }

        public void _fetchInstances() {
            this.osVersion._fetchInstances();
            if ( ((headerVersion() == 1) || (headerVersion() == 2)) ) {
            }
            if ( ((headerVersion() == 1) || (headerVersion() == 2)) ) {
            }
            if ( ((headerVersion() == 1) || (headerVersion() == 2)) ) {
            }
            if (headerVersion() == 2) {
            }
            if (headerVersion() == 2) {
            }
            this.kernelImg._fetchInstances();
            this.ramdiskImg._fetchInstances();
            this.secondImg._fetchInstances();
            if (headerVersion() > 8) {
                this.dtImg._fetchInstances();
            }
            if ( (( ((headerVersion() == 1) || (headerVersion() == 2)) ) && (lenRecoveryDtbo() != 0)) ) {
            }
            if ( ((headerVersion() == 1) || (headerVersion() == 2)) ) {
                this.recoveryDtboImg._fetchInstances();
            }
            if (headerVersion() == 2) {
                this.dtbImg._fetchInstances();
            }
        }
        private long lenKernel;
        private long kernelAddr;
        private long lenRamdisk;
        private long ramdiskAddr;
        private long lenSecond;
        private long secondAddr;
        private long tagsAddr;
        private long pageSize;
        private long headerVersion;
        private OsVersion osVersion;
        private String name;
        private String cmdline;
        private byte[] id;
        private byte[] extraCmdline;
        private Long lenRecoveryDtbo;
        private Long ofsRecoveryDtbo;
        private Long lenHeader;
        private Long lenDtb;
        private Long dtbAddr;
        private byte[] headerPadding;
        private PaddedPart kernelImg;
        private PaddedPart ramdiskImg;
        private PaddedPart secondImg;
        private PaddedPart dtImg;
        private byte[] recoveryDtboOffsetCheck;
        private PaddedPart recoveryDtboImg;
        private PaddedPart dtbImg;
        private AndroidImg _root;
        private AndroidImg _parent;
        public long lenKernel() { return lenKernel; }
        public long kernelAddr() { return kernelAddr; }
        public long lenRamdisk() { return lenRamdisk; }
        public long ramdiskAddr() { return ramdiskAddr; }
        public long lenSecond() { return lenSecond; }
        public long secondAddr() { return secondAddr; }
        public long tagsAddr() { return tagsAddr; }

        /**
         * The header and each part start at a multiple of the page size, as
         * the [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#69)
         * says ("all entities are page_size aligned in flash").
         */
        public long pageSize() { return pageSize; }

        /**
         * Header version (0, 1 or 2). In the variant with a device tree image
         * (`dt_img`), this field contains the size of that image (`dt_size`)
         * instead. This Kaitai Struct implementation takes values above 8 as
         * such a size.
         */
        public long headerVersion() { return headerVersion; }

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
        public OsVersion osVersion() { return osVersion; }
        public String name() { return name; }
        public String cmdline() { return cmdline; }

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
        public byte[] id() { return id; }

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
        public byte[] extraCmdline() { return extraCmdline; }
        public Long lenRecoveryDtbo() { return lenRecoveryDtbo; }
        public Long ofsRecoveryDtbo() { return ofsRecoveryDtbo; }
        public Long lenHeader() { return lenHeader; }
        public Long lenDtb() { return lenDtb; }
        public Long dtbAddr() { return dtbAddr; }
        public byte[] headerPadding() { return headerPadding; }
        public PaddedPart kernelImg() { return kernelImg; }
        public PaddedPart ramdiskImg() { return ramdiskImg; }
        public PaddedPart secondImg() { return secondImg; }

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
        public PaddedPart dtImg() { return dtImg; }
        public byte[] recoveryDtboOffsetCheck() { return recoveryDtboOffsetCheck; }

        /**
         * Recovery DTBO or ACPIO image: a device tree or ACPI overlay image.
         * Recovery images of non-A/B devices need it, as the
         * [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#157)
         * says. When such a device boots into recovery, the bootloader
         * [can load this overlay](https://source.android.com/docs/core/architecture/bootloader/recovery-images).
         */
        public PaddedPart recoveryDtboImg() { return recoveryDtboImg; }
        public PaddedPart dtbImg() { return dtbImg; }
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
            this.kernelImg = new PaddedPart(this._io, this, _root, header().lenKernel(), 4096);
            this.ramdiskImg = new PaddedPart(this._io, this, _root, header().lenRamdisk(), 4096);
            if (header().headerVersion() > 3) {
                this.bootSignature = new PaddedPart(this._io, this, _root, header().lenSignature(), 4096);
            }
        }

        public void _fetchInstances() {
            this.header._fetchInstances();
            this.kernelImg._fetchInstances();
            this.ramdiskImg._fetchInstances();
            if (header().headerVersion() > 3) {
                this.bootSignature._fetchInstances();
            }
        }
        private HeaderV3V4 header;
        private PaddedPart kernelImg;
        private PaddedPart ramdiskImg;
        private PaddedPart bootSignature;
        private AndroidImg _root;
        private AndroidImg _parent;
        public HeaderV3V4 header() { return header; }
        public PaddedPart kernelImg() { return kernelImg; }
        public PaddedPart ramdiskImg() { return ramdiskImg; }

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
        public PaddedPart bootSignature() { return bootSignature; }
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
    public static class PaddedPart extends KaitaiStruct {

        public PaddedPart(KaitaiStream _io, long lenData, long pageSize) {
            this(_io, null, null, lenData, pageSize);
        }

        public PaddedPart(KaitaiStream _io, KaitaiStruct _parent, long lenData, long pageSize) {
            this(_io, _parent, null, lenData, pageSize);
        }

        public PaddedPart(KaitaiStream _io, KaitaiStruct _parent, AndroidImg _root, long lenData, long pageSize) {
            super(_io);
            this._parent = _parent;
            this._root = _root;
            this.lenData = lenData;
            this.pageSize = pageSize;
            _read();
        }
        private void _read() {
            this.data = this._io.readBytes(lenData());
            this.padding = this._io.readBytes(KaitaiStream.mod(pageSize() - KaitaiStream.mod(lenData(), pageSize()), pageSize()));
        }

        public void _fetchInstances() {
        }
        private byte[] data;
        private byte[] padding;
        private long lenData;
        private long pageSize;
        private AndroidImg _root;
        private KaitaiStruct _parent;
        public byte[] data() { return data; }
        public byte[] padding() { return padding; }
        public long lenData() { return lenData; }
        public long pageSize() { return pageSize; }
        public AndroidImg _root() { return _root; }
        public KaitaiStruct _parent() { return _parent; }
    }
    private Long headerVersion;
    public Long headerVersion() {
        if (this.headerVersion != null)
            return this.headerVersion;
        long _pos = this._io.pos();
        this._io.seek(40);
        this.headerVersion = this._io.readU4le();
        {
            long _it = this.headerVersion;
            if (!( ((_it <= 4) || (_it > 8)) )) {
                throw new KaitaiStream.ValidationExprError(this.headerVersion, this._io, "/instances/header_version");
            }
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
