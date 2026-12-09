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
    /// For versions 3 and 4, parsing ends where the parts declared in the header end,
    /// so the image can be carved out of a partition dump. Data appended after
    /// these parts isn't read, for example:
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
                bool on = HeaderVersion < 3;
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
                f_base = false;
                f_dtbImg = false;
                f_dtbOffset = false;
                f_kernelImg = false;
                f_kernelOffset = false;
                f_ramdiskImg = false;
                f_ramdiskOffset = false;
                f_recoveryDtboImg = false;
                f_secondImg = false;
                f_secondOffset = false;
                f_tagsOffset = false;
                _read();
            }
            private void _read()
            {
                _kernel = new Load(m_io, this, m_root);
                _ramdisk = new Load(m_io, this, m_root);
                _second = new Load(m_io, this, m_root);
                _tagsLoad = m_io.ReadU4le();
                _pageSize = m_io.ReadU4le();
                _headerVersion = m_io.ReadU4le();
                _osVersion = new OsVersion(m_io, this, m_root);
                _name = System.Text.Encoding.GetEncoding("ASCII").GetString(KaitaiStream.BytesTerminate(m_io.ReadBytes(16), 0, false));
                _cmdline = System.Text.Encoding.GetEncoding("ASCII").GetString(KaitaiStream.BytesTerminate(m_io.ReadBytes(512), 0, false));
                _sha = m_io.ReadBytes(32);
                _extraCmdline = System.Text.Encoding.GetEncoding("ASCII").GetString(KaitaiStream.BytesTerminate(m_io.ReadBytes(1024), 0, false));
                if (HeaderVersion > 0) {
                    _recoveryDtbo = new SizeOffset(m_io, this, m_root);
                }
                if (HeaderVersion > 0) {
                    _bootHeaderSize = m_io.ReadU4le();
                }
                if (HeaderVersion > 1) {
                    _dtb = new LoadLong(m_io, this, m_root);
                }
            }
            private bool f_base;
            private int _base;

            /// <summary>
            /// base loading address
            /// </summary>
            public int Base
            {
                get
                {
                    if (f_base)
                        return _base;
                    f_base = true;
                    _base = (int) (Kernel.Addr - 32768);
                    return _base;
                }
            }
            private bool f_dtbImg;
            private byte[] _dtbImg;
            public byte[] DtbImg
            {
                get
                {
                    if (f_dtbImg)
                        return _dtbImg;
                    f_dtbImg = true;
                    if ( ((HeaderVersion > 1) && (Dtb.Size > 0)) ) {
                        long _pos = m_io.Pos;
                        m_io.Seek((((((((PageSize + Kernel.Size) + Ramdisk.Size) + Second.Size) + RecoveryDtbo.Size) + PageSize) - 1) / PageSize) * PageSize);
                        _dtbImg = m_io.ReadBytes(Dtb.Size);
                        m_io.Seek(_pos);
                    }
                    return _dtbImg;
                }
            }
            private bool f_dtbOffset;
            private int? _dtbOffset;

            /// <summary>
            /// dtb offset from base
            /// </summary>
            public int? DtbOffset
            {
                get
                {
                    if (f_dtbOffset)
                        return _dtbOffset;
                    f_dtbOffset = true;
                    if (HeaderVersion > 1) {
                        _dtbOffset = (int) ((Dtb.Addr > 0 ? Dtb.Addr - Base : 0));
                    }
                    return _dtbOffset;
                }
            }
            private bool f_kernelImg;
            private byte[] _kernelImg;
            public byte[] KernelImg
            {
                get
                {
                    if (f_kernelImg)
                        return _kernelImg;
                    f_kernelImg = true;
                    long _pos = m_io.Pos;
                    m_io.Seek(PageSize);
                    _kernelImg = m_io.ReadBytes(Kernel.Size);
                    m_io.Seek(_pos);
                    return _kernelImg;
                }
            }
            private bool f_kernelOffset;
            private int _kernelOffset;

            /// <summary>
            /// kernel offset from base
            /// </summary>
            public int KernelOffset
            {
                get
                {
                    if (f_kernelOffset)
                        return _kernelOffset;
                    f_kernelOffset = true;
                    _kernelOffset = (int) (Kernel.Addr - Base);
                    return _kernelOffset;
                }
            }
            private bool f_ramdiskImg;
            private byte[] _ramdiskImg;
            public byte[] RamdiskImg
            {
                get
                {
                    if (f_ramdiskImg)
                        return _ramdiskImg;
                    f_ramdiskImg = true;
                    if (Ramdisk.Size > 0) {
                        long _pos = m_io.Pos;
                        m_io.Seek(((((PageSize + Kernel.Size) + PageSize) - 1) / PageSize) * PageSize);
                        _ramdiskImg = m_io.ReadBytes(Ramdisk.Size);
                        m_io.Seek(_pos);
                    }
                    return _ramdiskImg;
                }
            }
            private bool f_ramdiskOffset;
            private int _ramdiskOffset;

            /// <summary>
            /// ramdisk offset from base
            /// </summary>
            public int RamdiskOffset
            {
                get
                {
                    if (f_ramdiskOffset)
                        return _ramdiskOffset;
                    f_ramdiskOffset = true;
                    _ramdiskOffset = (int) ((Ramdisk.Addr > 0 ? Ramdisk.Addr - Base : 0));
                    return _ramdiskOffset;
                }
            }
            private bool f_recoveryDtboImg;
            private byte[] _recoveryDtboImg;
            public byte[] RecoveryDtboImg
            {
                get
                {
                    if (f_recoveryDtboImg)
                        return _recoveryDtboImg;
                    f_recoveryDtboImg = true;
                    if ( ((HeaderVersion > 0) && (RecoveryDtbo.Size > 0)) ) {
                        long _pos = m_io.Pos;
                        m_io.Seek(RecoveryDtbo.Offset);
                        _recoveryDtboImg = m_io.ReadBytes(RecoveryDtbo.Size);
                        m_io.Seek(_pos);
                    }
                    return _recoveryDtboImg;
                }
            }
            private bool f_secondImg;
            private byte[] _secondImg;
            public byte[] SecondImg
            {
                get
                {
                    if (f_secondImg)
                        return _secondImg;
                    f_secondImg = true;
                    if (Second.Size > 0) {
                        long _pos = m_io.Pos;
                        m_io.Seek((((((PageSize + Kernel.Size) + Ramdisk.Size) + PageSize) - 1) / PageSize) * PageSize);
                        _secondImg = m_io.ReadBytes(Second.Size);
                        m_io.Seek(_pos);
                    }
                    return _secondImg;
                }
            }
            private bool f_secondOffset;
            private int _secondOffset;

            /// <summary>
            /// 2nd bootloader offset from base
            /// </summary>
            public int SecondOffset
            {
                get
                {
                    if (f_secondOffset)
                        return _secondOffset;
                    f_secondOffset = true;
                    _secondOffset = (int) ((Second.Addr > 0 ? Second.Addr - Base : 0));
                    return _secondOffset;
                }
            }
            private bool f_tagsOffset;
            private int _tagsOffset;

            /// <summary>
            /// tags offset from base
            /// </summary>
            public int TagsOffset
            {
                get
                {
                    if (f_tagsOffset)
                        return _tagsOffset;
                    f_tagsOffset = true;
                    _tagsOffset = (int) (TagsLoad - Base);
                    return _tagsOffset;
                }
            }
            private Load _kernel;
            private Load _ramdisk;
            private Load _second;
            private uint _tagsLoad;
            private uint _pageSize;
            private uint _headerVersion;
            private OsVersion _osVersion;
            private string _name;
            private string _cmdline;
            private byte[] _sha;
            private string _extraCmdline;
            private SizeOffset _recoveryDtbo;
            private uint? _bootHeaderSize;
            private LoadLong _dtb;
            private AndroidImg m_root;
            private AndroidImg m_parent;
            public Load Kernel { get { return _kernel; } }
            public Load Ramdisk { get { return _ramdisk; } }
            public Load Second { get { return _second; } }
            public uint TagsLoad { get { return _tagsLoad; } }
            public uint PageSize { get { return _pageSize; } }
            public uint HeaderVersion { get { return _headerVersion; } }
            public OsVersion OsVersion { get { return _osVersion; } }
            public string Name { get { return _name; } }
            public string Cmdline { get { return _cmdline; } }
            public byte[] Sha { get { return _sha; } }
            public string ExtraCmdline { get { return _extraCmdline; } }
            public SizeOffset RecoveryDtbo { get { return _recoveryDtbo; } }
            public uint? BootHeaderSize { get { return _bootHeaderSize; } }
            public LoadLong Dtb { get { return _dtb; } }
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
                _kernelImg = m_io.ReadBytes(Header.LenKernel);
                _kernelPadding = m_io.ReadBytes(KaitaiStream.Mod(4096 - KaitaiStream.Mod(Header.LenKernel, 4096), 4096));
                _ramdiskImg = m_io.ReadBytes(Header.LenRamdisk);
                _ramdiskPadding = m_io.ReadBytes(KaitaiStream.Mod(4096 - KaitaiStream.Mod(Header.LenRamdisk, 4096), 4096));
                if (Header.HeaderVersion > 3) {
                    _bootSignature = m_io.ReadBytes(Header.LenSignature);
                }
                if (Header.HeaderVersion > 3) {
                    _bootSignaturePadding = m_io.ReadBytes(KaitaiStream.Mod(4096 - KaitaiStream.Mod(Header.LenSignature, 4096), 4096));
                }
            }
            private HeaderV3V4 _header;
            private byte[] _kernelImg;
            private byte[] _kernelPadding;
            private byte[] _ramdiskImg;
            private byte[] _ramdiskPadding;
            private byte[] _bootSignature;
            private byte[] _bootSignaturePadding;
            private AndroidImg m_root;
            private AndroidImg m_parent;
            private byte[] __raw_header;
            public HeaderV3V4 Header { get { return _header; } }
            public byte[] KernelImg { get { return _kernelImg; } }
            public byte[] KernelPadding { get { return _kernelPadding; } }
            public byte[] RamdiskImg { get { return _ramdiskImg; } }
            public byte[] RamdiskPadding { get { return _ramdiskPadding; } }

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
            public byte[] BootSignature { get { return _bootSignature; } }
            public byte[] BootSignaturePadding { get { return _bootSignaturePadding; } }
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
        public partial class Load : KaitaiStruct
        {
            public static Load FromFile(string fileName)
            {
                return new Load(new KaitaiStream(fileName));
            }

            public Load(KaitaiStream p__io, AndroidImg.BodyV0V1V2 p__parent = null, AndroidImg p__root = null) : base(p__io)
            {
                m_parent = p__parent;
                m_root = p__root;
                _read();
            }
            private void _read()
            {
                _size = m_io.ReadU4le();
                _addr = m_io.ReadU4le();
            }
            private uint _size;
            private uint _addr;
            private AndroidImg m_root;
            private AndroidImg.BodyV0V1V2 m_parent;
            public uint Size { get { return _size; } }
            public uint Addr { get { return _addr; } }
            public AndroidImg M_Root { get { return m_root; } }
            public AndroidImg.BodyV0V1V2 M_Parent { get { return m_parent; } }
        }
        public partial class LoadLong : KaitaiStruct
        {
            public static LoadLong FromFile(string fileName)
            {
                return new LoadLong(new KaitaiStream(fileName));
            }

            public LoadLong(KaitaiStream p__io, AndroidImg.BodyV0V1V2 p__parent = null, AndroidImg p__root = null) : base(p__io)
            {
                m_parent = p__parent;
                m_root = p__root;
                _read();
            }
            private void _read()
            {
                _size = m_io.ReadU4le();
                _addr = m_io.ReadU8le();
            }
            private uint _size;
            private ulong _addr;
            private AndroidImg m_root;
            private AndroidImg.BodyV0V1V2 m_parent;
            public uint Size { get { return _size; } }
            public ulong Addr { get { return _addr; } }
            public AndroidImg M_Root { get { return m_root; } }
            public AndroidImg.BodyV0V1V2 M_Parent { get { return m_parent; } }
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
        public partial class SizeOffset : KaitaiStruct
        {
            public static SizeOffset FromFile(string fileName)
            {
                return new SizeOffset(new KaitaiStream(fileName));
            }

            public SizeOffset(KaitaiStream p__io, AndroidImg.BodyV0V1V2 p__parent = null, AndroidImg p__root = null) : base(p__io)
            {
                m_parent = p__parent;
                m_root = p__root;
                _read();
            }
            private void _read()
            {
                _size = m_io.ReadU4le();
                _offset = m_io.ReadU8le();
            }
            private uint _size;
            private ulong _offset;
            private AndroidImg m_root;
            private AndroidImg.BodyV0V1V2 m_parent;
            public uint Size { get { return _size; } }
            public ulong Offset { get { return _offset; } }
            public AndroidImg M_Root { get { return m_root; } }
            public AndroidImg.BodyV0V1V2 M_Parent { get { return m_parent; } }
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
                if (!(_headerVersion <= 4))
                {
                    throw new ValidationGreaterThanError(4, _headerVersion, m_io, "/instances/header_version");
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
