// This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

using System.Collections.Generic;

namespace Kaitai
{

    /// <summary>
    /// A **Reolink PAK** file is a firmware update for Reolink IP cameras, NVRs and
    /// home hubs. It contains images of flash partitions, such as a boot loader, a
    /// kernel and file systems. The section table says where each image is in the
    /// file, and the partition table says where it goes on the device.
    /// 
    /// This Kaitai Struct implementation requires each non-empty section to have
    /// the same name as the partition with the same index. For empty sections, it
    /// doesn't compare the names, because in all known files they have no name,
    /// while most of their partitions have one (such as `NOUSE`). As far as we
    /// know, Reolink's updater checks the names too, but if they differ, it only
    /// skips writing the partition instead of rejecting the file.
    /// 
    /// There are two variants, with 32-bit or 64-bit fields in the header and the
    /// section table (see `is_64`). The partition table is the same in both. Files
    /// of either variant start with `13 59 72 32` or `23 59 72 32` (see `magic`).
    /// 
    /// &quot;Known files&quot; in the `doc`s of this Kaitai Struct implementation are the 723
    /// different PAK files examined for it in December 2026:
    /// 
    /// * 719 PAK files: all those that the links in
    ///   [reolink-fw-archive 2026.11.04](https://github.com/AT0myks/reolink-fw-archive/blob/15eb44c3c9d6b904f0f83e6787a106096832a709/pak_info.json)
    ///   lead to, except those available only after a login or on Google Drive,
    ///   MediaFire or Dropbox,
    /// * the 3 PAK files in
    ///   [platima/reolink-firmwares](https://github.com/platima/reolink-firmwares/tree/6038642749f0d69edfb4dc02ab252421c497f298)
    ///   that reolink-fw-archive doesn't list,
    /// * the Swann NVR8-7400 firmware from
    ///   [a discussion in reolink-fw-archive](https://github.com/AT0myks/reolink-fw-archive/discussions/17).
    /// 
    /// The links in reolink-fw-archive also lead to 112 `.paks` files, which have
    /// a different format and aren't counted.
    /// 
    /// The statements in the `doc`s about known files can be checked with just the
    /// size and the first 4 KiB of each file, which contain the header and both
    /// tables. The Reolink model names in the `doc`s are as in `pak_info.json` of
    /// reolink-fw-archive.
    /// 
    /// Some devices of the brand Swann use the same format.
    /// [pakler](https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/README.md?plain=1#L3-L4)
    /// is made for &quot;`.pak` firmware files used by Swann and Reolink devices&quot;, and
    /// the Swann NVR8-7400 firmware among the known files is a 32-bit PAK file.
    /// </summary>
    /// <remarks>
    /// Reference: <a href="https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/pakler/structure.py#L37-L146">Source</a>
    /// </remarks>
    public partial class ReolinkPak : KaitaiStruct
    {
        public static ReolinkPak FromFile(string fileName)
        {
            return new ReolinkPak(new KaitaiStream(fileName));
        }

        public ReolinkPak(KaitaiStream p__io, KaitaiStruct p__parent = null, ReolinkPak p__root = null) : base(p__io)
        {
            m_parent = p__parent;
            m_root = p__root ?? this;
            f_headerCrc32 = false;
            f_is64 = false;
            f_isOfflineFw = false;
            f_lenFile = false;
            f_numSections = false;
            f_ofsFirstSection = false;
            f_ofsSectionData = false;
            f_ofsSections = false;
            _read();
        }
        private void _read()
        {
            _magic = m_io.ReadBytes(4);
            if (!( (((KaitaiStream.ByteArrayCompare(_magic, new byte[] { 19, 89, 114, 50 }) == 0)) || ((KaitaiStream.ByteArrayCompare(_magic, new byte[] { 35, 89, 114, 50 }) == 0))) ))
            {
                throw new ValidationNotAnyOfError(_magic, m_io, "/seq/0");
            }
            {
                bool on = Is64;
                if (on == true)
                {
                    _header = new Header64(m_io, this, m_root);
                }
                else
                {
                    _header = new Header32(m_io, this, m_root);
                }
            }
            _sections = new List<Section>();
            for (var i = 0; i < NumSections; i++)
            {
                _sections.Add(new Section((i != 0 ? Sections[i - 1].OfsEnd : OfsSectionData), m_io, this, m_root));
            }
            _partitions = new List<Partition>();
            for (var i = 0; i < NumSections; i++)
            {
                _partitions.Add(new Partition(Sections[i].Name, Sections[i].LenSection, m_io, this, m_root));
            }
            if (Is64) {
                _padding = m_io.ReadBytes(OfsSectionData - M_Io.Pos);
            }
        }
        public partial class Header32 : KaitaiStruct
        {
            public static Header32 FromFile(string fileName)
            {
                return new Header32(new KaitaiStream(fileName));
            }

