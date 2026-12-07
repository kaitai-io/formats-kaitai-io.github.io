// This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

using System.Collections.Generic;

namespace Kaitai
{

    /// <summary>
    /// A **DFU (Device Firmware Upgrade) file** contains firmware for a USB
    /// device that supports DFU, the USB device class for firmware updates.
    /// Host tools such as [dfu-util](https://dfu-util.sourceforge.net/)
    /// and [fwupd](https://github.com/fwupd/fwupd)
    /// check the file and write the firmware to the device. STM32
    /// microcontrollers, System76 Launch keyboards and the Flipper Zero are
    /// among the devices updated this way.
    /// 
    /// This Kaitai Struct implementation parses two DFU formats, both with the
    /// `.dfu` extension:
    /// 
    /// * A **plain DFU file** is the firmware followed by the DFU suffix. The
    ///   suffix contains the USB vendor ID and product ID of the device to be
    ///   updated and ends with a CRC.
    /// * **DfuSe** is an extension of DFU by STMicroelectronics (ST). A DfuSe file
    ///   starts with a prefix that begins with `DfuSe`. Then come the targets,
    ///   which ST's specification UM0391
    ///   [calls images](https://rc.fdr.hu/UM0391.pdf#page=5).
    ///   Each target contains elements, and each element is a block of data with
    ///   its address on the device. The file ends with the same DFU suffix as a
    ///   plain DFU file.
    /// 
    /// A file that starts with `DfuSe` is parsed as a DfuSe file, and any other
    /// file as a plain DFU file. This implementation reads a DfuSe file from the
    /// start and stops right after the suffix, so a DfuSe file can also be parsed
    /// at the start of a larger stream, e.g. when carving the DfuSe file out of a
    /// larger file. In contrast, a plain DFU file has no length field at its
    /// start, so this implementation reads the suffix from the end of the stream.
    /// Therefore, a plain DFU file **must end where the stream ends**.
    /// 
    /// For plain DFU files, this implementation checks the `UFD` signature and
    /// that `len_suffix` is at least 16 and at most the file size, as dfu-util
    /// does. There are two differences from dfu-util:
    /// 
    /// * The CRC isn't checked.
    /// * `dfu_version` must be 0x0100, as DFU 1.1 specifies. dfu-util accepts
    ///   any value.
    /// 
    /// For DfuSe files, this Kaitai Struct implementation checks what ST's own
    /// reader (the `STDFUFiles` library of ST's DfuSe Demo) checks, with these
    /// differences:
    /// 
    /// * The CRC isn't checked.
    /// * ST's reader takes the suffix from the last 16 bytes of the file, while
    ///   this Kaitai Struct implementation reads the suffix right after the last
    ///   target. ST's reader therefore rejects a file with extra bytes after the
    ///   suffix, but this implementation ignores such bytes. Extra bytes between
    ///   the last target and the suffix are the opposite case: ST's reader
    ///   doesn't notice them, but this implementation rejects them.
    /// * `len_file`, `len_elements` and `has_name_raw` are checked, although ST's
    ///   reader doesn't check them.
    /// * Target names are decoded as ASCII, so in some Kaitai Struct target
    ///   languages (e.g. Python), a name with a byte above 0x7F would fail to
    ///   parse.
    /// 
    /// UM0391 says that the fields of the
    /// [prefix](https://rc.fdr.hu/UM0391.pdf#page=4)
    /// and of the
    /// [targets and elements](https://rc.fdr.hu/UM0391.pdf#page=6)
    /// are big-endian. However, ST's own code, dfu-util, fwupd and all files
    /// examined use little-endian, and so does this Kaitai Struct implementation.
    /// 
    /// Test files:
    /// 
    /// * &lt;https://github.com/STMicroelectronics/STM32CubeF0/blob/693b250128d3505fe0ecf00c6271e2fa1d38f74f/Projects/STM32F072B-Discovery/Applications/USB_Device/DFU_Standalone/Binary/STM32F072B-Discovery_SysTick_0x08007000.dfu&gt; -
    ///   a DfuSe file from ST's examples for the STM32F072B-Discovery board.
    /// * &lt;https://micropython.org/download/ESPRUINO_PICO/&gt; - DfuSe files with
    ///   MicroPython for the Espruino Pico board. The download pages of many
    ///   other STM32 boards have such files too.
    /// * &lt;https://github.com/particle-iot/device-os/releases/download/spark_11/core-firmware.dfu&gt; -
    ///   a plain DFU file with the firmware for Particle's Core board.
    /// * &lt;https://github.com/fwupd/fwupd-test-firmware/tree/e4ed048a3d5bbd1f1df08702052277959cca7e80/ci-tests/plugins/dfu/tests&gt; -
    ///   fwupd's plain DFU test files.
    /// </summary>
    /// <remarks>
    /// Reference: <a href="https://www.usb.org/sites/default/files/DFU_1.1.pdf#page=40">USB DFU 1.1, Appendix B "DFU File Suffix"</a>
    /// </remarks>
    /// <remarks>
    /// Reference: <a href="https://rc.fdr.hu/UM0391.pdf">UM0391 "DfuSe File Format Specification" (ST, Rev 1)</a>
    /// </remarks>
    /// <remarks>
    /// Reference: <a href="https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/STDFUFiles/DFUFILE.CPP">ST's DfuSe reader and writer (DfuSe Demo V3.0.6, mirrored by Gadgetoid)</a>
    /// </remarks>
    /// <remarks>
    /// Reference: <a href="https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_file.c">dfu-util's DFU file reader (Git tag "v0.11")</a>
    /// </remarks>
    public partial class Dfu : KaitaiStruct
    {
        public static Dfu FromFile(string fileName)
        {
            return new Dfu(new KaitaiStream(fileName));
        }

