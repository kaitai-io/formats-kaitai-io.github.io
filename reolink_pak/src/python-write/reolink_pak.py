# This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild
# type: ignore

import kaitaistruct
from kaitaistruct import ReadWriteKaitaiStruct, KaitaiStream, BytesIO


if getattr(kaitaistruct, 'API_VERSION', (0, 9)) < (0, 11):
    raise Exception("Incompatible Kaitai Struct Python API: 0.11 or later is required, but you have %s" % (kaitaistruct.__version__))

class ReolinkPak(ReadWriteKaitaiStruct):
    """A **Reolink PAK** file is a firmware update for Reolink IP cameras, NVRs and
    home hubs. It contains images of flash partitions, such as a boot loader, a
    kernel and file systems. The section table says where each image is in the
    file, and the partition table says where it goes on the device.
    
    This Kaitai Struct implementation requires each non-empty section to have
    the same name as the partition with the same index. For empty sections, it
    doesn't compare the names, because in all known files they have no name,
    while most of their partitions have one (such as `NOUSE`). As far as we
    know, Reolink's updater checks the names too, but if they differ, it only
    skips writing the partition instead of rejecting the file.
    
    There are two variants, with 32-bit or 64-bit fields in the header and the
    section table (see `is_64`). The partition table is the same in both. Files
    of either variant start with `13 59 72 32` or `23 59 72 32` (see `magic`).
    
    "Known files" in the `doc`s of this Kaitai Struct implementation are the 723
    different PAK files examined for it in December 2026:
    
    * 719 PAK files: all those that the links in
      [reolink-fw-archive 2026.11.04](https://github.com/AT0myks/reolink-fw-archive/blob/15eb44c3c9d6b904f0f83e6787a106096832a709/pak_info.json)
      lead to, except those available only after a login or on Google Drive,
      MediaFire or Dropbox,
    * the 3 PAK files in
      [platima/reolink-firmwares](https://github.com/platima/reolink-firmwares/tree/6038642749f0d69edfb4dc02ab252421c497f298)
      that reolink-fw-archive doesn't list,
    * the Swann NVR8-7400 firmware from
      [a discussion in reolink-fw-archive](https://github.com/AT0myks/reolink-fw-archive/discussions/17).
    
    The links in reolink-fw-archive also lead to 112 `.paks` files, which have
    a different format and aren't counted.
    
    The statements in the `doc`s about known files can be checked with just the
    size and the first 4 KiB of each file, which contain the header and both
    tables. The Reolink model names in the `doc`s are as in `pak_info.json` of
    reolink-fw-archive.
    
    Some devices of the brand Swann use the same format.
    [pakler](https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/README.md?plain=1#L3-L4)
    is made for "`.pak` firmware files used by Swann and Reolink devices", and
    the Swann NVR8-7400 firmware among the known files is a 32-bit PAK file.
    
    .. seealso::
       Source - https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/pakler/structure.py#L37-L146
    """
    def __init__(self, _io=None, _parent=None, _root=None):
        super(ReolinkPak, self).__init__(_io)
        self._parent = _parent
        self._root = _root or self
        self._should_write_header_crc32 = False
        self.header_crc32__enabled = True
        self._should_write_ofs_first_section = False
        self.ofs_first_section__enabled = True

    def _read(self):
        self.magic = self._io.read_bytes(4)
        if not  ((self.magic == b"\x13\x59\x72\x32") or (self.magic == b"\x23\x59\x72\x32")) :
            raise kaitaistruct.ValidationNotAnyOfError(self.magic, self._io, u"/seq/0")
        _on = self.is_64
        if _on == True:
            pass
            self.header = ReolinkPak.Header64(self._io, self, self._root)
            self.header._read()
        else:
            pass
            self.header = ReolinkPak.Header32(self._io, self, self._root)
            self.header._read()
        self.sections = []
        for i in range(self.num_sections):
            _t_sections = ReolinkPak.Section((self.sections[i - 1].ofs_end if i != 0 else self.ofs_section_data), self._io, self, self._root)
            try:
                _t_sections._read()
            finally:
                self.sections.append(_t_sections)

        self.partitions = []
        for i in range(self.num_sections):
            _t_partitions = ReolinkPak.Partition(self.sections[i].name, self.sections[i].len_section, self._io, self, self._root)
            try:
                _t_partitions._read()
            finally:
                self.partitions.append(_t_partitions)

        if self.is_64:
            pass
            self.padding = self._io.read_bytes(self.ofs_section_data - self._io.pos())

        self._dirty = False


    def _fetch_instances(self):
        pass
        _on = self.is_64
        if _on == True:
            pass
            self.header._fetch_instances()
        else:
            pass
            self.header._fetch_instances()
        for i in range(len(self.sections)):
            pass
            self.sections[i]._fetch_instances()

        for i in range(len(self.partitions)):
            pass
            self.partitions[i]._fetch_instances()

        if self.is_64:
            pass

        _ = self.header_crc32
        if hasattr(self, '_m_header_crc32'):
            pass

        _ = self.ofs_first_section
        if hasattr(self, '_m_ofs_first_section'):
            pass
            _on = self.is_64
            if _on == True:
                pass
            else:
                pass



    def _write__seq(self, io=None):
        super(ReolinkPak, self)._write__seq(io)
        self._should_write_header_crc32 = self.header_crc32__enabled
        self._should_write_ofs_first_section = self.ofs_first_section__enabled
        self._io.write_bytes(self.magic)
        _on = self.is_64
        if _on == True:
            pass
            if self.header._root != self._root:
                raise kaitaistruct.ConsistencyError(u"header", self._root, self.header._root)
            if self.header._parent != self:
                raise kaitaistruct.ConsistencyError(u"header", self, self.header._parent)
            self.header._write__seq(self._io)
        else:
            pass
            if self.header._root != self._root:
                raise kaitaistruct.ConsistencyError(u"header", self._root, self.header._root)
            if self.header._parent != self:
                raise kaitaistruct.ConsistencyError(u"header", self, self.header._parent)
            self.header._write__seq(self._io)
        if len(self.sections) != self.num_sections:
            raise kaitaistruct.ConsistencyError(u"sections", self.num_sections, len(self.sections))
        for i in range(len(self.sections)):
            pass
            if self.sections[i].prev_ofs_end != (self.sections[i - 1].ofs_end if i != 0 else self.ofs_section_data):
                raise kaitaistruct.ConsistencyError(u"sections", (self.sections[i - 1].ofs_end if i != 0 else self.ofs_section_data), self.sections[i].prev_ofs_end)
            self.sections[i]._write__seq(self._io)

        if len(self.partitions) != self.num_sections:
            raise kaitaistruct.ConsistencyError(u"partitions", self.num_sections, len(self.partitions))
        for i in range(len(self.partitions)):
            pass
            self.partitions[i]._write__seq(self._io)

        if self.is_64:
            pass
            if len(self.padding) != self.ofs_section_data - self._io.pos():
                raise kaitaistruct.ConsistencyError(u"padding", self.ofs_section_data - self._io.pos(), len(self.padding))
            self._io.write_bytes(self.padding)



    def _check(self):
        if len(self.magic) != 4:
            raise kaitaistruct.ConsistencyError(u"magic", 4, len(self.magic))
        if not  ((self.magic == b"\x13\x59\x72\x32") or (self.magic == b"\x23\x59\x72\x32")) :
            raise kaitaistruct.ValidationNotAnyOfError(self.magic, None, u"/seq/0")
        for i in range(len(self.sections)):
            pass
            if self.sections[i]._root != self._root:
                raise kaitaistruct.ConsistencyError(u"sections", self._root, self.sections[i]._root)
            if self.sections[i]._parent != self:
                raise kaitaistruct.ConsistencyError(u"sections", self, self.sections[i]._parent)

        for i in range(len(self.partitions)):
            pass
            if self.partitions[i]._root != self._root:
                raise kaitaistruct.ConsistencyError(u"partitions", self._root, self.partitions[i]._root)
            if self.partitions[i]._parent != self:
                raise kaitaistruct.ConsistencyError(u"partitions", self, self.partitions[i]._parent)
            if self.partitions[i].section_name != self.sections[i].name:
                raise kaitaistruct.ConsistencyError(u"partitions", self.sections[i].name, self.partitions[i].section_name)
            if self.partitions[i].len_section != self.sections[i].len_section:
                raise kaitaistruct.ConsistencyError(u"partitions", self.sections[i].len_section, self.partitions[i].len_section)

        if self.header_crc32__enabled:
            pass

        if self.ofs_first_section__enabled:
            pass

        self._dirty = False

    class Header32(ReadWriteKaitaiStruct):
        def __init__(self, _io=None, _parent=None, _root=None):
            super(ReolinkPak.Header32, self).__init__(_io)
            self._parent = _parent
            self._root = _root

        def _read(self):
            self.crc32 = self._io.read_u4le()
            self.type = self._io.read_u1()
            self.board_type = self._io.read_u1()
            self.reserved = self._io.read_bytes(2)
            self._dirty = False


        def _fetch_instances(self):
            pass


        def _write__seq(self, io=None):
            super(ReolinkPak.Header32, self)._write__seq(io)
            self._io.write_u4le(self.crc32)
            self._io.write_u1(self.type)
            self._io.write_u1(self.board_type)
            self._io.write_bytes(self.reserved)


        def _check(self):
            if len(self.reserved) != 2:
                raise kaitaistruct.ConsistencyError(u"reserved", 2, len(self.reserved))
            self._dirty = False


    class Header64(ReadWriteKaitaiStruct):
        def __init__(self, _io=None, _parent=None, _root=None):
            super(ReolinkPak.Header64, self).__init__(_io)
            self._parent = _parent
            self._root = _root

        def _read(self):
            self.magic_high = self._io.read_bytes(4)
            if not self.magic_high == b"\x00\x00\x00\x00":
                raise kaitaistruct.ValidationNotEqualError(b"\x00\x00\x00\x00", self.magic_high, self._io, u"/types/header64/seq/0")
            self.crc32 = self._io.read_u4le()
            self.crc32_high = self._io.read_bytes(4)
            if not self.crc32_high == b"\x00\x00\x00\x00":
                raise kaitaistruct.ValidationNotEqualError(b"\x00\x00\x00\x00", self.crc32_high, self._io, u"/types/header64/seq/2")
            self.type = self._io.read_u1()
            self.board_type = self._io.read_u1()
            self.reserved = self._io.read_bytes(6)
            self._dirty = False


        def _fetch_instances(self):
            pass


        def _write__seq(self, io=None):
            super(ReolinkPak.Header64, self)._write__seq(io)
            self._io.write_bytes(self.magic_high)
            self._io.write_u4le(self.crc32)
            self._io.write_bytes(self.crc32_high)
            self._io.write_u1(self.type)
            self._io.write_u1(self.board_type)
            self._io.write_bytes(self.reserved)


        def _check(self):
            if len(self.magic_high) != 4:
                raise kaitaistruct.ConsistencyError(u"magic_high", 4, len(self.magic_high))
            if not self.magic_high == b"\x00\x00\x00\x00":
                raise kaitaistruct.ValidationNotEqualError(b"\x00\x00\x00\x00", self.magic_high, None, u"/types/header64/seq/0")
            if len(self.crc32_high) != 4:
                raise kaitaistruct.ConsistencyError(u"crc32_high", 4, len(self.crc32_high))
            if not self.crc32_high == b"\x00\x00\x00\x00":
                raise kaitaistruct.ValidationNotEqualError(b"\x00\x00\x00\x00", self.crc32_high, None, u"/types/header64/seq/2")
            if len(self.reserved) != 6:
                raise kaitaistruct.ConsistencyError(u"reserved", 6, len(self.reserved))
            self._dirty = False


    class Partition(ReadWriteKaitaiStruct):
        def __init__(self, section_name, len_section, _io=None, _parent=None, _root=None):
            super(ReolinkPak.Partition, self).__init__(_io)
            self._parent = _parent
            self._root = _root
            self.section_name = section_name
            self.len_section = len_section

        def _read(self):
            self.name = (KaitaiStream.bytes_terminate(self._io.read_bytes(32), 0, False)).decode(u"ASCII")
            _ = self.name
            if not  ((self.len_section == 0) or (_ == self.section_name)) :
                raise kaitaistruct.ValidationExprError(self.name, self._io, u"/types/partition/seq/0")
            self.ofs_partition = self._io.read_u4le()
            self.mtd = (KaitaiStream.bytes_terminate(self._io.read_bytes(32), 0, False)).decode(u"ASCII")
            self.start_address = self._io.read_u4le()
            self.len_partition = self._io.read_u4le()
            self._dirty = False


        def _fetch_instances(self):
            pass


        def _write__seq(self, io=None):
            super(ReolinkPak.Partition, self)._write__seq(io)
            self._io.write_bytes_limit((self.name).encode(u"ASCII"), 32, 0, 0)
            self._io.write_u4le(self.ofs_partition)
            self._io.write_bytes_limit((self.mtd).encode(u"ASCII"), 32, 0, 0)
            self._io.write_u4le(self.start_address)
            self._io.write_u4le(self.len_partition)


        def _check(self):
            if len((self.name).encode(u"ASCII")) > 32:
                raise kaitaistruct.ConsistencyError(u"name", 32, len((self.name).encode(u"ASCII")))
            if KaitaiStream.byte_array_index_of((self.name).encode(u"ASCII"), 0) != -1:
                raise kaitaistruct.ConsistencyError(u"name", -1, KaitaiStream.byte_array_index_of((self.name).encode(u"ASCII"), 0))
            _ = self.name
            if not  ((self.len_section == 0) or (_ == self.section_name)) :
                raise kaitaistruct.ValidationExprError(self.name, None, u"/types/partition/seq/0")
            if len((self.mtd).encode(u"ASCII")) > 32:
                raise kaitaistruct.ConsistencyError(u"mtd", 32, len((self.mtd).encode(u"ASCII")))
            if KaitaiStream.byte_array_index_of((self.mtd).encode(u"ASCII"), 0) != -1:
                raise kaitaistruct.ConsistencyError(u"mtd", -1, KaitaiStream.byte_array_index_of((self.mtd).encode(u"ASCII"), 0))
            self._dirty = False


    class Section(ReadWriteKaitaiStruct):
        def __init__(self, prev_ofs_end, _io=None, _parent=None, _root=None):
            super(ReolinkPak.Section, self).__init__(_io)
            self._parent = _parent
            self._root = _root
            self.prev_ofs_end = prev_ofs_end
            self._should_write_section = False
            self.section__enabled = True

        def _read(self):
            self.name = (KaitaiStream.bytes_terminate(self._io.read_bytes(32), 0, False)).decode(u"ASCII")
            self.version = (KaitaiStream.bytes_terminate(self._io.read_bytes(24), 0, False)).decode(u"ASCII")
            _on = self._root.is_64
            if _on == True:
                pass
                self.ofs_section = self._io.read_u8le()
            else:
                pass
                self.ofs_section = self._io.read_u4le()
            if not  ((self.ofs_section == self.prev_ofs_end) or (self.ofs_section == 0)) :
                raise kaitaistruct.ValidationNotAnyOfError(self.ofs_section, self._io, u"/types/section/seq/2")
            _on = self._root.is_64
            if _on == True:
                pass
                self.len_section = self._io.read_u8le()
            else:
                pass
                self.len_section = self._io.read_u4le()
            _ = self.len_section
            if not  ((_ == 0) or (self.ofs_section != 0)) :
                raise kaitaistruct.ValidationExprError(self.len_section, self._io, u"/types/section/seq/3")
            self._dirty = False


        def _fetch_instances(self):
            pass
            _on = self._root.is_64
            if _on == True:
                pass
            else:
                pass
            _on = self._root.is_64
            if _on == True:
                pass
            else:
                pass
            _ = self.section
            if hasattr(self, '_m_section'):
                pass



        def _write__seq(self, io=None):
            super(ReolinkPak.Section, self)._write__seq(io)
            self._should_write_section = self.section__enabled
            self._io.write_bytes_limit((self.name).encode(u"ASCII"), 32, 0, 0)
            self._io.write_bytes_limit((self.version).encode(u"ASCII"), 24, 0, 0)
            _on = self._root.is_64
            if _on == True:
                pass
                self._io.write_u8le(self.ofs_section)
            else:
                pass
                self._io.write_u4le(self.ofs_section)
            _on = self._root.is_64
            if _on == True:
                pass
                self._io.write_u8le(self.len_section)
            else:
                pass
                self._io.write_u4le(self.len_section)


        def _check(self):
            if len((self.name).encode(u"ASCII")) > 32:
                raise kaitaistruct.ConsistencyError(u"name", 32, len((self.name).encode(u"ASCII")))
            if KaitaiStream.byte_array_index_of((self.name).encode(u"ASCII"), 0) != -1:
                raise kaitaistruct.ConsistencyError(u"name", -1, KaitaiStream.byte_array_index_of((self.name).encode(u"ASCII"), 0))
            if len((self.version).encode(u"ASCII")) > 24:
                raise kaitaistruct.ConsistencyError(u"version", 24, len((self.version).encode(u"ASCII")))
            if KaitaiStream.byte_array_index_of((self.version).encode(u"ASCII"), 0) != -1:
                raise kaitaistruct.ConsistencyError(u"version", -1, KaitaiStream.byte_array_index_of((self.version).encode(u"ASCII"), 0))
            _on = self._root.is_64
            if _on == True:
                pass
            else:
                pass
            if not  ((self.ofs_section == self.prev_ofs_end) or (self.ofs_section == 0)) :
                raise kaitaistruct.ValidationNotAnyOfError(self.ofs_section, None, u"/types/section/seq/2")
            _on = self._root.is_64
            if _on == True:
                pass
            else:
                pass
            _ = self.len_section
            if not  ((_ == 0) or (self.ofs_section != 0)) :
                raise kaitaistruct.ValidationExprError(self.len_section, None, u"/types/section/seq/3")
            if self.section__enabled:
                pass
                if len(self._m_section) != self.len_section:
                    raise kaitaistruct.ConsistencyError(u"section", self.len_section, len(self._m_section))

            self._dirty = False

        @property
        def ofs_end(self):
            """The offset where the next non-empty section must start: the end of
            this section, or `prev_ofs_end` if this section is empty.
            """
            if hasattr(self, '_m_ofs_end'):
                return self._m_ofs_end

            self._m_ofs_end = ((self.ofs_section + self.len_section) if self.len_section != 0 else self.prev_ofs_end)
            return getattr(self, '_m_ofs_end', None)

        def _invalidate_ofs_end(self):
            del self._m_ofs_end
        @property
        def section(self):
            """The data of the section, for the partition with the same index."""
            if self._should_write_section:
                self._write_section()
            if hasattr(self, '_m_section'):
                return self._m_section

            if not self.section__enabled:
                return None

            io = self._root._io
            _pos = io.pos()
            io.seek(self.ofs_section)
            self._m_section = io.read_bytes(self.len_section)
            io.seek(_pos)
            return getattr(self, '_m_section', None)

        @section.setter
        def section(self, v):
            self._dirty = True
            self._m_section = v

        def _write_section(self):
            self._should_write_section = False
            io = self._root._io
            _pos = io.pos()
            io.seek(self.ofs_section)
            io.write_bytes(self._m_section)
            io.seek(_pos)


    @property
    def header_crc32(self):
        """The 4 bytes at offset 4 as an integer, read before `header` so that
        `is_64` can tell 32-bit and 64-bit files apart. These bytes are
        `<header32>.crc32` in 32-bit files and `<header64>.magic_high` in 64-bit
        files.
        """
        if self._should_write_header_crc32:
            self._write_header_crc32()
        if hasattr(self, '_m_header_crc32'):
            return self._m_header_crc32

        if not self.header_crc32__enabled:
            return None

        _pos = self._io.pos()
        self._io.seek(4)
        self._m_header_crc32 = self._io.read_u4le()
        self._io.seek(_pos)
        return getattr(self, '_m_header_crc32', None)

    @header_crc32.setter
    def header_crc32(self, v):
        self._dirty = True
        self._m_header_crc32 = v

    def _write_header_crc32(self):
        self._should_write_header_crc32 = False
        _pos = self._io.pos()
        self._io.seek(4)
        self._io.write_u4le(self._m_header_crc32)
        self._io.seek(_pos)

    @property
    def is_64(self):
        """True for 64-bit files, recognized by the four zero bytes at offset 4
        (`<header64>.magic_high`). In 32-bit files, these bytes are
        `<header32>.crc32`, so a 32-bit file whose CRC is 0 would be taken for a
        64-bit file. The chance that the CRC of a file is 0 is about 1 in 4.3
        billion (`2**32`).
        """
        if hasattr(self, '_m_is_64'):
            return self._m_is_64

        self._m_is_64 = self.header_crc32 == 0
        return getattr(self, '_m_is_64', None)

    def _invalidate_is_64(self):
        del self._m_is_64
    @property
    def is_offline_fw(self):
        """Whether the file starts with `23 59 72 32` instead of `13 59 72 32`.
        
        Reolink's updater `update` takes an argument that its usage message calls
        `offline_fw`. If this argument isn't 0, `update` accepts only files with
        `23 59 72 32`, and otherwise only files with `13 59 72 32`. As far as we
        know, `offline_fw` is 1 on devices whose firmware has the setting
        `offline_product="1"` in its configuration file `dvr.xml`, and 0 on all
        others.
        
        Known files with `23 59 72 32` are for models such as "Duo Series P750",
        which runs on the same hardware as "Reolink Duo 3 PoE" (whose files have
        `13 59 72 32`). These are probably the models sold in brick-and-mortar
        retail stores, hence "offline".
        """
        if hasattr(self, '_m_is_offline_fw'):
            return self._m_is_offline_fw

        self._m_is_offline_fw = self.magic == b"\x23\x59\x72\x32"
        return getattr(self, '_m_is_offline_fw', None)

    def _invalidate_is_offline_fw(self):
        del self._m_is_offline_fw
    @property
    def len_file(self):
        """The expected file size, computed from the section table: the end of the
        last non-empty section. All known files have exactly this size.
        
        This Kaitai Struct implementation stops parsing after the tables (and
        `padding`) and reads the data of each section (`<section>.section`)
        lazily, i.e. only on demand. Without reading the data, you can use this
        expected file size to check whether the file has been truncated, to
        carve the file out of a larger one, etc.
        """
        if hasattr(self, '_m_len_file'):
            return self._m_len_file

        self._m_len_file = self.sections[-1].ofs_end
        return getattr(self, '_m_len_file', None)

    def _invalidate_len_file(self):
        del self._m_len_file
    @property
    def num_sections(self):
        """The number of entries in each of the two tables, from 7 to 15 in known
        files.
        
        The number isn't stored in the file. As far as we know, Reolink's updater
        on each device has it built in and always reads that many entries of each
        table.
        
        This Kaitai Struct implementation derives the number from the
        `ofs_section` of the first section (`ofs_first_section`), so the first
        section must start right after the tables (and `padding`). In all known
        files, the first section starts there and isn't empty.
        """
        if hasattr(self, '_m_num_sections'):
            return self._m_num_sections

        self._m_num_sections = ((self.ofs_first_section - self.ofs_sections) // ((72 if self.is_64 else 64) + 76))
        return getattr(self, '_m_num_sections', None)

    def _invalidate_num_sections(self):
        del self._m_num_sections
    @property
    def ofs_first_section(self):
        """The `ofs_section` of the first entry in `sections`. In the entry, it
        comes after `name` (32 bytes) and `version` (24 bytes).
        
        There must be room for at least one entry of each table between `header`
        and the first section. Otherwise, `num_sections` would be below 1, and
        such data isn't a PAK file.
        """
        if self._should_write_ofs_first_section:
            self._write_ofs_first_section()
        if hasattr(self, '_m_ofs_first_section'):
            return self._m_ofs_first_section

        if not self.ofs_first_section__enabled:
            return None

        _pos = self._io.pos()
        self._io.seek((self.ofs_sections + 32) + 24)
        _on = self.is_64
        if _on == True:
            pass
            self._m_ofs_first_section = self._io.read_u8le()
        else:
            pass
            self._m_ofs_first_section = self._io.read_u4le()
        if not self._m_ofs_first_section >= (self.ofs_sections + (72 if self.is_64 else 64)) + 76:
            raise kaitaistruct.ValidationLessThanError((self.ofs_sections + (72 if self.is_64 else 64)) + 76, self._m_ofs_first_section, self._io, u"/instances/ofs_first_section")
        self._io.seek(_pos)
        return getattr(self, '_m_ofs_first_section', None)

    @ofs_first_section.setter
    def ofs_first_section(self, v):
        self._dirty = True
        self._m_ofs_first_section = v

    def _write_ofs_first_section(self):
        self._should_write_ofs_first_section = False
        _pos = self._io.pos()
        self._io.seek((self.ofs_sections + 32) + 24)
        _on = self.is_64
        if _on == True:
            pass
            self._io.write_u8le(self._m_ofs_first_section)
        else:
            pass
            self._io.write_u4le(self._m_ofs_first_section)
        self._io.seek(_pos)

    @property
    def ofs_section_data(self):
        """The offset where the first non-empty section must start, right after the
        tables and `padding`.
        """
        if hasattr(self, '_m_ofs_section_data'):
            return self._m_ofs_section_data

        self._m_ofs_section_data = (self.ofs_sections + ((72 + 76) * self.num_sections + 4 * (self.num_sections % 2) if self.is_64 else (64 + 76) * self.num_sections))
        return getattr(self, '_m_ofs_section_data', None)

    def _invalidate_ofs_section_data(self):
        del self._m_ofs_section_data
    @property
    def ofs_sections(self):
        """The offset where the section table (`sections`) starts, after `magic`
        and `header`.
        """
        if hasattr(self, '_m_ofs_sections'):
            return self._m_ofs_sections

        self._m_ofs_sections = 4 + (20 if self.is_64 else 8)
        return getattr(self, '_m_ofs_sections', None)

    def _invalidate_ofs_sections(self):
        del self._m_ofs_sections