            public Header32(KaitaiStream p__io, ReolinkPak p__parent = null, ReolinkPak p__root = null) : base(p__io)
            {
                m_parent = p__parent;
                m_root = p__root;
                _read();
            }
            private void _read()
            {
                _crc32 = m_io.ReadU4le();
                _type = m_io.ReadU1();
                _boardType = m_io.ReadU1();
                _reserved = m_io.ReadBytes(2);
            }
            private uint _crc32;
            private byte _type;
            private byte _boardType;
            private byte[] _reserved;
            private ReolinkPak m_root;
            private ReolinkPak m_parent;

            /// <summary>
            /// A CRC-32 like zlib's, but with the initial value 0 and no final XOR.
            /// In Python, it's `zlib.crc32(data, 0xffffffff) ^ 0xffffffff`, because
            /// `zlib.crc32` inverts both its `value` argument and its result. In
            /// this expression, `data` consists of, in this order:
            /// 
            /// 1. the bytes from `ofs_section_data` to the end of the file (to
            ///    `len_file` in all known files),
            /// 2. the bytes `02 00 00 00` in place of `type`, `board_type` and
            ///    `reserved`,
            /// 3. the section table, from the start of `sections` to the start of
            ///    `partitions`.
            /// 
            /// It doesn't cover `magic`, `crc32`, the stored values of `type`,
            /// `board_type` and `reserved`, or the partition table.
            /// 
            /// Instead of `02 00 00 00`,
            /// [the unpacker in hn/reolink-camera](https://github.com/hn/reolink-camera/blob/c21a26aed2b1544a55d214be4417a640ef8116f9/unpack-novatek-firmware.pl#L115-L126)
            /// hashes the stored `type` and `reserved`, with a zero byte in place of
            /// `board_type`. This gives the same CRC, because `type` is 2 and
            /// `reserved` is zero in all known files.
            /// </summary>
            public uint Crc32 { get { return _crc32; } }

            /// <summary>
            /// Its value is 2 in all known files. As far as we know, Reolink's
            /// updater doesn't check it.
            /// </summary>
            public byte Type { get { return _type; } }

            /// <summary>
            /// The board type of the devices that the file is for. As far as we
            /// know, Reolink's updater rejects the file unless this is 1 or the
            /// device's board type, which is built into the updater. No known file
            /// has the value 1.
            /// 
            /// This number isn't the `board_type` in `pak_info.json` of
            /// reolink-fw-archive, a string such as `IPC_51516M5M`. The two don't
            /// correspond one to one: files with different strings there can have
            /// the same number here, and files with the same string there can have
            /// different numbers here.
            /// </summary>
            public byte BoardType { get { return _boardType; } }

            /// <summary>
            /// These bytes are zero in all known files. As far as we know,
            /// Reolink's updater doesn't check them.
            /// </summary>
            public byte[] Reserved { get { return _reserved; } }
            public ReolinkPak M_Root { get { return m_root; } }
            public ReolinkPak M_Parent { get { return m_parent; } }
        }
        public partial class Header64 : KaitaiStruct
        {
            public static Header64 FromFile(string fileName)
            {
                return new Header64(new KaitaiStream(fileName));
            }

            public Header64(KaitaiStream p__io, ReolinkPak p__parent = null, ReolinkPak p__root = null) : base(p__io)
            {
                m_parent = p__parent;
                m_root = p__root;
                _read();
            }
            private void _read()
            {
                _magicHigh = m_io.ReadBytes(4);
                if (!((KaitaiStream.ByteArrayCompare(_magicHigh, new byte[] { 0, 0, 0, 0 }) == 0)))
                {
                    throw new ValidationNotEqualError(new byte[] { 0, 0, 0, 0 }, _magicHigh, m_io, "/types/header64/seq/0");
                }
                _crc32 = m_io.ReadU4le();
                _crc32High = m_io.ReadBytes(4);
                if (!((KaitaiStream.ByteArrayCompare(_crc32High, new byte[] { 0, 0, 0, 0 }) == 0)))
                {
                    throw new ValidationNotEqualError(new byte[] { 0, 0, 0, 0 }, _crc32High, m_io, "/types/header64/seq/2");
                }
                _type = m_io.ReadU1();
                _boardType = m_io.ReadU1();
                _reserved = m_io.ReadBytes(6);
            }
            private byte[] _magicHigh;
            private uint _crc32;
            private byte[] _crc32High;
            private byte _type;
            private byte _boardType;
            private byte[] _reserved;
            private ReolinkPak m_root;
            private ReolinkPak m_parent;

