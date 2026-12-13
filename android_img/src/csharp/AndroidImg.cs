// This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild



namespace Kaitai
{

    /// <summary>
    /// An **Android boot image** contains the kernel and the ramdisk that the
    /// bootloader of an Android device loads, together with a header that describes
    /// them. Recovery images have the same format, and so do
    /// [`init_boot` images](https://source.android.com/docs/core/architecture/partitions/generic-boot),
    /// which devices launching with Android 13 or later use for the ramdisk.
    /// 
    /// Header versions 0 to 2 have a configurable page size and optional parts, such
    /// as a second-stage bootloader or a device tree blob. Versions 3 and 4 use
    /// 4096-byte pages and drop these optional parts. The device tree blob moved to a
    /// separate vendor boot image, which this Kaitai Struct implementation doesn't
    /// parse. Version 4 can declare a boot signature in the header.
    /// 
    /// Some images use a variant of the version 0 header. In place of the header
    /// version, this variant contains the size (`dt_size`) of a device tree image,
    /// which is stored after the other parts. Qualcomm's LK bootloader reads this
    /// variant if built without the `OSVERSION_IN_BOOTIMAGE` build option, and
    /// tools such as `mkbootimg.py` of LineageOS 22.2 (with `--dt`) write it.
    /// 
    /// Each part is padded to a whole page. Parsing stops after the padding of the
    /// last part that the header declares, so the image can be carved out of a
    /// partition dump. Data appended after the image isn't read, for example:
    /// 
    /// * the 16 KiB boot signature that Generic Kernel Image (GKI) certification
    ///   [appends](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/gki/certify_bootimg.py#79)
    ///   without declaring it in the header
    /// * the footer that Android Verified Boot (AVB) adds at the end of the
    ///   partition
    /// </summary>
    /// <remarks>
    /// Reference: <a href="https://source.android.com/docs/core/architecture/bootloader/boot-image-header">Source</a>
    /// </remarks>
    /// <remarks>
    /// Reference: <a href="https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h">Git tag "android-17.0.0_r2"</a>
    /// </remarks>
    public partial class AndroidImg : KaitaiStruct
    {
        public static AndroidImg FromFile(string fileName)
        {
            return new AndroidImg(new KaitaiStream(fileName));
        }

        public AndroidImg(KaitaiStream p__io, KaitaiStruct p__parent = null, AndroidImg p__root = null) : base(p__io)
        {
            m_parent = p__parent;
            m_root = p__root ?? this;
            f_headerVersion = false;
            _read();
        }
        private void _read()
        {
            _magic = m_io.ReadBytes(8);
            if (!((KaitaiStream.ByteArrayCompare(_magic, new byte[] { 65, 78, 68, 82, 79, 73, 68, 33 }) == 0)))
            {
                throw new ValidationNotEqualError(new byte[] { 65, 78, 68, 82, 79, 73, 68, 33 }, _magic, m_io, "/seq/0");
            }
            {
                bool on =  ((HeaderVersion < 3) || (HeaderVersion > 8)) ;
                if (on == true)
                {
                    _body = new BodyV0V1V2(m_io, this, m_root);
                }
                else
                {
                    _body = new BodyV3V4(m_io, this, m_root);
                }
            }
        }
        public partial class BodyV0V1V2 : KaitaiStruct
        {
            public static BodyV0V1V2 FromFile(string fileName)
            {
                return new BodyV0V1V2(new KaitaiStream(fileName));
            }

