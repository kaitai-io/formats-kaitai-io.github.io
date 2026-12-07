# This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild
# type: ignore

import kaitaistruct
from kaitaistruct import KaitaiStruct, KaitaiStream, BytesIO


if getattr(kaitaistruct, 'API_VERSION', (0, 9)) < (0, 11):
    raise Exception("Incompatible Kaitai Struct Python API: 0.11 or later is required, but you have %s" % (kaitaistruct.__version__))

class Dfu(KaitaiStruct):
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
    def __init__(self, _io, _parent=None, _root=None):
        super(Dfu, self).__init__(_io)
        self._parent = _parent
        self._root = _root or self
        self._read()

    def _read(self):
        if self.is_dfuse:
            pass
            self.dfuse = Dfu.Dfuse(self._io, self, self._root)

        if (not (self.is_dfuse)):
            pass
            self.firmware = self._io.read_bytes(self._io.size() - self.len_suffix_at_end)

        self.suffix = Dfu.Suffix(self.is_dfuse, self._io, self, self._root)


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


    class Dfuse(KaitaiStruct):
        """The DfuSe prefix (`DFUPREFIX` in UM0391 and ST's code) and the
        targets.
        """
        def __init__(self, _io, _parent=None, _root=None):
            super(Dfu.Dfuse, self).__init__(_io)
            self._parent = _parent
            self._root = _root
            self._read()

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
                self.targets.append(Dfu.Target(self._io, self, self._root))

            self._unnamed5 = self._io.read_bytes(0)
            _ = self._unnamed5
            if not  ((self.len_file == self._io.pos()) or (self.len_file == self._io.pos() + 16)) :
                raise kaitaistruct.ValidationExprError(self._unnamed5, self._io, u"/types/dfuse/seq/5")


        def _fetch_instances(self):
            pass
            for i in range(len(self.targets)):
                pass
                self.targets[i]._fetch_instances()



    class Element(KaitaiStruct):
        def __init__(self, _io, _parent=None, _root=None):
            super(Dfu.Element, self).__init__(_io)
            self._parent = _parent
            self._root = _root
            self._read()

        def _read(self):
            self.address = self._io.read_u4le()
            self.len_data = self._io.read_u4le()
            self.data = self._io.read_bytes(self.len_data)


        def _fetch_instances(self):
            pass


    class Suffix(KaitaiStruct):
        def __init__(self, is_dfuse, _io, _parent=None, _root=None):
            super(Dfu.Suffix, self).__init__(_io)
            self._parent = _parent
            self._root = _root
            self.is_dfuse = is_dfuse
            self._read()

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


        def _fetch_instances(self):
            pass
            if (not (self.is_dfuse)):
                pass



    class Target(KaitaiStruct):
        """The target prefix (`TARGETPREFIX` in ST's code) and the elements.
        UM0391 calls this a DFU image.
        """
        def __init__(self, _io, _parent=None, _root=None):
            super(Dfu.Target, self).__init__(_io)
            self._parent = _parent
            self._root = _root
            self._read()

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
                self.elements.append(Dfu.Element(self._io, self, self._root))

            self._unnamed9 = self._io.read_bytes(0)
            _ = self._unnamed9
            if not self._io.pos() - self.ofs_elements == self.len_elements:
                raise kaitaistruct.ValidationExprError(self._unnamed9, self._io, u"/types/target/seq/9")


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


        @property
        def has_name(self):
            if hasattr(self, '_m_has_name'):
                return self._m_has_name

            self._m_has_name = self.has_name_raw != 0
            return getattr(self, '_m_has_name', None)

        @property
        def ofs_elements(self):
            if hasattr(self, '_m_ofs_elements'):
                return self._m_ofs_elements

            self._m_ofs_elements = self._io.pos()
            return getattr(self, '_m_ofs_elements', None)


    @property
    def bytes_lookahead(self):
        if hasattr(self, '_m_bytes_lookahead'):
            return self._m_bytes_lookahead

        _pos = self._io.pos()
        self._io.seek(0)
        self._m_bytes_lookahead = self._io.read_bytes(5)
        self._io.seek(_pos)
        return getattr(self, '_m_bytes_lookahead', None)

    @property
    def is_dfuse(self):
        if hasattr(self, '_m_is_dfuse'):
            return self._m_is_dfuse

        self._m_is_dfuse = self.bytes_lookahead == b"\x44\x66\x75\x53\x65"
        return getattr(self, '_m_is_dfuse', None)

    @property
    def len_suffix_at_end(self):
        """`<suffix>.len_suffix`, read from the end of a plain DFU file to find
        where the firmware ends.
        """
        if hasattr(self, '_m_len_suffix_at_end'):
            return self._m_len_suffix_at_end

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