            /// <summary>
            /// Four zero bytes, by which the value instance `is_64` recognizes
            /// 64-bit files.
            /// [pakler](https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/pakler/structure.py#L60-L65)
            /// reads `magic` and these four bytes as the low and high halves of one
            /// 64-bit little-endian magic.
            /// </summary>
            public byte[] MagicHigh { get { return _magicHigh; } }

            /// <summary>
            /// Like `&lt;header32&gt;.crc32`, except that `type`, `board_type` and
            /// `reserved` together have 8 bytes here, so the CRC is computed with
            /// the 8 bytes `02 00 00 00 00 00 00 00` in their place. It doesn't
            /// cover `magic_high`, `crc32_high` or `padding` either.
            /// 
            /// [pakler](https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/pakler/__init__.py#L115-L116)
            /// hashes `02 00 00 00` instead of `02 00 00 00 00 00 00 00`, so the
            /// CRC that it computes for a 64-bit file doesn't match `crc32`.
            /// </summary>
            public uint Crc32 { get { return _crc32; } }

            /// <summary>
            /// The upper half of the 8-byte CRC field, after `crc32`. As far as we
            /// know, Reolink's updater compares all 8 bytes with the 32-bit CRC, so
            /// these four bytes must be zero, as they are in all known files.
            /// </summary>
            public byte[] Crc32High { get { return _crc32High; } }

            /// <summary>
            /// Like `&lt;header32&gt;.type`.
            /// </summary>
            public byte Type { get { return _type; } }

            /// <summary>
            /// Like `&lt;header32&gt;.board_type`.
            /// </summary>
            public byte BoardType { get { return _boardType; } }

            /// <summary>
            /// Like `&lt;header32&gt;.reserved`.
            /// </summary>
            public byte[] Reserved { get { return _reserved; } }
            public ReolinkPak M_Root { get { return m_root; } }
            public ReolinkPak M_Parent { get { return m_parent; } }
        }
        public partial class Partition : KaitaiStruct
        {
            public Partition(string p_sectionName, ulong p_lenSection, KaitaiStream p__io, ReolinkPak p__parent = null, ReolinkPak p__root = null) : base(p__io)
            {
                m_parent = p__parent;
                m_root = p__root;
                _sectionName = p_sectionName;
                _lenSection = p_lenSection;
                _read();
            }
            private void _read()
            {
                _name = System.Text.Encoding.GetEncoding("ASCII").GetString(KaitaiStream.BytesTerminate(m_io.ReadBytes(32), 0, false));
                {
                    string M_ = _name;
                    if (!( ((LenSection == 0) || (M_ == SectionName)) ))
                    {
                        throw new ValidationExprError(_name, m_io, "/types/partition/seq/0");
                    }
                }
                _ofsPartition = m_io.ReadU4le();
                _mtd = System.Text.Encoding.GetEncoding("ASCII").GetString(KaitaiStream.BytesTerminate(m_io.ReadBytes(32), 0, false));
                _startAddress = m_io.ReadU4le();
                _lenPartition = m_io.ReadU4le();
            }
            private string _name;
            private uint _ofsPartition;
            private string _mtd;
            private uint _startAddress;
            private uint _lenPartition;
            private string _sectionName;
            private ulong _lenSection;
            private ReolinkPak m_root;
            private ReolinkPak m_parent;
            public string Name { get { return _name; } }

            /// <summary>
            /// An offset on the device, equal to `start_address` in all known files
            /// except 15. In these, `ofs_partition` and `start_address` differ only
            /// for the partition `para`, whose section is empty. As far as we know,
            /// Reolink's updater writes the data at `start_address` and only prints
            /// `ofs_partition`.
            /// </summary>
            public uint OfsPartition { get { return _ofsPartition; } }

            /// <summary>
            /// The path of an MTD device, such as `/dev/mtd12`, or an empty string.
            /// As far as we know, Reolink's updater falls back to this device if its
            /// own search finds no MTD device (see `start_address`).
            /// </summary>
            public string Mtd { get { return _mtd; } }