            public BodyV0V1V2(KaitaiStream p__io, AndroidImg p__parent = null, AndroidImg p__root = null) : base(p__io)
            {
                m_parent = p__parent;
                m_root = p__root;
                _read();
            }
            private void _read()
            {
                _lenKernel = m_io.ReadU4le();
                _kernelAddr = m_io.ReadU4le();
                _lenRamdisk = m_io.ReadU4le();
                _ramdiskAddr = m_io.ReadU4le();
                _lenSecond = m_io.ReadU4le();
                _secondAddr = m_io.ReadU4le();
                _tagsAddr = m_io.ReadU4le();
                _pageSize = m_io.ReadU4le();
                if (!( ((_pageSize == 2048) || (_pageSize == 4096) || (_pageSize == 8192) || (_pageSize == 16384) || (_pageSize == 32768) || (_pageSize == 65536) || (_pageSize == 131072)) ))
                {
                    throw new ValidationNotAnyOfError(_pageSize, m_io, "/types/body_v0_v1_v2/seq/7");
                }
                _headerVersion = m_io.ReadU4le();
                _osVersion = new OsVersion(m_io, this, m_root);
                _name = System.Text.Encoding.GetEncoding("ASCII").GetString(KaitaiStream.BytesTerminate(m_io.ReadBytes(16), 0, false));
                _cmdline = System.Text.Encoding.GetEncoding("ASCII").GetString(KaitaiStream.BytesTerminate(m_io.ReadBytes(512), 0, false));
                _id = m_io.ReadBytes(32);
                _extraCmdline = KaitaiStream.BytesTerminate(m_io.ReadBytes(1024), 0, false);
                if ( ((HeaderVersion == 1) || (HeaderVersion == 2)) ) {
                    _lenRecoveryDtbo = m_io.ReadU4le();
                }
                if ( ((HeaderVersion == 1) || (HeaderVersion == 2)) ) {
                    _ofsRecoveryDtbo = m_io.ReadU8le();
                }
                if ( ((HeaderVersion == 1) || (HeaderVersion == 2)) ) {
                    _lenHeader = m_io.ReadU4le();
                }
                if (HeaderVersion == 2) {
                    _lenDtb = m_io.ReadU4le();
                }
                if (HeaderVersion == 2) {
                    _dtbAddr = m_io.ReadU8le();
                }
                _headerPadding = m_io.ReadBytes(PageSize - M_Io.Pos);
                _kernelImg = new PaddedPart(LenKernel, PageSize, m_io, this, m_root);
                _ramdiskImg = new PaddedPart(LenRamdisk, PageSize, m_io, this, m_root);
                _secondImg = new PaddedPart(LenSecond, PageSize, m_io, this, m_root);
                if (HeaderVersion > 8) {
                    _dtImg = new PaddedPart(HeaderVersion, PageSize, m_io, this, m_root);
                }
                if ( (( ((HeaderVersion == 1) || (HeaderVersion == 2)) ) && (LenRecoveryDtbo != 0)) ) {
                    _recoveryDtboOffsetCheck = m_io.ReadBytes(0);
                    {
                        byte[] M_ = _recoveryDtboOffsetCheck;
                        if (!(M_Io.Pos == OfsRecoveryDtbo))
                        {
                            throw new ValidationExprError(_recoveryDtboOffsetCheck, m_io, "/types/body_v0_v1_v2/seq/24");
                        }
                    }
                }
                if ( ((HeaderVersion == 1) || (HeaderVersion == 2)) ) {
                    _recoveryDtboImg = new PaddedPart(LenRecoveryDtbo, PageSize, m_io, this, m_root);
                }
                if (HeaderVersion == 2) {
                    _dtbImg = new PaddedPart(LenDtb, PageSize, m_io, this, m_root);
                }
            }
            private uint _lenKernel;
            private uint _kernelAddr;
            private uint _lenRamdisk;
            private uint _ramdiskAddr;
            private uint _lenSecond;
            private uint _secondAddr;
            private uint _tagsAddr;
            private uint _pageSize;
            private uint _headerVersion;
            private OsVersion _osVersion;
            private string _name;
            private string _cmdline;
            private byte[] _id;
            private byte[] _extraCmdline;
            private uint? _lenRecoveryDtbo;
            private ulong? _ofsRecoveryDtbo;
            private uint? _lenHeader;
            private uint? _lenDtb;
            private ulong? _dtbAddr;
            private byte[] _headerPadding;
            private PaddedPart _kernelImg;
            private PaddedPart _ramdiskImg;
            private PaddedPart _secondImg;
            private PaddedPart _dtImg;
            private byte[] _recoveryDtboOffsetCheck;
            private PaddedPart _recoveryDtboImg;
            private PaddedPart _dtbImg;
            private AndroidImg m_root;
            private AndroidImg m_parent;
            public uint LenKernel { get { return _lenKernel; } }
            public uint KernelAddr { get { return _kernelAddr; } }
            public uint LenRamdisk { get { return _lenRamdisk; } }
            public uint RamdiskAddr { get { return _ramdiskAddr; } }
            public uint LenSecond { get { return _lenSecond; } }
            public uint SecondAddr { get { return _secondAddr; } }
            public uint TagsAddr { get { return _tagsAddr; } }