        public Dfu(KaitaiStream p__io, KaitaiStruct p__parent = null, Dfu p__root = null) : base(p__io)
        {
            m_parent = p__parent;
            m_root = p__root ?? this;
            f_bytesLookahead = false;
            f_isDfuse = false;
            f_lenSuffixAtEnd = false;
            _read();
        }
        private void _read()
        {
            if (IsDfuse) {
                _dfuse = new Dfuse(m_io, this, m_root);
            }
            if (!(IsDfuse)) {
                _firmware = m_io.ReadBytes(M_Io.Size - LenSuffixAtEnd);
            }
            _suffix = new Suffix(IsDfuse, m_io, this, m_root);
        }

        /// <summary>
        /// The DfuSe prefix (`DFUPREFIX` in UM0391 and ST's code) and the
        /// targets.
        /// </summary>
        public partial class Dfuse : KaitaiStruct
        {
            public static Dfuse FromFile(string fileName)
            {
                return new Dfuse(new KaitaiStream(fileName));
            }

            public Dfuse(KaitaiStream p__io, Dfu p__parent = null, Dfu p__root = null) : base(p__io)
            {
                m_parent = p__parent;
                m_root = p__root;
                _read();
            }
            private void _read()
            {
                _magic = m_io.ReadBytes(5);
                if (!((KaitaiStream.ByteArrayCompare(_magic, new byte[] { 68, 102, 117, 83, 101 }) == 0)))
                {
                    throw new ValidationNotEqualError(new byte[] { 68, 102, 117, 83, 101 }, _magic, m_io, "/types/dfuse/seq/0");
                }
                _version = m_io.ReadU1();
                if (!(_version == 1))
                {
                    throw new ValidationNotEqualError(1, _version, m_io, "/types/dfuse/seq/1");
                }
                _lenFile = m_io.ReadU4le();
                _numTargets = m_io.ReadU1();
                _targets = new List<Target>();
                for (var i = 0; i < NumTargets; i++)
                {
                    _targets.Add(new Target(m_io, this, m_root));
                }
                __unnamed5 = m_io.ReadBytes(0);
                {
                    byte[] M_ = __unnamed5;
                    if (!( ((LenFile == M_Io.Pos) || (LenFile == M_Io.Pos + 16)) ))
                    {
                        throw new ValidationExprError(__unnamed5, m_io, "/types/dfuse/seq/5");
                    }
                }
            }
            private byte[] _magic;
            private byte _version;
            private uint _lenFile;
            private byte _numTargets;
            private List<Target> _targets;
            private byte[] __unnamed5;
            private Dfu m_root;
            private Dfu m_parent;
            public byte[] Magic { get { return _magic; } }
            public byte Version { get { return _version; } }

            /// <summary>
            /// Length of the file, either with or without the 16-byte suffix
            /// (writers differ).
            /// </summary>
            public uint LenFile { get { return _lenFile; } }
            public byte NumTargets { get { return _numTargets; } }
            public List<Target> Targets { get { return _targets; } }
            public byte[] Unnamed_5 { get { return __unnamed5; } }
            public Dfu M_Root { get { return m_root; } }
            public Dfu M_Parent { get { return m_parent; } }
        }
        public partial class Element : KaitaiStruct
        {
            public static Element FromFile(string fileName)
            {
                return new Element(new KaitaiStream(fileName));
            }