            /// <summary>
            /// As far as we know, Reolink's updater writes the data of the section
            /// with the same index as this partition at this offset in the largest
            /// MTD device that it finds. If it finds none, it uses the MTD device
            /// `mtd`.
            /// 
            /// The partition `ptzmcu` is an exception: as far as we know, the
            /// updater doesn't write its section, but waits for another program to
            /// update the microcontroller of the pan-tilt-zoom (PTZ) unit. In all
            /// 422 known files with a partition `ptzmcu`, its `start_address` is
            /// 0xFFFFFFFF, including the 42 where its section isn't empty.
            /// </summary>
            public uint StartAddress { get { return _startAddress; } }
            public uint LenPartition { get { return _lenPartition; } }
            public string SectionName { get { return _sectionName; } }
            public ulong LenSection { get { return _lenSection; } }
            public ReolinkPak M_Root { get { return m_root; } }
            public ReolinkPak M_Parent { get { return m_parent; } }
        }
        public partial class Section : KaitaiStruct
        {
            public Section(ulong p_prevOfsEnd, KaitaiStream p__io, ReolinkPak p__parent = null, ReolinkPak p__root = null) : base(p__io)
            {
                m_parent = p__parent;
                m_root = p__root;
                _prevOfsEnd = p_prevOfsEnd;
                f_ofsEnd = false;
                f_section = false;
                _read();
            }
            private void _read()
            {
                _name = System.Text.Encoding.GetEncoding("ASCII").GetString(KaitaiStream.BytesTerminate(m_io.ReadBytes(32), 0, false));
                _version = System.Text.Encoding.GetEncoding("ASCII").GetString(KaitaiStream.BytesTerminate(m_io.ReadBytes(24), 0, false));
                {
                    bool on = M_Root.Is64;
                    if (on == true)
                    {
                        _ofsSection = m_io.ReadU8le();
                    }
                    else
                    {
                        _ofsSection = m_io.ReadU4le();
                    }
                }
                if (!( ((_ofsSection == PrevOfsEnd) || (_ofsSection == 0)) ))
                {
                    throw new ValidationNotAnyOfError(_ofsSection, m_io, "/types/section/seq/2");
                }
                {
                    bool on = M_Root.Is64;
                    if (on == true)
                    {
                        _lenSection = m_io.ReadU8le();
                    }
                    else
                    {
                        _lenSection = m_io.ReadU4le();
                    }
                }
                {
                    ulong M_ = _lenSection;
                    if (!( ((M_ == 0) || (OfsSection != 0)) ))
                    {
                        throw new ValidationExprError(_lenSection, m_io, "/types/section/seq/3");
                    }
                }
            }
            private bool f_ofsEnd;
            private ulong _ofsEnd;

            /// <summary>
            /// The offset where the next non-empty section must start: the end of
            /// this section, or `prev_ofs_end` if this section is empty.
            /// </summary>
            public ulong OfsEnd
            {
                get
                {
                    if (f_ofsEnd)
                        return _ofsEnd;
                    f_ofsEnd = true;
                    _ofsEnd = (ulong) ((LenSection != 0 ? ((ulong) (OfsSection + LenSection)) : PrevOfsEnd));
                    return _ofsEnd;
                }
            }
            private bool f_section;
            private byte[] _section;

            /// <summary>
            /// The data of the section, for the partition with the same index.
            /// </summary>
            public byte[] Section
            {
                get
                {
                    if (f_section)
                        return _section;
                    f_section = true;
                    KaitaiStream io = M_Root.M_Io;
                    long _pos = io.Pos;
                    io.Seek(OfsSection);
                    _section = io.ReadBytes(LenSection);
                    io.Seek(_pos);
                    return _section;
                }
            }
            private string _name;
            private string _version;
            private ulong _ofsSection;
            private ulong _lenSection;
            private ulong _prevOfsEnd;
            private ReolinkPak m_root;
            private ReolinkPak m_parent;
            public string Name { get { return _name; } }

            /// <summary>
            /// In known files, it's an empty string in empty sections and
            /// `v1.0.0.1` or `v1.0.0.0` in most others, so it isn't the version of
            /// the firmware. Most of the exceptions, such as `v1.0.0.30`, are in
            /// sections of the partition `ptzmcu`.
            /// </summary>
            public string Version { get { return _version; } }