            /// <summary>
            /// The header and each part start at a multiple of the page size, as
            /// the [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#69)
            /// says (&quot;all entities are page_size aligned in flash&quot;).
            /// </summary>
            public uint PageSize { get { return _pageSize; } }

            /// <summary>
            /// Header version (0, 1 or 2). In the variant with a device tree image
            /// (`dt_img`), this field contains the size of that image (`dt_size`)
            /// instead. This Kaitai Struct implementation takes values above 8 as
            /// such a size.
            /// </summary>
            public uint HeaderVersion { get { return _headerVersion; } }

            /// <summary>
            /// OS version (`major`.`minor`.`patch`) and security patch level
            /// (`year`-`month`), packed into 32 bits as the
            /// [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#99)
            /// describes.
            /// 
            /// `os_version` is zero if `mkbootimg.py` is given neither an OS
            /// version nor a patch level (both
            /// [default to 0](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#528)).
            /// </summary>
            public OsVersion OsVersion { get { return _osVersion; } }
            public string Name { get { return _name; } }
            public string Cmdline { get { return _cmdline; } }

            /// <summary>
            /// AOSP's `mkbootimg.py`
            /// [stores a SHA-1 hash](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#229)
            /// of all parts and their sizes in this field. The hash is padded with
            /// zeros to 32 bytes.
            /// 
            /// Other tools may store something else. The
            /// [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#121)
            /// lists &quot;timestamp / checksum / sha1 / etc&quot;, and osm0sis's `mkbootimg`
            /// can store a
            /// [SHA-256 hash](https://github.com/osm0sis/mkbootimg/blob/2375c167cbcb10d1ea2c357b7f0a90625462f9be/mkbootimg.c#L150)
            /// instead.
            /// </summary>
            public byte[] Id { get { return _id; } }

            /// <summary>
            /// Continuation of `cmdline`. Only the bytes before the first null byte
            /// are kept, or all 1024 bytes if there is none.
            /// 
            /// It's read as bytes and not as text because some images have
            /// non-ASCII bytes in this field. For example, TWRP images for the
            /// recovery partition of the Barnes &amp; Noble Nook Tablet, such as
            /// [`twrp-3.0.0-0-acclaim.img`](https://dl.twrp.me/acclaim/twrp-3.0.0-0-acclaim.img.html)
            /// ([archived image](https://web.archive.org/web/20261210185130/https://dl.twrp.me/acclaim/twrp-3.0.0-0-acclaim.img)),
            /// have 1024 `FF` bytes in this field. The field was
            /// [added in 2013](https://android.googlesource.com/platform/system/core/+/d35ce3563b4d86702cec4c8f7031fb8a1c55cac2%5E%21/);
            /// before that, these bytes were part of the padding after the header.
            /// </summary>
            public byte[] ExtraCmdline { get { return _extraCmdline; } }
            public uint? LenRecoveryDtbo { get { return _lenRecoveryDtbo; } }
            public ulong? OfsRecoveryDtbo { get { return _ofsRecoveryDtbo; } }
            public uint? LenHeader { get { return _lenHeader; } }
            public uint? LenDtb { get { return _lenDtb; } }
            public ulong? DtbAddr { get { return _dtbAddr; } }
            public byte[] HeaderPadding { get { return _headerPadding; } }
            public PaddedPart KernelImg { get { return _kernelImg; } }
            public PaddedPart RamdiskImg { get { return _ramdiskImg; } }
            public PaddedPart SecondImg { get { return _secondImg; } }