            public Element(KaitaiStream p__io, Dfu.Target p__parent = null, Dfu p__root = null) : base(p__io)
            {
                m_parent = p__parent;
                m_root = p__root;
                _read();
            }
            private void _read()
            {
                _address = m_io.ReadU4le();
                _lenData = m_io.ReadU4le();
                _data = m_io.ReadBytes(LenData);
            }
            private uint _address;
            private uint _lenData;
            private byte[] _data;
            private Dfu m_root;
            private Dfu.Target m_parent;

            /// <summary>
            /// Address on the device where `data` is written.
            /// </summary>
            public uint Address { get { return _address; } }
            public uint LenData { get { return _lenData; } }
            public byte[] Data { get { return _data; } }
            public Dfu M_Root { get { return m_root; } }
            public Dfu.Target M_Parent { get { return m_parent; } }
        }
        public partial class Suffix : KaitaiStruct
        {
            public Suffix(bool p_isDfuse, KaitaiStream p__io, Dfu p__parent = null, Dfu p__root = null) : base(p__io)
            {
                m_parent = p__parent;
                m_root = p__root;
                _isDfuse = p_isDfuse;
                _read();
            }
            private void _read()
            {
                if (!(IsDfuse)) {
                    _extra = m_io.ReadBytes(M_Parent.LenSuffixAtEnd - 16);
                }
                _firmwareVersion = m_io.ReadU2le();
                _productId = m_io.ReadU2le();
                _vendorId = m_io.ReadU2le();
                _dfuVersion = m_io.ReadU2le();
                if (!(_dfuVersion == (IsDfuse ? 282 : 256)))
                {
                    throw new ValidationNotEqualError((IsDfuse ? 282 : 256), _dfuVersion, m_io, "/types/suffix/seq/4");
                }
                _magic = m_io.ReadBytes(3);
                if (!((KaitaiStream.ByteArrayCompare(_magic, new byte[] { 85, 70, 68 }) == 0)))
                {
                    throw new ValidationNotEqualError(new byte[] { 85, 70, 68 }, _magic, m_io, "/types/suffix/seq/5");
                }
                _lenSuffix = m_io.ReadU1();
                if (!(_lenSuffix == (IsDfuse ? 16 : M_Parent.LenSuffixAtEnd)))
                {
                    throw new ValidationNotEqualError((IsDfuse ? 16 : M_Parent.LenSuffixAtEnd), _lenSuffix, m_io, "/types/suffix/seq/6");
                }
                _crc32 = m_io.ReadU4le();
            }
            private byte[] _extra;
            private ushort _firmwareVersion;
            private ushort _productId;
            private ushort _vendorId;
            private ushort _dfuVersion;
            private byte[] _magic;
            private byte _lenSuffix;
            private uint _crc32;
            private bool _isDfuse;
            private Dfu m_root;
            private Dfu m_parent;

            /// <summary>
            /// Fields that vendors or later revisions of DFU add before the
            /// standard fields of the suffix, as
            /// [DFU 1.1](https://www.usb.org/sites/default/files/DFU_1.1.pdf#page=40)
            /// allows. fwupd's test file
            /// [`metadata.dfu`](https://github.com/fwupd/fwupd-test-firmware/blob/e4ed048a3d5bbd1f1df08702052277959cca7e80/ci-tests/plugins/dfu/tests/metadata.dfu)
            /// has 13 bytes here.
            /// </summary>
            public byte[] Extra { get { return _extra; } }

            /// <summary>
            /// Version of the firmware as a BCD number, or 0xFFFF if none is
            /// given.
            /// </summary>
            public ushort FirmwareVersion { get { return _firmwareVersion; } }

            /// <summary>
            /// USB product ID of the device to be updated, or 0xFFFF for any
            /// product of the vendor.
            /// </summary>
            public ushort ProductId { get { return _productId; } }

            /// <summary>
            /// USB vendor ID of the device to be updated, or 0xFFFF for any
            /// device. Vendor and product IDs are listed at
            /// &lt;http://www.linux-usb.org/usb.ids&gt;.
            /// </summary>
            public ushort VendorId { get { return _vendorId; } }

            /// <summary>
            /// Version of the DFU specification: 0x0100 in plain DFU files and
            /// 0x011A in DfuSe files. dfu-util
            /// [calls 0x011A](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfuse.c#l758)
            /// &quot;DfuSe file version 1.1a&quot;.
            /// </summary>
            public ushort DfuVersion { get { return _dfuVersion; } }
            public byte[] Magic { get { return _magic; } }

            /// <summary>
            /// Length of the suffix, from `extra` (if any) to `crc32`.
            /// </summary>
            public byte LenSuffix { get { return _lenSuffix; } }