            /// <summary>
            /// A non-empty section must start where the previous non-empty section
            /// ends. The first non-empty section must start at `ofs_section_data`,
            /// right after the tables and `padding`. An empty section must have
            /// either the `ofs_section` that a non-empty section in its place would
            /// have, or 0. Both occur in known files, but never in the same file.
            /// The first section can't have the offset 0 even if it is empty (see
            /// `ofs_first_section`).
            /// 
            /// [pakler](https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/pakler/__init__.py#L125-L127)
            /// reads each section from its `ofs_section` without such checks, so it
            /// would accept files with gaps between sections, overlapping sections or
            /// sections in another order, but no such file is known.
            /// </summary>
            public ulong OfsSection { get { return _ofsSection; } }

            /// <summary>
            /// A section with `len_section` 0 is empty. A non-empty section can't
            /// start at offset 0, where `magic` is.
            /// </summary>
            public ulong LenSection { get { return _lenSection; } }
            public ulong PrevOfsEnd { get { return _prevOfsEnd; } }
            public ReolinkPak M_Root { get { return m_root; } }
            public ReolinkPak M_Parent { get { return m_parent; } }
        }
        private bool f_headerCrc32;
        private uint _headerCrc32;

        /// <summary>
        /// The 4 bytes at offset 4 as an integer, read before `header` so that
        /// `is_64` can tell 32-bit and 64-bit files apart. These bytes are
        /// `&lt;header32&gt;.crc32` in 32-bit files and `&lt;header64&gt;.magic_high` in 64-bit
        /// files.
        /// </summary>
        public uint HeaderCrc32
        {
            get
            {
                if (f_headerCrc32)
                    return _headerCrc32;
                f_headerCrc32 = true;
                long _pos = m_io.Pos;
                m_io.Seek(4);
                _headerCrc32 = m_io.ReadU4le();
                m_io.Seek(_pos);
                return _headerCrc32;
            }
        }
        private bool f_is64;
        private bool _is64;

        /// <summary>
        /// True for 64-bit files, recognized by the four zero bytes at offset 4
        /// (`&lt;header64&gt;.magic_high`). In 32-bit files, these bytes are
        /// `&lt;header32&gt;.crc32`, so a 32-bit file whose CRC is 0 would be taken for a
        /// 64-bit file. The chance that the CRC of a file is 0 is about 1 in 4.3
        /// billion (`2**32`).
        /// </summary>
        public bool Is64
        {
            get
            {
                if (f_is64)
                    return _is64;
                f_is64 = true;
                _is64 = (bool) (HeaderCrc32 == 0);
                return _is64;
            }
        }
        private bool f_isOfflineFw;
        private bool _isOfflineFw;

        /// <summary>
        /// Whether the file starts with `23 59 72 32` instead of `13 59 72 32`.
        /// 
        /// Reolink's updater `update` takes an argument that its usage message calls
        /// `offline_fw`. If this argument isn't 0, `update` accepts only files with
        /// `23 59 72 32`, and otherwise only files with `13 59 72 32`. As far as we
        /// know, `offline_fw` is 1 on devices whose firmware has the setting
        /// `offline_product=&quot;1&quot;` in its configuration file `dvr.xml`, and 0 on all
        /// others.
        /// 
        /// Known files with `23 59 72 32` are for models such as &quot;Duo Series P750&quot;,
        /// which runs on the same hardware as &quot;Reolink Duo 3 PoE&quot; (whose files have
        /// `13 59 72 32`). These are probably the models sold in brick-and-mortar
        /// retail stores, hence &quot;offline&quot;.
        /// </summary>
        public bool IsOfflineFw
        {
            get
            {
                if (f_isOfflineFw)
                    return _isOfflineFw;
                f_isOfflineFw = true;
                _isOfflineFw = (bool) ((KaitaiStream.ByteArrayCompare(Magic, new byte[] { 35, 89, 114, 50 }) == 0));
                return _isOfflineFw;
            }
        }
        private bool f_lenFile;
        private ulong _lenFile;

        /// <summary>
        /// The expected file size, computed from the section table: the end of the
        /// last non-empty section. All known files have exactly this size.
        /// 
        /// This Kaitai Struct implementation stops parsing after the tables (and
        /// `padding`) and reads the data of each section (`&lt;section&gt;.section`)
        /// lazily, i.e. only on demand. Without reading the data, you can use this
        /// expected file size to check whether the file has been truncated, to
        /// carve the file out of a larger one, etc.
        /// </summary>
        public ulong LenFile
        {
            get
            {
                if (f_lenFile)
                    return _lenFile;
                f_lenFile = true;
                _lenFile = (ulong) (Sections[Sections.Count - 1].OfsEnd);
                return _lenFile;
            }
        }
        private bool f_numSections;
        private ulong _numSections;