            /// <summary>
            /// Device tree image, e.g. a Qualcomm
            /// [`QCDT`](https://git.codelinaro.org/clo/la/kernel/lk/-/blob/2fc1e3d6a9a4b89faabbd763e4a662965789f951/platform/msm_shared/include/dev_tree.h#L37)
            /// or a Samsung [`DTBH`](https://github.com/LineageOS/android_hardware_samsung/blob/66790eac14548304f400261bdd4fa9659b141a9c/dtbhtool/dtbimg.c#L285)
            /// table. For example, the TWRP image
            /// [`twrp-3.0.0-0-hima.img`](https://dl.twrp.me/hima/twrp-3.0.0-0-hima.img.html)
            /// ([archived image](https://web.archive.org/web/20261211152406/https://dl.twrp.me/hima/twrp-3.0.0-0-hima.img))
            /// for the HTC One M9 has a `QCDT` table.
            /// 
            /// Images with this field use a variant of the version 0 header, which
            /// has the size of the device tree image (`dt_size`) in place of
            /// `header_version`. Qualcomm's LK bootloader
            /// [declares `dt_size`](https://git.codelinaro.org/clo/la/kernel/lk/-/blob/2fc1e3d6a9a4b89faabbd763e4a662965789f951/app/aboot/bootimg.h#L60-66)
            /// when built without `OSVERSION_IN_BOOTIMAGE`, and it
            /// [reads the device tree image right after the second stage](https://git.codelinaro.org/clo/la/kernel/lk/-/blob/2fc1e3d6a9a4b89faabbd763e4a662965789f951/app/aboot/aboot.c#L2038).
            /// [`mkbootimg.py --dt`](https://github.com/LineageOS/android_system_tools_mkbootimg/blob/68697756a3ad6a2f123534b21ad55b9d4a97f0b5/mkbootimg.py#L222)
            /// of LineageOS 22.2 and osm0sis's
            /// [`mkbootimg --dt`](https://github.com/osm0sis/mkbootimg/blob/2375c167cbcb10d1ea2c357b7f0a90625462f9be/mkbootimg.c#L446)
            /// write this variant.
            /// </summary>
            public PaddedPart DtImg { get { return _dtImg; } }
            public byte[] RecoveryDtboOffsetCheck { get { return _recoveryDtboOffsetCheck; } }

            /// <summary>
            /// Recovery DTBO or ACPIO image: a device tree or ACPI overlay image.
            /// Recovery images of non-A/B devices need it, as the
            /// [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#157)
            /// says. When such a device boots into recovery, the bootloader
            /// [can load this overlay](https://source.android.com/docs/core/architecture/bootloader/recovery-images).
            /// </summary>
            public PaddedPart RecoveryDtboImg { get { return _recoveryDtboImg; } }
            public PaddedPart DtbImg { get { return _dtbImg; } }
            public AndroidImg M_Root { get { return m_root; } }
            public AndroidImg M_Parent { get { return m_parent; } }
        }

        /// <remarks>
        /// Reference: <a href="https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#218">Git tag "android-17.0.0_r2"</a>
        /// </remarks>
        /// <remarks>
        /// Reference: <a href="https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#324">Git tag "android-17.0.0_r2"</a>
        /// </remarks>
        public partial class BodyV3V4 : KaitaiStruct
        {
            public static BodyV3V4 FromFile(string fileName)
            {
                return new BodyV3V4(new KaitaiStream(fileName));
            }

            public BodyV3V4(KaitaiStream p__io, AndroidImg p__parent = null, AndroidImg p__root = null) : base(p__io)
            {
                m_parent = p__parent;
                m_root = p__root;
                _read();
            }
            private void _read()
            {
                __raw_header = m_io.ReadBytes(4096 - 8);
                var io___raw_header = new KaitaiStream(__raw_header);
                _header = new HeaderV3V4(io___raw_header, this, m_root);
                _kernelImg = new PaddedPart(Header.LenKernel, 4096, m_io, this, m_root);
                _ramdiskImg = new PaddedPart(Header.LenRamdisk, 4096, m_io, this, m_root);
                if (Header.HeaderVersion > 3) {
                    _bootSignature = new PaddedPart(Header.LenSignature, 4096, m_io, this, m_root);
                }
            }
            private HeaderV3V4 _header;
            private PaddedPart _kernelImg;
            private PaddedPart _ramdiskImg;
            private PaddedPart _bootSignature;
            private AndroidImg m_root;
            private AndroidImg m_parent;
            private byte[] __raw_header;
            public HeaderV3V4 Header { get { return _header; } }
            public PaddedPart KernelImg { get { return _kernelImg; } }
            public PaddedPart RamdiskImg { get { return _ramdiskImg; } }

