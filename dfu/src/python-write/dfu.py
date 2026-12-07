# This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild
# type: ignore

import kaitaistruct
from kaitaistruct import ReadWriteKaitaiStruct, KaitaiStream, BytesIO


if getattr(kaitaistruct, 'API_VERSION', (0, 9)) < (0, 11):
    raise Exception("Incompatible Kaitai Struct Python API: 0.11 or later is required, but you have %s" % (kaitaistruct.__version__))

class Dfu(ReadWriteKaitaiStruct):
    """A **DFU (Device Firmware Upgrade) file** contains firmware for a USB
    device that supports DFU, the USB device class for firmware updates.
    Host tools such as [dfu-util](https://dfu-util.sourceforge.net/)
    and [fwupd](https://github.com/fwupd/fwupd)
    check the file and write the firmware to the device. STM32
    microcontrollers, System76 Launch keyboards and the Flipper Zero are
    among the devices updated this way.
    
    This Kaitai Struct implementation parses two DFU formats, both with the
    `.dfu` extension:
    
    * A **plain DFU file** is the firmware followed by the DFU suffix. The
      suffix contains the USB vendor ID and product ID of the device to be
      updated and ends with a CRC.
    * **DfuSe** is an extension of DFU by STMicroelectronics (ST). A DfuSe file
      starts with a prefix that begins with `DfuSe`. Then come the targets,
      which ST's specification UM0391
      [calls images](https://rc.fdr.hu/UM0391.pdf#page=5).
      Each target contains elements, and each element is a block of data with
      its address on the device. The file ends with the same DFU suffix as a
      plain DFU file.
    
    A file that starts with `DfuSe` is parsed as a DfuSe file, and any other
    file as a plain DFU file. This implementation reads a DfuSe file from the
    start and stops right after the suffix, so a DfuSe file can also be parsed
    at the start of a larger stream, e.g. when carving the DfuSe file out of a
    larger file. In contrast, a plain DFU file has no length field at its
    start, so this implementation reads the suffix from the end of the stream.
    Therefore, a plain DFU file **must end where the stream ends**.
    
    For plain DFU files, this implementation checks the `UFD` signature and
    that `len_suffix` is at least 16 and at most the file size, as dfu-util
    does. There are two differences from dfu-util:
    
    * The CRC isn't checked.
    * `dfu_version` must be 0x0100, as DFU 1.1 specifies. dfu-util accepts
      any value.
    
    For DfuSe files, this Kaitai Struct implementation checks what ST's own
    reader (the `STDFUFiles` library of ST's DfuSe Demo) checks, with these
    differences:
    
    * The CRC isn't checked.
    * ST's reader takes the suffix from the last 16 bytes of the file, while
      this Kaitai Struct implementation reads the suffix right after the last
      target. ST's reader therefore rejects a file with extra bytes after the
      suffix, but this implementation ignores such bytes. Extra bytes between
      the last target and the suffix are the opposite case: ST's reader
      doesn't notice them, but this implementation rejects them.
    * `len_file`, `len_elements` and `has_name_raw` are checked, although ST's
      reader doesn't check them.
    * Target names are decoded as ASCII, so in some Kaitai Struct target
      languages (e.g. Python), a name with a byte above 0x7F would fail to
      parse.
    
    UM0391 says that the fields of the
    [prefix](https://rc.fdr.hu/UM0391.pdf#page=4)
    and of the
    [targets and elements](https://rc.fdr.hu/UM0391.pdf#page=6)
    are big-endian. However, ST's own code, dfu-util, fwupd and all files
    examined use little-endian, and so does this Kaitai Struct implementation.
    
    Test files:
    
    * <https://github.com/STMicroelectronics/STM32CubeF0/blob/693b250128d3505fe0ecf00c6271e2fa1d38f74f/Projects/STM32F072B-Discovery/Applications/USB_Device/DFU_Standalone/Binary/STM32F072B-Discovery_SysTick_0x08007000.dfu> -
      a DfuSe file from ST's examples for the STM32F072B-Discovery board.
    * <https://micropython.org/download/ESPRUINO_PICO/> - DfuSe files with
      MicroPython for the Espruino Pico board. The download pages of many
      other STM32 boards have such files too.
    * <https://github.com/particle-iot/device-os/releases/download/spark_11/core-firmware.dfu> -
      a plain DFU file with the firmware for Particle's Core board.
    * <https://github.com/fwupd/fwupd-test-firmware/tree/e4ed048a3d5bbd1f1df08702052277959cca7e80/ci-tests/plugins/dfu/tests> -
      fwupd's plain DFU test files.
    
    .. seealso::
       USB DFU 1.1, Appendix B "DFU File Suffix" - https://www.usb.org/sites/default/files/DFU_1.1.pdf#page=40
    
    
    .. seealso::
       UM0391 "DfuSe File Format Specification" (ST, Rev 1) - https://rc.fdr.hu/UM0391.pdf
    
    
    .. seealso::
       ST's DfuSe reader and writer (DfuSe Demo V3.0.6, mirrored by Gadgetoid) - https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/STDFUFiles/DFUFILE.CPP
    
    
    .. seealso::
       dfu-util's DFU file reader (Git tag "v0.11") - https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_file.c
    """
    def __init__(self, _io=None, _parent=None, _root=None):
        super(Dfu, self).__init__(_io)
        self._parent = _parent
        self._root = _root or self
        self._should_write_bytes_lookahead = False
        self.bytes_lookahead__enabled = True
        self._should_write_len_suffix_at_end = False
        self.len_suffix_at_end__enabled = True

    def _read(self):
        if self.is_dfuse:
            pass
            self.dfuse = Dfu.Dfuse(self._io, self, self._root)
            self.dfuse._read()

        if (not (self.is_dfuse)):
            pass
            self.firmware = self._io.read_bytes(self._io.size() - self.len_suffix_at_end)

        self.suffix = Dfu.Suffix(self.is_dfuse, self._io, self, self._root)
        self.suffix._read()
        self._dirty = False


    def _fetch_instances(self):
        pass
        if self.is_dfuse:
            pass
            self.dfuse._fetch_instances()

        if (not (self.is_dfuse)):
            pass

        self.suffix._fetch_instances()
        _ = self.bytes_lookahead
        if hasattr(self, '_m_bytes_lookahead'):
            pass

        _ = self.len_suffix_at_end
        if hasattr(self, '_m_len_suffix_at_end'):
            pass



    def _write__seq(self, io=None):
        super(Dfu, self)._write__seq(io)
        self._should_write_bytes_lookahead = self.bytes_lookahead__enabled
        self._should_write_len_suffix_at_end = self.len_suffix_at_end__enabled
        if self.is_dfuse:
            pass
            if self.dfuse._root != self._root:
                raise kaitaistruct.ConsistencyError(u"dfuse", self._root, self.dfuse._root)
            if self.dfuse._parent != self:
                raise kaitaistruct.ConsistencyError(u"dfuse", self, self.dfuse._parent)
            self.dfuse._write__seq(self._io)

        if (not (self.is_dfuse)):
            pass
            if len(self.firmware) != self._io.size() - self.len_suffix_at_end:
                raise kaitaistruct.ConsistencyError(u"firmware", self._io.size() - self.len_suffix_at_end, len(self.firmware))
            self._io.write_bytes(self.firmware)

        if self.suffix.is_dfuse != self.is_dfuse:
            raise kaitaistruct.ConsistencyError(u"suffix", self.is_dfuse, self.suffix.is_dfuse)
        self.suffix._write__seq(self._io)


    def _check(self):
        if self.suffix._root != self._root:
            raise kaitaistruct.ConsistencyError(u"suffix", self._root, self.suffix._root)
        if self.suffix._parent != self:
            raise kaitaistruct.ConsistencyError(u"suffix", self, self.suffix._parent)
        if self.bytes_lookahead__enabled:
            pass
            if len(self._m_bytes_lookahead) != 5:
                raise kaitaistruct.ConsistencyError(u"bytes_lookahead", 5, len(self._m_bytes_lookahead))

        if self.len_suffix_at_end__enabled:
            pass

        self._dirty = False

    class Dfuse(ReadWriteKaitaiStruct):
        """The DfuSe prefix (`DFUPREFIX` in UM0391 and ST's code) and the
        targets.
        """
        def __init__(self, _io=None, _parent=None, _root=None):
            super(Dfu.Dfuse, self).__init__(_io)
            self._parent = _parent
            self._root = _root

        def _read(self):
            self.magic = self._io.read_bytes(5)
            if not self.magic == b"\x44\x66\x75\x53\x65":
                raise kaitaistruct.ValidationNotEqualError(b"\x44\x66\x75\x53\x65", self.magic, self._io, u"/types/dfuse/seq/0")
            self.version = self._io.read_u1()
            if not self.version == 1:
                raise kaitaistruct.ValidationNotEqualError(1, self.version, self._io, u"/types/dfuse/seq/1")
            self.len_file = self._io.read_u4le()
            self.num_targets = self._io.read_u1()
            self.targets = []
            for i in range(self.num_targets):
                _t_targets = Dfu.Target(self._io, self, self._root)
                try:
                    _t_targets._read()
                finally:
                    self.targets.append(_t_targets)

            self._unnamed5 = self._io.read_bytes(0)
            _ = self._unnamed5
            if not  ((self.len_file == self._io.pos()) or (self.len_file == self._io.pos() + 16)) :
                raise kaitaistruct.ValidationExprError(self._unnamed5, self._io, u"/types/dfuse/seq/5")
            self._dirty = False


        def _fetch_instances(self):
            pass
            for i in range(len(self.targets)):
                pass
                self.targets[i]._fetch_instances()



        def _write__seq(self, io=None):
            super(Dfu.Dfuse, self)._write__seq(io)
            self._io.write_bytes(self.magic)
            self._io.write_u1(self.version)
            self._io.write_u4le(self.len_file)
            self._io.write_u1(self.num_targets)
            for i in range(len(self.targets)):
                pass
                self.targets[i]._write__seq(self._io)

            self._io.write_bytes(self._unnamed5)


        def _check(self):
            if len(self.magic) != 5:
                raise kaitaistruct.ConsistencyError(u"magic", 5, len(self.magic))
            if not self.magic == b"\x44\x66\x75\x53\x65":
                raise kaitaistruct.ValidationNotEqualError(b"\x44\x66\x75\x53\x65", self.magic, None, u"/types/dfuse/seq/0")
            if not self.version == 1:
                raise kaitaistruct.ValidationNotEqualError(1, self.version, None, u"/types/dfuse/seq/1")
            if len(self.targets) != self.num_targets:
                raise kaitaistruct.ConsistencyError(u"targets", self.num_targets, len(self.targets))
            for i in range(len(self.targets)):
                pass
                if self.targets[i]._root != self._root:
                    raise kaitaistruct.ConsistencyError(u"targets", self._root, self.targets[i]._root)
                if self.targets[i]._parent != self:
                    raise kaitaistruct.ConsistencyError(u"targets", self, self.targets[i]._parent)

            if len(self._unnamed5) != 0:
                raise kaitaistruct.ConsistencyError(u"_unnamed5", 0, len(self._unnamed5))
            self._dirty = False


    class Element(ReadWriteKaitaiStruct):
        def __init__(self, _io=None, _parent=None, _root=None):
            super(Dfu.Element, self).__init__(_io)
            self._parent = _parent
            self._root = _root

        def _read(self):
            self.address = self._io.read_u4le()
            self.len_data = self._io.read_u4le()
            self.data = self._io.read_bytes(self.len_data)
            self._dirty = False


        def _fetch_instances(self):
            pass


        def _write__seq(self, io=None):
            super(Dfu.Element, self)._write__seq(io)
            self._io.write_u4le(self.address)
            self._io.write_u4le(self.len_data)
            self._io.write_bytes(self.data)


        def _check(self):
            if len(self.data) != self.len_data:
                raise kaitaistruct.ConsistencyError(u"data", self.len_data, len(self.data))
            self._dirty = False


    class Suffix(ReadWriteKaitaiStruct):
        def __init__(self, is_dfuse, _io=None, _parent=None, _root=None):
            super(Dfu.Suffix, self).__init__(_io)
            self._parent = _parent
            self._root = _root
            self.is_dfuse = is_dfuse

        def _read(self):
            if (not (self.is_dfuse)):
                pass
                self.extra = self._io.read_bytes(self._parent.len_suffix_at_end - 16)

            self.firmware_version = self._io.read_u2le()
            self.product_id = self._io.read_u2le()
            self.vendor_id = self._io.read_u2le()
            self.dfu_version = self._io.read_u2le()
            if not self.dfu_version == (282 if self.is_dfuse else 256):
                raise kaitaistruct.ValidationNotEqualError((282 if self.is_dfuse else 256), self.dfu_version, self._io, u"/types/suffix/seq/4")
            self.magic = self._io.read_bytes(3)
            if not self.magic == b"\x55\x46\x44":
                raise kaitaistruct.ValidationNotEqualError(b"\x55\x46\x44", self.magic, self._io, u"/types/suffix/seq/5")
            self.len_suffix = self._io.read_u1()
            if not self.len_suffix == (16 if self.is_dfuse else self._parent.len_suffix_at_end):
                raise kaitaistruct.ValidationNotEqualError((16 if self.is_dfuse else self._parent.len_suffix_at_end), self.len_suffix, self._io, u"/types/suffix/seq/6")
            self.crc32 = self._io.read_u4le()
            self._dirty = False


        def _fetch_instances(self):
            pass
            if (not (self.is_dfuse)):
                pass



        def _write__seq(self, io=None):
            super(Dfu.Suffix, self)._write__seq(io)
            if (not (self.is_dfuse)):
                pass
                self._io.write_bytes(self.extra)

            self._io.write_u2le(self.firmware_version)
            self._io.write_u2le(self.product_id)
            self._io.write_u2le(self.vendor_id)
            self._io.write_u2le(self.dfu_version)
            self._io.write_bytes(self.magic)
            self._io.write_u1(self.len_suffix)
            self._io.write_u4le(self.crc32)


        def _check(self):
            if (not (self.is_dfuse)):
                pass
                if len(self.extra) != self._parent.len_suffix_at_end - 16:
                    raise kaitaistruct.ConsistencyError(u"extra", self._parent.len_suffix_at_end - 16, len(self.extra))

            if not self.dfu_version == (282 if self.is_dfuse else 256):
                raise kaitaistruct.ValidationNotEqualError((282 if self.is_dfuse else 256), self.dfu_version, None, u"/types/suffix/seq/4")
            if len(self.magic) != 3:
                raise kaitaistruct.ConsistencyError(u"magic", 3, len(self.magic))
            if not self.magic == b"\x55\x46\x44":
                raise kaitaistruct.ValidationNotEqualError(b"\x55\x46\x44", self.magic, None, u"/types/suffix/seq/5")
            if not self.len_suffix == (16 if self.is_dfuse else self._parent.len_suffix_at_end):
                raise kaitaistruct.ValidationNotEqualError((16 if self.is_dfuse else self._parent.len_suffix_at_end), self.len_suffix, None, u"/types/suffix/seq/6")
            self._dirty = False


    class Target(ReadWriteKaitaiStruct):
        """The target prefix (`TARGETPREFIX` in ST's code) and the elements.
        UM0391 calls this a DFU image.
        """
        def __init__(self, _io=None, _parent=None, _root=None):
            super(Dfu.Target, self).__init__(_io)
            self._parent = _parent
            self._root = _root

        def _read(self):
            self.magic = self._io.read_bytes(6)
            if not self.magic == b"\x54\x61\x72\x67\x65\x74":
                raise kaitaistruct.ValidationNotEqualError(b"\x54\x61\x72\x67\x65\x74", self.magic, self._io, u"/types/target/seq/0")
            self.alt_setting = self._io.read_u1()
            self.has_name_raw = self._io.read_u4le()
            if not  ((self.has_name_raw == 0) or (self.has_name_raw == 1)) :
                raise kaitaistruct.ValidationNotAnyOfError(self.has_name_raw, self._io, u"/types/target/seq/2")
            if self.has_name:
                pass
                self.name = (KaitaiStream.bytes_terminate(self._io.read_bytes(255), 0, False)).decode(u"ASCII")

            if (not (self.has_name)):
                pass
                self.unused_name = self._io.read_bytes(255)

            self.len_elements = self._io.read_u4le()
            self.num_elements = self._io.read_u4le()
            if self.ofs_elements < 0:
                pass
                self._unnamed7 = self._io.read_bytes(0)

            self.elements = []
            for i in range(self.num_elements):
                _t_elements = Dfu.Element(self._io, self, self._root)
                try:
                    _t_elements._read()
                finally:
                    self.elements.append(_t_elements)

            self._unnamed9 = self._io.read_bytes(0)
            _ = self._unnamed9
            if not self._io.pos() - self.ofs_elements == self.len_elements:
                raise kaitaistruct.ValidationExprError(self._unnamed9, self._io, u"/types/target/seq/9")
            self._dirty = False


        def _fetch_instances(self):
            pass
            if self.has_name:
                pass

            if (not (self.has_name)):
                pass

            if self.ofs_elements < 0:
                pass

            for i in range(len(self.elements)):
                pass
                self.elements[i]._fetch_instances()



        def _write__seq(self, io=None):
            super(Dfu.Target, self)._write__seq(io)
            self._io.write_bytes(self.magic)
            self._io.write_u1(self.alt_setting)
            self._io.write_u4le(self.has_name_raw)
            if self.has_name:
                pass
                self._io.write_bytes_limit((self.name).encode(u"ASCII"), 255, 0, 0)

            if (not (self.has_name)):
                pass
                self._io.write_bytes(self.unused_name)

            self._io.write_u4le(self.len_elements)
            self._io.write_u4le(self.num_elements)
            if self.ofs_elements < 0:
                pass
                if len(self._unnamed7) != 0:
                    raise kaitaistruct.ConsistencyError(u"_unnamed7", 0, len(self._unnamed7))
                self._io.write_bytes(self._unnamed7)

            for i in range(len(self.elements)):
                pass
                self.elements[i]._write__seq(self._io)

            self._io.write_bytes(self._unnamed9)


        def _check(self):
            if len(self.magic) != 6:
                raise kaitaistruct.ConsistencyError(u"magic", 6, len(self.magic))
            if not self.magic == b"\x54\x61\x72\x67\x65\x74":
                raise kaitaistruct.ValidationNotEqualError(b"\x54\x61\x72\x67\x65\x74", self.magic, None, u"/types/target/seq/0")
            if not  ((self.has_name_raw == 0) or (self.has_name_raw == 1)) :
                raise kaitaistruct.ValidationNotAnyOfError(self.has_name_raw, None, u"/types/target/seq/2")
            if self.has_name:
                pass
                if len((self.name).encode(u"ASCII")) > 255:
                    raise kaitaistruct.ConsistencyError(u"name", 255, len((self.name).encode(u"ASCII")))
                if KaitaiStream.byte_array_index_of((self.name).encode(u"ASCII"), 0) != -1:
                    raise kaitaistruct.ConsistencyError(u"name", -1, KaitaiStream.byte_array_index_of((self.name).encode(u"ASCII"), 0))

            if (not (self.has_name)):
                pass
                if len(self.unused_name) != 255:
                    raise kaitaistruct.ConsistencyError(u"unused_name", 255, len(self.unused_name))

            if len(self.elements) != self.num_elements:
                raise kaitaistruct.ConsistencyError(u"elements", self.num_elements, len(self.elements))
            for i in range(len(self.elements)):
                pass
                if self.elements[i]._root != self._root:
                    raise kaitaistruct.ConsistencyError(u"elements", self._root, self.elements[i]._root)
                if self.elements[i]._parent != self:
                    raise kaitaistruct.ConsistencyError(u"elements", self, self.elements[i]._parent)

            if len(self._unnamed9) != 0:
                raise kaitaistruct.ConsistencyError(u"_unnamed9", 0, len(self._unnamed9))
            self._dirty = False

        @property
        def has_name(self):
            if hasattr(self, '_m_has_name'):
                return self._m_has_name

            self._m_has_name = self.has_name_raw != 0
            return getattr(self, '_m_has_name', None)

        def _invalidate_has_name(self):
            del self._m_has_name
        @property
        def ofs_elements(self):
            if hasattr(self, '_m_ofs_elements'):
                return self._m_ofs_elements

            self._m_ofs_elements = self._io.pos()
            return getattr(self, '_m_ofs_elements', None)

        def _invalidate_ofs_elements(self):
            del self._m_ofs_elements

    @property
    def bytes_lookahead(self):
        if self._should_write_bytes_lookahead:
            self._write_bytes_lookahead()
        if hasattr(self, '_m_bytes_lookahead'):
            return self._m_bytes_lookahead

        if not self.bytes_lookahead__enabled:
            return None

        _pos = self._io.pos()
        self._io.seek(0)
        self._m_bytes_lookahead = self._io.read_bytes(5)
        self._io.seek(_pos)
        return getattr(self, '_m_bytes_lookahead', None)

    @bytes_lookahead.setter
    def bytes_lookahead(self, v):
        self._dirty = True
        self._m_bytes_lookahead = v

    def _write_bytes_lookahead(self):
        self._should_write_bytes_lookahead = False
        _pos = self._io.pos()
        self._io.seek(0)
        self._io.write_bytes(self._m_bytes_lookahead)
        self._io.seek(_pos)

    @property
    def is_dfuse(self):
        if hasattr(self, '_m_is_dfuse'):
            return self._m_is_dfuse

        self._m_is_dfuse = self.bytes_lookahead == b"\x44\x66\x75\x53\x65"
        return getattr(self, '_m_is_dfuse', None)

    def _invalidate_is_dfuse(self):
        del self._m_is_dfuse
    @property
    def len_suffix_at_end(self):
        """`<suffix>.len_suffix`, read from the end of a plain DFU file to find
        where the firmware ends.
        """
        if self._should_write_len_suffix_at_end:
            self._write_len_suffix_at_end()
        if hasattr(self, '_m_len_suffix_at_end'):
            return self._m_len_suffix_at_end

        if not self.len_suffix_at_end__enabled:
            return None

        if (not (self.is_dfuse)):
            pass
            _pos = self._io.pos()
            self._io.seek(self._io.size() - 5)
            self._m_len_suffix_at_end = self._io.read_u1()
            if not self._m_len_suffix_at_end >= 16:
                raise kaitaistruct.ValidationLessThanError(16, self._m_len_suffix_at_end, self._io, u"/instances/len_suffix_at_end")
            if not self._m_len_suffix_at_end <= self._io.size():
                raise kaitaistruct.ValidationGreaterThanError(self._io.size(), self._m_len_suffix_at_end, self._io, u"/instances/len_suffix_at_end")
            self._io.seek(_pos)

        return getattr(self, '_m_len_suffix_at_end', None)

    @len_suffix_at_end.setter
    def len_suffix_at_end(self, v):
        self._dirty = True
        self._m_len_suffix_at_end = v

    def _write_len_suffix_at_end(self):
        self._should_write_len_suffix_at_end = False
        if (not (self.is_dfuse)):
            pass
            _pos = self._io.pos()
            self._io.seek(self._io.size() - 5)
            self._io.write_u1(self._m_len_suffix_at_end)
            self._io.seek(_pos)