            /// <summary>
            /// CRC-32 of all bytes of the file before this field, without the
            /// final XOR of the usual CRC-32. In Python, this is
            /// `zlib.crc32(data) ^ 0xffffffff`, where `data` contains these bytes.
            /// 
            /// This Kaitai Struct implementation doesn't check the CRC.
            /// [ST's reader](https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/STDFUFiles/DFUFILE.CPP#L152),
            /// [dfu-util](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_file.c#l301)
            /// and
            /// [fwupd](https://github.com/fwupd/fwupd/blob/27be80ac78856aeb297d7ce7b0c6eead6682d6ec/libfwupdplugin/fu-dfu-firmware.c#L253-L264)
            /// do.
            /// </summary>
            public uint Crc32 { get { return _crc32; } }
            public bool IsDfuse { get { return _isDfuse; } }
            public Dfu M_Root { get { return m_root; } }
            public Dfu M_Parent { get { return m_parent; } }
        }

        /// <summary>
        /// The target prefix (`TARGETPREFIX` in ST's code) and the elements.
        /// UM0391 calls this a DFU image.
        /// </summary>
        public partial class Target : KaitaiStruct
        {
            public static Target FromFile(string fileName)
            {
                return new Target(new KaitaiStream(fileName));
            }

            public Target(KaitaiStream p__io, Dfu.Dfuse p__parent = null, Dfu p__root = null) : base(p__io)
            {
                m_parent = p__parent;
                m_root = p__root;
                f_hasName = false;
                f_ofsElements = false;
                _read();
            }
            private void _read()
            {
                _magic = m_io.ReadBytes(6);
                if (!((KaitaiStream.ByteArrayCompare(_magic, new byte[] { 84, 97, 114, 103, 101, 116 }) == 0)))
                {
                    throw new ValidationNotEqualError(new byte[] { 84, 97, 114, 103, 101, 116 }, _magic, m_io, "/types/target/seq/0");
                }
                _altSetting = m_io.ReadU1();
                _hasNameRaw = m_io.ReadU4le();
                if (!( ((_hasNameRaw == 0) || (_hasNameRaw == 1)) ))
                {
                    throw new ValidationNotAnyOfError(_hasNameRaw, m_io, "/types/target/seq/2");
                }
                if (HasName) {
                    _name = System.Text.Encoding.GetEncoding("ASCII").GetString(KaitaiStream.BytesTerminate(m_io.ReadBytes(255), 0, false));
                }
                if (!(HasName)) {
                    _unusedName = m_io.ReadBytes(255);
                }
                _lenElements = m_io.ReadU4le();
                _numElements = m_io.ReadU4le();
                if (OfsElements < 0) {
                    __unnamed7 = m_io.ReadBytes(0);
                }
                _elements = new List<Element>();
                for (var i = 0; i < NumElements; i++)
                {
                    _elements.Add(new Element(m_io, this, m_root));
                }
                __unnamed9 = m_io.ReadBytes(0);
                {
                    byte[] M_ = __unnamed9;
                    if (!(M_Io.Pos - OfsElements == LenElements))
                    {
                        throw new ValidationExprError(__unnamed9, m_io, "/types/target/seq/9");
                    }
                }
            }
            private bool f_hasName;
            private bool _hasName;
            public bool HasName
            {
                get
                {
                    if (f_hasName)
                        return _hasName;
                    f_hasName = true;
                    _hasName = (bool) (HasNameRaw != 0);
                    return _hasName;
                }
            }
            private bool f_ofsElements;
            private int _ofsElements;
            public int OfsElements
            {
                get
                {
                    if (f_ofsElements)
                        return _ofsElements;
                    f_ofsElements = true;
                    _ofsElements = (int) (M_Io.Pos);
                    return _ofsElements;
                }
            }
            private byte[] _magic;
            private byte _altSetting;
            private uint _hasNameRaw;
            private string _name;
            private byte[] _unusedName;
            private uint _lenElements;
            private uint _numElements;
            private byte[] __unnamed7;
            private List<Element> _elements;
            private byte[] __unnamed9;
            private Dfu m_root;
            private Dfu.Dfuse m_parent;
            public byte[] Magic { get { return _magic; } }

            /// <summary>
            /// Alternate setting of the device's DFU interface to use when writing
            /// the target.
            /// </summary>
            public byte AltSetting { get { return _altSetting; } }
            public uint HasNameRaw { get { return _hasNameRaw; } }