            /// <summary>
            /// Boot signature declared in the header.
            /// 
            /// In GKI boot images signed with the
            /// [deprecated `--gki_signing_*` options](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#552)
            /// of `mkbootimg.py`, the boot signature is an AVB vbmeta image that
            /// [certifies](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#597)
            /// the header, the kernel and the ramdisk.
            /// 
            /// The header is written and certified before the signature exists, so
            /// `mkbootimg.py` declares a
            /// [fixed size of 4096 bytes](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#138)
            /// and [fills the rest of the signature with zeros](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#609).
            /// 
            /// `mkbootimg.py` from Android 12 declares these 4096 bytes in
            /// [every version 4 image](https://android.googlesource.com/platform/system/tools/mkbootimg/+/865de6aa00d3e8523e832747921fb86f387e1954/mkbootimg.py#129)
            /// and [writes only zeros](https://android.googlesource.com/platform/system/tools/mkbootimg/+/865de6aa00d3e8523e832747921fb86f387e1954/mkbootimg.py#580)
            /// if no signing key is given, e.g. in TWRP recovery images. Since
            /// Android 13, `mkbootimg.py`
            /// [declares no boot signature](https://android.googlesource.com/platform/system/tools/mkbootimg/+/6cb944b82c819b691bc21d8228e155f1db07a446/mkbootimg.py#136)
            /// in unsigned images.
            /// </summary>
            public PaddedPart BootSignature { get { return _bootSignature; } }
            public AndroidImg M_Root { get { return m_root; } }
            public AndroidImg M_Parent { get { return m_parent; } }
            public byte[] M_RawHeader { get { return __raw_header; } }
        }

        /// <remarks>
        /// Reference: <a href="https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#263">Git tag "android-17.0.0_r2"</a>
        /// </remarks>
        /// <remarks>
        /// Reference: <a href="https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#413">Git tag "android-17.0.0_r2"</a>
        /// </remarks>
        public partial class HeaderV3V4 : KaitaiStruct
        {
            public static HeaderV3V4 FromFile(string fileName)
            {
                return new HeaderV3V4(new KaitaiStream(fileName));
            }

            public HeaderV3V4(KaitaiStream p__io, AndroidImg.BodyV3V4 p__parent = null, AndroidImg p__root = null) : base(p__io)
            {
                m_parent = p__parent;
                m_root = p__root;
                _read();
            }
            private void _read()
            {
                _lenKernel = m_io.ReadU4le();
                _lenRamdisk = m_io.ReadU4le();
                _osVersion = new OsVersion(m_io, this, m_root);
                _lenHeader = m_io.ReadU4le();
                _reserved = m_io.ReadBytes(16);
                _headerVersion = m_io.ReadU4le();
                _cmdline = System.Text.Encoding.GetEncoding("ASCII").GetString(KaitaiStream.BytesTerminate(m_io.ReadBytes(1536), 0, false));
                if (HeaderVersion > 3) {
                    _lenSignature = m_io.ReadU4le();
                }
            }
            private uint _lenKernel;
            private uint _lenRamdisk;
            private OsVersion _osVersion;
            private uint _lenHeader;
            private byte[] _reserved;
            private uint _headerVersion;
            private string _cmdline;
            private uint? _lenSignature;
            private AndroidImg m_root;
            private AndroidImg.BodyV3V4 m_parent;
            public uint LenKernel { get { return _lenKernel; } }
            public uint LenRamdisk { get { return _lenRamdisk; } }

            /// <summary>
            /// OS version and security patch level, as in versions 0 to 2.
            /// 
            /// GKI boot images from Android 13 on set `os_version` to zero, as
            /// [documented](https://source.android.com/docs/core/architecture/kernel/gki-android13-5_10-release-builds#boot-image-os-version-spl)
            /// for GKI releases. Device builds store the OS version and the security
            /// patch level in AVB properties instead.
            /// </summary>
            public OsVersion OsVersion { get { return _osVersion; } }
            public uint LenHeader { get { return _lenHeader; } }
            public byte[] Reserved { get { return _reserved; } }
            public uint HeaderVersion { get { return _headerVersion; } }
            public string Cmdline { get { return _cmdline; } }
            public uint? LenSignature { get { return _lenSignature; } }
            public AndroidImg M_Root { get { return m_root; } }
            public AndroidImg.BodyV3V4 M_Parent { get { return m_parent; } }
        }
        public partial class OsVersion : KaitaiStruct
        {
            public static OsVersion FromFile(string fileName)
            {
                return new OsVersion(new KaitaiStream(fileName));
            }