        /// <summary>
        /// The number of entries in each of the two tables, from 7 to 15 in known
        /// files.
        /// 
        /// The number isn't stored in the file. As far as we know, Reolink's updater
        /// on each device has it built in and always reads that many entries of each
        /// table.
        /// 
        /// This Kaitai Struct implementation derives the number from the
        /// `ofs_section` of the first section (`ofs_first_section`), so the first
        /// section must start right after the tables (and `padding`). In all known
        /// files, the first section starts there and isn't empty.
        /// </summary>
        public ulong NumSections
        {
            get
            {
                if (f_numSections)
                    return _numSections;
                f_numSections = true;
                _numSections = (ulong) (((ulong) ((OfsFirstSection - OfsSections) / ((Is64 ? 72 : 64) + 76))));
                return _numSections;
            }
        }
        private bool f_ofsFirstSection;
        private ulong _ofsFirstSection;

        /// <summary>
        /// The `ofs_section` of the first entry in `sections`. In the entry, it
        /// comes after `name` (32 bytes) and `version` (24 bytes).
        /// 
        /// There must be room for at least one entry of each table between `header`
        /// and the first section. Otherwise, `num_sections` would be below 1, and
        /// such data isn't a PAK file.
        /// </summary>
        public ulong OfsFirstSection
        {
            get
            {
                if (f_ofsFirstSection)
                    return _ofsFirstSection;
                f_ofsFirstSection = true;
                long _pos = m_io.Pos;
                m_io.Seek((OfsSections + 32) + 24);
                {
                    bool on = Is64;
                    if (on == true)
                    {
                        _ofsFirstSection = m_io.ReadU8le();
                    }
                    else
                    {
                        _ofsFirstSection = m_io.ReadU4le();
                    }
                }
                if (!(_ofsFirstSection >= (OfsSections + (Is64 ? 72 : 64)) + 76))
                {
                    throw new ValidationLessThanError((OfsSections + (Is64 ? 72 : 64)) + 76, _ofsFirstSection, m_io, "/instances/ofs_first_section");
                }
                m_io.Seek(_pos);
                return _ofsFirstSection;
            }
        }
        private bool f_ofsSectionData;
        private ulong _ofsSectionData;

        /// <summary>
        /// The offset where the first non-empty section must start, right after the
        /// tables and `padding`.
        /// </summary>
        public ulong OfsSectionData
        {
            get
            {
                if (f_ofsSectionData)
                    return _ofsSectionData;
                f_ofsSectionData = true;
                _ofsSectionData = (ulong) (((ulong) (OfsSections + (Is64 ? (72 + 76) * NumSections + 4 * KaitaiStream.Mod(NumSections, 2) : (64 + 76) * NumSections))));
                return _ofsSectionData;
            }
        }
        private bool f_ofsSections;
        private int _ofsSections;

        /// <summary>
        /// The offset where the section table (`sections`) starts, after `magic`
        /// and `header`.
        /// </summary>
        public int OfsSections
        {
            get
            {
                if (f_ofsSections)
                    return _ofsSections;
                f_ofsSections = true;
                _ofsSections = (int) (4 + (Is64 ? 20 : 8));
                return _ofsSections;
            }
        }
        private byte[] _magic;
        private KaitaiStruct _header;
        private List<Section> _sections;
        private List<Partition> _partitions;
        private byte[] _padding;
        private ReolinkPak m_root;
        private KaitaiStruct m_parent;

        /// <summary>
        /// Most known files start with `13 59 72 32`. Files with `23 59 72 32` have
        /// the same layout. Reolink's updater accepts only one of the two, depending
        /// on one of its arguments (see `is_offline_fw`).
        /// </summary>
        public byte[] Magic { get { return _magic; } }
        public KaitaiStruct Header { get { return _header; } }
        public List<Section> Sections { get { return _sections; } }
        public List<Partition> Partitions { get { return _partitions; } }

        /// <summary>
        /// In 64-bit files, padding to an offset that is a multiple of 8: 4 bytes if
        /// the number of sections is odd, otherwise none. Its bytes are zero in all
        /// known files.
        /// </summary>
        public byte[] Padding { get { return _padding; } }
        public ReolinkPak M_Root { get { return m_root; } }
        public KaitaiStruct M_Parent { get { return m_parent; } }
    }
}