            /// <summary>
            /// Name of the target, e.g. `Flipper Zero F7` or `ST...`. The three
            /// dots are part of the name: `ST...` is the default name in
            /// [ST's DfuFileMgr](https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/DfuFileMgr/DfuFileMgrDlg.cpp#L53)
            /// and in dfu-util v0.11's
            /// [`dfuse-pack.py`](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/dfuse-pack.py#l17).
            /// 
            /// ST's tools write names in the Windows ANSI code page of the
            /// writer's system
            /// ([build settings](https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/DfuFileMgr/DfuFileMgr.vcxproj#L28-L51)).
            /// This Kaitai Struct implementation decodes names as ASCII, which all
            /// Windows ANSI code pages share. All names in the files examined are
            /// ASCII. In some Kaitai Struct target languages (e.g. Python), a name
            /// with a byte above 0x7F would fail to parse.
            /// 
            /// The name ends at the first null byte. ST's writer
            /// [leaves](https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/STDFUFiles/DFUFILE.CPP#L239)
            /// uninitialized bytes after it, which this implementation ignores.
            /// </summary>
            public string Name { get { return _name; } }

            /// <summary>
            /// The name field of a target without a name. Readers ignore it.
            /// </summary>
            public byte[] UnusedName { get { return _unusedName; } }

            /// <summary>
            /// Length of `elements` in bytes.
            /// </summary>
            public uint LenElements { get { return _lenElements; } }
            public uint NumElements { get { return _numElements; } }
            public byte[] Unnamed_7 { get { return __unnamed7; } }
            public List<Element> Elements { get { return _elements; } }
            public byte[] Unnamed_9 { get { return __unnamed9; } }
            public Dfu M_Root { get { return m_root; } }
            public Dfu.Dfuse M_Parent { get { return m_parent; } }
        }
        private bool f_bytesLookahead;
        private byte[] _bytesLookahead;
        public byte[] BytesLookahead
        {
            get
            {
                if (f_bytesLookahead)
                    return _bytesLookahead;
                f_bytesLookahead = true;
                long _pos = m_io.Pos;
                m_io.Seek(0);
                _bytesLookahead = m_io.ReadBytes(5);
                m_io.Seek(_pos);
                return _bytesLookahead;
            }
        }
        private bool f_isDfuse;
        private bool _isDfuse;
        public bool IsDfuse
        {
            get
            {
                if (f_isDfuse)
                    return _isDfuse;
                f_isDfuse = true;
                _isDfuse = (bool) ((KaitaiStream.ByteArrayCompare(BytesLookahead, new byte[] { 68, 102, 117, 83, 101 }) == 0));
                return _isDfuse;
            }
        }
        private bool f_lenSuffixAtEnd;
        private byte? _lenSuffixAtEnd;

        /// <summary>
        /// `&lt;suffix&gt;.len_suffix`, read from the end of a plain DFU file to find
        /// where the firmware ends.
        /// </summary>
        public byte? LenSuffixAtEnd
        {
            get
            {
                if (f_lenSuffixAtEnd)
                    return _lenSuffixAtEnd;
                f_lenSuffixAtEnd = true;
                if (!(IsDfuse)) {
                    long _pos = m_io.Pos;
                    m_io.Seek(M_Io.Size - 5);
                    _lenSuffixAtEnd = m_io.ReadU1();
                    if (!(_lenSuffixAtEnd >= 16))
                    {
                        throw new ValidationLessThanError(16, _lenSuffixAtEnd, m_io, "/instances/len_suffix_at_end");
                    }
                    if (!(_lenSuffixAtEnd <= M_Io.Size))
                    {
                        throw new ValidationGreaterThanError(M_Io.Size, _lenSuffixAtEnd, m_io, "/instances/len_suffix_at_end");
                    }
                    m_io.Seek(_pos);
                }
                return _lenSuffixAtEnd;
            }
        }
        private Dfuse _dfuse;
        private byte[] _firmware;
        private Suffix _suffix;
        private Dfu m_root;
        private KaitaiStruct m_parent;
        public Dfuse Dfuse { get { return _dfuse; } }

        /// <summary>
        /// The firmware. dfu-util
        /// [sends](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_load.c#l113)
        /// everything before the suffix to the device. Some devices expect a
        /// prefix of their own at the start of the firmware, e.g. TI Stellaris
        /// and NXP LPC microcontrollers. dfu-util's `dfu-prefix` tool
        /// [can add either of these prefixes](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_file.c#l381).
        /// This Kaitai Struct implementation leaves such a prefix in `firmware`.
        /// </summary>
        public byte[] Firmware { get { return _firmware; } }
        public Suffix Suffix { get { return _suffix; } }
        public Dfu M_Root { get { return m_root; } }
        public KaitaiStruct M_Parent { get { return m_parent; } }
    }
}