            public OsVersion(KaitaiStream p__io, KaitaiStruct p__parent = null, AndroidImg p__root = null) : base(p__io)
            {
                m_parent = p__parent;
                m_root = p__root;
                f_major = false;
                f_minor = false;
                f_month = false;
                f_patch = false;
                f_year = false;
                _read();
            }
            private void _read()
            {
                _version = m_io.ReadU4le();
            }
            private bool f_major;
            private int _major;
            public int Major
            {
                get
                {
                    if (f_major)
                        return _major;
                    f_major = true;
                    _major = (int) (Version >> 25 & 127);
                    return _major;
                }
            }
            private bool f_minor;
            private int _minor;
            public int Minor
            {
                get
                {
                    if (f_minor)
                        return _minor;
                    f_minor = true;
                    _minor = (int) (Version >> 18 & 127);
                    return _minor;
                }
            }
            private bool f_month;
            private int _month;
            public int Month
            {
                get
                {
                    if (f_month)
                        return _month;
                    f_month = true;
                    _month = (int) (Version & 15);
                    return _month;
                }
            }
            private bool f_patch;
            private int _patch;
            public int Patch
            {
                get
                {
                    if (f_patch)
                        return _patch;
                    f_patch = true;
                    _patch = (int) (Version >> 11 & 127);
                    return _patch;
                }
            }
            private bool f_year;
            private int _year;
            public int Year
            {
                get
                {
                    if (f_year)
                        return _year;
                    f_year = true;
                    _year = (int) ((Version >> 4 & 127) + 2000);
                    return _year;
                }
            }
            private uint _version;
            private AndroidImg m_root;
            private KaitaiStruct m_parent;
            public uint Version { get { return _version; } }
            public AndroidImg M_Root { get { return m_root; } }
            public KaitaiStruct M_Parent { get { return m_parent; } }
        }
        public partial class PaddedPart : KaitaiStruct
        {
            public PaddedPart(uint p_lenData, uint p_pageSize, KaitaiStream p__io, KaitaiStruct p__parent = null, AndroidImg p__root = null) : base(p__io)
            {
                m_parent = p__parent;
                m_root = p__root;
                _lenData = p_lenData;
                _pageSize = p_pageSize;
                _read();
            }
            private void _read()
            {
                _data = m_io.ReadBytes(LenData);
                _padding = m_io.ReadBytes(KaitaiStream.Mod(PageSize - KaitaiStream.Mod(LenData, PageSize), PageSize));
            }
            private byte[] _data;
            private byte[] _padding;
            private uint _lenData;
            private uint _pageSize;
            private AndroidImg m_root;
            private KaitaiStruct m_parent;
            public byte[] Data { get { return _data; } }
            public byte[] Padding { get { return _padding; } }
            public uint LenData { get { return _lenData; } }
            public uint PageSize { get { return _pageSize; } }
            public AndroidImg M_Root { get { return m_root; } }
            public KaitaiStruct M_Parent { get { return m_parent; } }
        }
        private bool f_headerVersion;
        private uint _headerVersion;
        public uint HeaderVersion
        {
            get
            {
                if (f_headerVersion)
                    return _headerVersion;
                f_headerVersion = true;
                long _pos = m_io.Pos;
                m_io.Seek(40);
                _headerVersion = m_io.ReadU4le();
                {
                    uint M_ = _headerVersion;
                    if (!( ((M_ <= 4) || (M_ > 8)) ))
                    {
                        throw new ValidationExprError(_headerVersion, m_io, "/instances/header_version");
                    }
                }
                m_io.Seek(_pos);
                return _headerVersion;
            }
        }
        private byte[] _magic;
        private KaitaiStruct _body;
        private AndroidImg m_root;
        private KaitaiStruct m_parent;
        public byte[] Magic { get { return _magic; } }
        public KaitaiStruct Body { get { return _body; } }
        public AndroidImg M_Root { get { return m_root; } }
        public KaitaiStruct M_Parent { get { return m_parent; } }
    }
}
