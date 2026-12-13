# This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild
# type: ignore

import kaitaistruct
from kaitaistruct import ReadWriteKaitaiStruct, KaitaiStream, BytesIO


if getattr(kaitaistruct, 'API_VERSION', (0, 9)) < (0, 11):
    raise Exception("Incompatible Kaitai Struct Python API: 0.11 or later is required, but you have %s" % (kaitaistruct.__version__))

class AndroidImg(ReadWriteKaitaiStruct):
    """An **Android boot image** contains the kernel and the ramdisk that the
    bootloader of an Android device loads, together with a header that describes
    them. Recovery images have the same format, and so do
    [`init_boot` images](https://source.android.com/docs/core/architecture/partitions/generic-boot),
    which devices launching with Android 13 or later use for the ramdisk.
    
    Header versions 0 to 2 have a configurable page size and optional parts, such
    as a second-stage bootloader or a device tree blob. Versions 3 and 4 use
    4096-byte pages and drop these optional parts. The device tree blob moved to a
    separate vendor boot image, which this Kaitai Struct implementation doesn't
    parse. Version 4 can declare a boot signature in the header.
    
    Some images use a variant of the version 0 header. In place of the header
    version, this variant contains the size (`dt_size`) of a device tree image,
    which is stored after the other parts. Qualcomm's LK bootloader reads this
    variant if built without the `OSVERSION_IN_BOOTIMAGE` build option, and
    tools such as `mkbootimg.py` of LineageOS 22.2 (with `--dt`) write it.
    
    Each part is padded to a whole page. Parsing stops after the padding of the
    last part that the header declares, so the image can be carved out of a
    partition dump. Data appended after the image isn't read, for example:
    
    * the 16 KiB boot signature that Generic Kernel Image (GKI) certification
      [appends](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/gki/certify_bootimg.py#79)
      without declaring it in the header
    * the footer that Android Verified Boot (AVB) adds at the end of the
      partition
    
    .. seealso::
       Source - https://source.android.com/docs/core/architecture/bootloader/boot-image-header
    
    
    .. seealso::
       Git tag "android-17.0.0_r2" - https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h
    """
    def __init__(self, _io=None, _parent=None, _root=None):
        super(AndroidImg, self).__init__(_io)
        self._parent = _parent
        self._root = _root or self
        self._should_write_header_version = False
        self.header_version__enabled = True

    def _read(self):
        self.magic = self._io.read_bytes(8)
        if not self.magic == b"\x41\x4E\x44\x52\x4F\x49\x44\x21":
            raise kaitaistruct.ValidationNotEqualError(b"\x41\x4E\x44\x52\x4F\x49\x44\x21", self.magic, self._io, u"/seq/0")
        _on =  ((self.header_version < 3) or (self.header_version > 8)) 
        if _on == True:
            pass
            self.body = AndroidImg.BodyV0V1V2(self._io, self, self._root)
            self.body._read()
        else:
            pass
            self.body = AndroidImg.BodyV3V4(self._io, self, self._root)
            self.body._read()
        self._dirty = False


    def _fetch_instances(self):
        pass
        _on =  ((self.header_version < 3) or (self.header_version > 8)) 
        if _on == True:
            pass
            self.body._fetch_instances()
        else:
            pass
            self.body._fetch_instances()
        _ = self.header_version
        if hasattr(self, '_m_header_version'):
            pass



    def _write__seq(self, io=None):
        super(AndroidImg, self)._write__seq(io)
        self._should_write_header_version = self.header_version__enabled
        self._io.write_bytes(self.magic)
        _on =  ((self.header_version < 3) or (self.header_version > 8)) 
        if _on == True:
            pass
            if self.body._root != self._root:
                raise kaitaistruct.ConsistencyError(u"body", self._root, self.body._root)
            if self.body._parent != self:
                raise kaitaistruct.ConsistencyError(u"body", self, self.body._parent)
            self.body._write__seq(self._io)
        else:
            pass
            if self.body._root != self._root:
                raise kaitaistruct.ConsistencyError(u"body", self._root, self.body._root)
            if self.body._parent != self:
                raise kaitaistruct.ConsistencyError(u"body", self, self.body._parent)
            self.body._write__seq(self._io)


    def _check(self):
        if len(self.magic) != 8:
            raise kaitaistruct.ConsistencyError(u"magic", 8, len(self.magic))
        if not self.magic == b"\x41\x4E\x44\x52\x4F\x49\x44\x21":
            raise kaitaistruct.ValidationNotEqualError(b"\x41\x4E\x44\x52\x4F\x49\x44\x21", self.magic, None, u"/seq/0")
        if self.header_version__enabled:
            pass
            _ = self._m_header_version
            if not  ((_ <= 4) or (_ > 8)) :
                raise kaitaistruct.ValidationExprError(self._m_header_version, None, u"/instances/header_version")

        self._dirty = False

    class BodyV0V1V2(ReadWriteKaitaiStruct):
        def __init__(self, _io=None, _parent=None, _root=None):
            super(AndroidImg.BodyV0V1V2, self).__init__(_io)
            self._parent = _parent
            self._root = _root

        def _read(self):
            self.len_kernel = self._io.read_u4le()
            self.kernel_addr = self._io.read_u4le()
            self.len_ramdisk = self._io.read_u4le()
            self.ramdisk_addr = self._io.read_u4le()
            self.len_second = self._io.read_u4le()
            self.second_addr = self._io.read_u4le()
            self.tags_addr = self._io.read_u4le()
            self.page_size = self._io.read_u4le()
            if not  ((self.page_size == 2048) or (self.page_size == 4096) or (self.page_size == 8192) or (self.page_size == 16384) or (self.page_size == 32768) or (self.page_size == 65536) or (self.page_size == 131072)) :
                raise kaitaistruct.ValidationNotAnyOfError(self.page_size, self._io, u"/types/body_v0_v1_v2/seq/7")
            self.header_version = self._io.read_u4le()
            self.os_version = AndroidImg.OsVersion(self._io, self, self._root)
            self.os_version._read()
            self.name = (KaitaiStream.bytes_terminate(self._io.read_bytes(16), 0, False)).decode(u"ASCII")
            self.cmdline = (KaitaiStream.bytes_terminate(self._io.read_bytes(512), 0, False)).decode(u"ASCII")
            self.id = self._io.read_bytes(32)
            self.extra_cmdline = KaitaiStream.bytes_terminate(self._io.read_bytes(1024), 0, False)
            if  ((self.header_version == 1) or (self.header_version == 2)) :
                pass
                self.len_recovery_dtbo = self._io.read_u4le()

            if  ((self.header_version == 1) or (self.header_version == 2)) :
                pass
                self.ofs_recovery_dtbo = self._io.read_u8le()

            if  ((self.header_version == 1) or (self.header_version == 2)) :
                pass
                self.len_header = self._io.read_u4le()

            if self.header_version == 2:
                pass
                self.len_dtb = self._io.read_u4le()

            if self.header_version == 2:
                pass
                self.dtb_addr = self._io.read_u8le()

            self.header_padding = self._io.read_bytes(self.page_size - self._io.pos())
            self.kernel_img = AndroidImg.PaddedPart(self.len_kernel, self.page_size, self._io, self, self._root)
            self.kernel_img._read()
            self.ramdisk_img = AndroidImg.PaddedPart(self.len_ramdisk, self.page_size, self._io, self, self._root)
            self.ramdisk_img._read()
            self.second_img = AndroidImg.PaddedPart(self.len_second, self.page_size, self._io, self, self._root)
            self.second_img._read()
            if self.header_version > 8:
                pass
                self.dt_img = AndroidImg.PaddedPart(self.header_version, self.page_size, self._io, self, self._root)
                self.dt_img._read()

            if  (( ((self.header_version == 1) or (self.header_version == 2)) ) and (self.len_recovery_dtbo != 0)) :
                pass
                self.recovery_dtbo_offset_check = self._io.read_bytes(0)
                _ = self.recovery_dtbo_offset_check
                if not self._io.pos() == self.ofs_recovery_dtbo:
                    raise kaitaistruct.ValidationExprError(self.recovery_dtbo_offset_check, self._io, u"/types/body_v0_v1_v2/seq/24")

            if  ((self.header_version == 1) or (self.header_version == 2)) :
                pass
                self.recovery_dtbo_img = AndroidImg.PaddedPart(self.len_recovery_dtbo, self.page_size, self._io, self, self._root)
                self.recovery_dtbo_img._read()

            if self.header_version == 2:
                pass
                self.dtb_img = AndroidImg.PaddedPart(self.len_dtb, self.page_size, self._io, self, self._root)
                self.dtb_img._read()

            self._dirty = False


        def _fetch_instances(self):
            pass
            self.os_version._fetch_instances()
            if  ((self.header_version == 1) or (self.header_version == 2)) :
                pass

            if  ((self.header_version == 1) or (self.header_version == 2)) :
                pass

            if  ((self.header_version == 1) or (self.header_version == 2)) :
                pass

            if self.header_version == 2:
                pass

            if self.header_version == 2:
                pass

            self.kernel_img._fetch_instances()
            self.ramdisk_img._fetch_instances()
            self.second_img._fetch_instances()
            if self.header_version > 8:
                pass
                self.dt_img._fetch_instances()

            if  (( ((self.header_version == 1) or (self.header_version == 2)) ) and (self.len_recovery_dtbo != 0)) :
                pass

            if  ((self.header_version == 1) or (self.header_version == 2)) :
                pass
                self.recovery_dtbo_img._fetch_instances()

            if self.header_version == 2:
                pass
                self.dtb_img._fetch_instances()



        def _write__seq(self, io=None):
            super(AndroidImg.BodyV0V1V2, self)._write__seq(io)
            self._io.write_u4le(self.len_kernel)
            self._io.write_u4le(self.kernel_addr)
            self._io.write_u4le(self.len_ramdisk)
            self._io.write_u4le(self.ramdisk_addr)
            self._io.write_u4le(self.len_second)
            self._io.write_u4le(self.second_addr)
            self._io.write_u4le(self.tags_addr)
            self._io.write_u4le(self.page_size)
            self._io.write_u4le(self.header_version)
            self.os_version._write__seq(self._io)
            self._io.write_bytes_limit((self.name).encode(u"ASCII"), 16, 0, 0)
            self._io.write_bytes_limit((self.cmdline).encode(u"ASCII"), 512, 0, 0)
            self._io.write_bytes(self.id)
            self._io.write_bytes_limit(self.extra_cmdline, 1024, 0, 0)
            if  ((self.header_version == 1) or (self.header_version == 2)) :
                pass
                self._io.write_u4le(self.len_recovery_dtbo)

            if  ((self.header_version == 1) or (self.header_version == 2)) :
                pass
                self._io.write_u8le(self.ofs_recovery_dtbo)

            if  ((self.header_version == 1) or (self.header_version == 2)) :
                pass
                self._io.write_u4le(self.len_header)

            if self.header_version == 2:
                pass
                self._io.write_u4le(self.len_dtb)

            if self.header_version == 2:
                pass
                self._io.write_u8le(self.dtb_addr)

            if len(self.header_padding) != self.page_size - self._io.pos():
                raise kaitaistruct.ConsistencyError(u"header_padding", self.page_size - self._io.pos(), len(self.header_padding))
            self._io.write_bytes(self.header_padding)
            self.kernel_img._write__seq(self._io)
            self.ramdisk_img._write__seq(self._io)
            self.second_img._write__seq(self._io)
            if self.header_version > 8:
                pass
                self.dt_img._write__seq(self._io)

            if  (( ((self.header_version == 1) or (self.header_version == 2)) ) and (self.len_recovery_dtbo != 0)) :
                pass
                self._io.write_bytes(self.recovery_dtbo_offset_check)

            if  ((self.header_version == 1) or (self.header_version == 2)) :
                pass
                self.recovery_dtbo_img._write__seq(self._io)

            if self.header_version == 2:
                pass
                self.dtb_img._write__seq(self._io)



        def _check(self):
            if not  ((self.page_size == 2048) or (self.page_size == 4096) or (self.page_size == 8192) or (self.page_size == 16384) or (self.page_size == 32768) or (self.page_size == 65536) or (self.page_size == 131072)) :
                raise kaitaistruct.ValidationNotAnyOfError(self.page_size, None, u"/types/body_v0_v1_v2/seq/7")
            if self.os_version._root != self._root:
                raise kaitaistruct.ConsistencyError(u"os_version", self._root, self.os_version._root)
            if self.os_version._parent != self:
                raise kaitaistruct.ConsistencyError(u"os_version", self, self.os_version._parent)
            if len((self.name).encode(u"ASCII")) > 16:
                raise kaitaistruct.ConsistencyError(u"name", 16, len((self.name).encode(u"ASCII")))
            if KaitaiStream.byte_array_index_of((self.name).encode(u"ASCII"), 0) != -1:
                raise kaitaistruct.ConsistencyError(u"name", -1, KaitaiStream.byte_array_index_of((self.name).encode(u"ASCII"), 0))
            if len((self.cmdline).encode(u"ASCII")) > 512:
                raise kaitaistruct.ConsistencyError(u"cmdline", 512, len((self.cmdline).encode(u"ASCII")))
            if KaitaiStream.byte_array_index_of((self.cmdline).encode(u"ASCII"), 0) != -1:
                raise kaitaistruct.ConsistencyError(u"cmdline", -1, KaitaiStream.byte_array_index_of((self.cmdline).encode(u"ASCII"), 0))
            if len(self.id) != 32:
                raise kaitaistruct.ConsistencyError(u"id", 32, len(self.id))
            if len(self.extra_cmdline) > 1024:
                raise kaitaistruct.ConsistencyError(u"extra_cmdline", 1024, len(self.extra_cmdline))
            if KaitaiStream.byte_array_index_of(self.extra_cmdline, 0) != -1:
                raise kaitaistruct.ConsistencyError(u"extra_cmdline", -1, KaitaiStream.byte_array_index_of(self.extra_cmdline, 0))
            if  ((self.header_version == 1) or (self.header_version == 2)) :
                pass

            if  ((self.header_version == 1) or (self.header_version == 2)) :
                pass

            if  ((self.header_version == 1) or (self.header_version == 2)) :
                pass

            if self.header_version == 2:
                pass

            if self.header_version == 2:
                pass

            if self.kernel_img._root != self._root:
                raise kaitaistruct.ConsistencyError(u"kernel_img", self._root, self.kernel_img._root)
            if self.kernel_img._parent != self:
                raise kaitaistruct.ConsistencyError(u"kernel_img", self, self.kernel_img._parent)
            if self.kernel_img.len_data != self.len_kernel:
                raise kaitaistruct.ConsistencyError(u"kernel_img", self.len_kernel, self.kernel_img.len_data)
            if self.kernel_img.page_size != self.page_size:
                raise kaitaistruct.ConsistencyError(u"kernel_img", self.page_size, self.kernel_img.page_size)
            if self.ramdisk_img._root != self._root:
                raise kaitaistruct.ConsistencyError(u"ramdisk_img", self._root, self.ramdisk_img._root)
            if self.ramdisk_img._parent != self:
                raise kaitaistruct.ConsistencyError(u"ramdisk_img", self, self.ramdisk_img._parent)
            if self.ramdisk_img.len_data != self.len_ramdisk:
                raise kaitaistruct.ConsistencyError(u"ramdisk_img", self.len_ramdisk, self.ramdisk_img.len_data)
            if self.ramdisk_img.page_size != self.page_size:
                raise kaitaistruct.ConsistencyError(u"ramdisk_img", self.page_size, self.ramdisk_img.page_size)
            if self.second_img._root != self._root:
                raise kaitaistruct.ConsistencyError(u"second_img", self._root, self.second_img._root)
            if self.second_img._parent != self:
                raise kaitaistruct.ConsistencyError(u"second_img", self, self.second_img._parent)
            if self.second_img.len_data != self.len_second:
                raise kaitaistruct.ConsistencyError(u"second_img", self.len_second, self.second_img.len_data)
            if self.second_img.page_size != self.page_size:
                raise kaitaistruct.ConsistencyError(u"second_img", self.page_size, self.second_img.page_size)
            if self.header_version > 8:
                pass
                if self.dt_img._root != self._root:
                    raise kaitaistruct.ConsistencyError(u"dt_img", self._root, self.dt_img._root)
                if self.dt_img._parent != self:
                    raise kaitaistruct.ConsistencyError(u"dt_img", self, self.dt_img._parent)
                if self.dt_img.len_data != self.header_version:
                    raise kaitaistruct.ConsistencyError(u"dt_img", self.header_version, self.dt_img.len_data)
                if self.dt_img.page_size != self.page_size:
                    raise kaitaistruct.ConsistencyError(u"dt_img", self.page_size, self.dt_img.page_size)

            if  (( ((self.header_version == 1) or (self.header_version == 2)) ) and (self.len_recovery_dtbo != 0)) :
                pass
                if len(self.recovery_dtbo_offset_check) != 0:
                    raise kaitaistruct.ConsistencyError(u"recovery_dtbo_offset_check", 0, len(self.recovery_dtbo_offset_check))

            if  ((self.header_version == 1) or (self.header_version == 2)) :
                pass
                if self.recovery_dtbo_img._root != self._root:
                    raise kaitaistruct.ConsistencyError(u"recovery_dtbo_img", self._root, self.recovery_dtbo_img._root)
                if self.recovery_dtbo_img._parent != self:
                    raise kaitaistruct.ConsistencyError(u"recovery_dtbo_img", self, self.recovery_dtbo_img._parent)
                if self.recovery_dtbo_img.len_data != self.len_recovery_dtbo:
                    raise kaitaistruct.ConsistencyError(u"recovery_dtbo_img", self.len_recovery_dtbo, self.recovery_dtbo_img.len_data)
                if self.recovery_dtbo_img.page_size != self.page_size:
                    raise kaitaistruct.ConsistencyError(u"recovery_dtbo_img", self.page_size, self.recovery_dtbo_img.page_size)

            if self.header_version == 2:
                pass
                if self.dtb_img._root != self._root:
                    raise kaitaistruct.ConsistencyError(u"dtb_img", self._root, self.dtb_img._root)
                if self.dtb_img._parent != self:
                    raise kaitaistruct.ConsistencyError(u"dtb_img", self, self.dtb_img._parent)
                if self.dtb_img.len_data != self.len_dtb:
                    raise kaitaistruct.ConsistencyError(u"dtb_img", self.len_dtb, self.dtb_img.len_data)
                if self.dtb_img.page_size != self.page_size:
                    raise kaitaistruct.ConsistencyError(u"dtb_img", self.page_size, self.dtb_img.page_size)

            self._dirty = False


    class BodyV3V4(ReadWriteKaitaiStruct):
        """
        .. seealso::
           Git tag "android-17.0.0_r2" - https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#218
        
        
        .. seealso::
           Git tag "android-17.0.0_r2" - https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#324
        """
        def __init__(self, _io=None, _parent=None, _root=None):
            super(AndroidImg.BodyV3V4, self).__init__(_io)
            self._parent = _parent
            self._root = _root

        def _read(self):
            self._raw_header = self._io.read_bytes(4096 - 8)
            _io__raw_header = KaitaiStream(BytesIO(self._raw_header))
            self.header = AndroidImg.HeaderV3V4(_io__raw_header, self, self._root)
            self.header._read()
            self.kernel_img = AndroidImg.PaddedPart(self.header.len_kernel, 4096, self._io, self, self._root)
            self.kernel_img._read()
            self.ramdisk_img = AndroidImg.PaddedPart(self.header.len_ramdisk, 4096, self._io, self, self._root)
            self.ramdisk_img._read()
            if self.header.header_version > 3:
                pass
                self.boot_signature = AndroidImg.PaddedPart(self.header.len_signature, 4096, self._io, self, self._root)
                self.boot_signature._read()

            self._dirty = False


        def _fetch_instances(self):
            pass
            self.header._fetch_instances()
            self.kernel_img._fetch_instances()
            self.ramdisk_img._fetch_instances()
            if self.header.header_version > 3:
                pass
                self.boot_signature._fetch_instances()



        def _write__seq(self, io=None):
            super(AndroidImg.BodyV3V4, self)._write__seq(io)
            _io__raw_header = KaitaiStream(BytesIO(bytearray(4096 - 8)))
            self._io.add_child_stream(_io__raw_header)
            _pos2 = self._io.pos()
            self._io.seek(self._io.pos() + (4096 - 8))
            def handler(parent, _io__raw_header=_io__raw_header):
                self._raw_header = _io__raw_header.to_byte_array()
                if len(self._raw_header) != 4096 - 8:
                    raise kaitaistruct.ConsistencyError(u"raw(header)", 4096 - 8, len(self._raw_header))
                parent.write_bytes(self._raw_header)
            _io__raw_header.write_back_handler = KaitaiStream.WriteBackHandler(_pos2, handler)
            self.header._write__seq(_io__raw_header)
            self.kernel_img._write__seq(self._io)
            self.ramdisk_img._write__seq(self._io)
            if self.header.header_version > 3:
                pass
                self.boot_signature._write__seq(self._io)



        def _check(self):
            if self.header._root != self._root:
                raise kaitaistruct.ConsistencyError(u"header", self._root, self.header._root)
            if self.header._parent != self:
                raise kaitaistruct.ConsistencyError(u"header", self, self.header._parent)
            if self.kernel_img._root != self._root:
                raise kaitaistruct.ConsistencyError(u"kernel_img", self._root, self.kernel_img._root)
            if self.kernel_img._parent != self:
                raise kaitaistruct.ConsistencyError(u"kernel_img", self, self.kernel_img._parent)
            if self.kernel_img.len_data != self.header.len_kernel:
                raise kaitaistruct.ConsistencyError(u"kernel_img", self.header.len_kernel, self.kernel_img.len_data)
            if self.kernel_img.page_size != 4096:
                raise kaitaistruct.ConsistencyError(u"kernel_img", 4096, self.kernel_img.page_size)
            if self.ramdisk_img._root != self._root:
                raise kaitaistruct.ConsistencyError(u"ramdisk_img", self._root, self.ramdisk_img._root)
            if self.ramdisk_img._parent != self:
                raise kaitaistruct.ConsistencyError(u"ramdisk_img", self, self.ramdisk_img._parent)
            if self.ramdisk_img.len_data != self.header.len_ramdisk:
                raise kaitaistruct.ConsistencyError(u"ramdisk_img", self.header.len_ramdisk, self.ramdisk_img.len_data)
            if self.ramdisk_img.page_size != 4096:
                raise kaitaistruct.ConsistencyError(u"ramdisk_img", 4096, self.ramdisk_img.page_size)
            if self.header.header_version > 3:
                pass
                if self.boot_signature._root != self._root:
                    raise kaitaistruct.ConsistencyError(u"boot_signature", self._root, self.boot_signature._root)
                if self.boot_signature._parent != self:
                    raise kaitaistruct.ConsistencyError(u"boot_signature", self, self.boot_signature._parent)
                if self.boot_signature.len_data != self.header.len_signature:
                    raise kaitaistruct.ConsistencyError(u"boot_signature", self.header.len_signature, self.boot_signature.len_data)
                if self.boot_signature.page_size != 4096:
                    raise kaitaistruct.ConsistencyError(u"boot_signature", 4096, self.boot_signature.page_size)

            self._dirty = False


    class HeaderV3V4(ReadWriteKaitaiStruct):
        """
        .. seealso::
           Git tag "android-17.0.0_r2" - https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#263
        
        
        .. seealso::
           Git tag "android-17.0.0_r2" - https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#413
        """
        def __init__(self, _io=None, _parent=None, _root=None):
            super(AndroidImg.HeaderV3V4, self).__init__(_io)
            self._parent = _parent
            self._root = _root

        def _read(self):
            self.len_kernel = self._io.read_u4le()
            self.len_ramdisk = self._io.read_u4le()
            self.os_version = AndroidImg.OsVersion(self._io, self, self._root)
            self.os_version._read()
            self.len_header = self._io.read_u4le()
            self.reserved = self._io.read_bytes(16)
            self.header_version = self._io.read_u4le()
            self.cmdline = (KaitaiStream.bytes_terminate(self._io.read_bytes(1536), 0, False)).decode(u"ASCII")
            if self.header_version > 3:
                pass
                self.len_signature = self._io.read_u4le()

            self._dirty = False


        def _fetch_instances(self):
            pass
            self.os_version._fetch_instances()
            if self.header_version > 3:
                pass



        def _write__seq(self, io=None):
            super(AndroidImg.HeaderV3V4, self)._write__seq(io)
            self._io.write_u4le(self.len_kernel)
            self._io.write_u4le(self.len_ramdisk)
            self.os_version._write__seq(self._io)
            self._io.write_u4le(self.len_header)
            self._io.write_bytes(self.reserved)
            self._io.write_u4le(self.header_version)
            self._io.write_bytes_limit((self.cmdline).encode(u"ASCII"), 1536, 0, 0)
            if self.header_version > 3:
                pass
                self._io.write_u4le(self.len_signature)



        def _check(self):
            if self.os_version._root != self._root:
                raise kaitaistruct.ConsistencyError(u"os_version", self._root, self.os_version._root)
            if self.os_version._parent != self:
                raise kaitaistruct.ConsistencyError(u"os_version", self, self.os_version._parent)
            if len(self.reserved) != 16:
                raise kaitaistruct.ConsistencyError(u"reserved", 16, len(self.reserved))
            if len((self.cmdline).encode(u"ASCII")) > 1536:
                raise kaitaistruct.ConsistencyError(u"cmdline", 1536, len((self.cmdline).encode(u"ASCII")))
            if KaitaiStream.byte_array_index_of((self.cmdline).encode(u"ASCII"), 0) != -1:
                raise kaitaistruct.ConsistencyError(u"cmdline", -1, KaitaiStream.byte_array_index_of((self.cmdline).encode(u"ASCII"), 0))
            if self.header_version > 3:
                pass

            self._dirty = False


    class OsVersion(ReadWriteKaitaiStruct):
        def __init__(self, _io=None, _parent=None, _root=None):
            super(AndroidImg.OsVersion, self).__init__(_io)
            self._parent = _parent
            self._root = _root

        def _read(self):
            self.version = self._io.read_u4le()
            self._dirty = False


        def _fetch_instances(self):
            pass


        def _write__seq(self, io=None):
            super(AndroidImg.OsVersion, self)._write__seq(io)
            self._io.write_u4le(self.version)


        def _check(self):
            self._dirty = False

        @property
        def major(self):
            if hasattr(self, '_m_major'):
                return self._m_major

            self._m_major = self.version >> 25 & 127
            return getattr(self, '_m_major', None)

        def _invalidate_major(self):
            del self._m_major
        @property
        def minor(self):
            if hasattr(self, '_m_minor'):
                return self._m_minor

            self._m_minor = self.version >> 18 & 127
            return getattr(self, '_m_minor', None)

        def _invalidate_minor(self):
            del self._m_minor
        @property
        def month(self):
            if hasattr(self, '_m_month'):
                return self._m_month

            self._m_month = self.version & 15
            return getattr(self, '_m_month', None)

        def _invalidate_month(self):
            del self._m_month
        @property
        def patch(self):
            if hasattr(self, '_m_patch'):
                return self._m_patch

            self._m_patch = self.version >> 11 & 127
            return getattr(self, '_m_patch', None)

        def _invalidate_patch(self):
            del self._m_patch
        @property
        def year(self):
            if hasattr(self, '_m_year'):
                return self._m_year

            self._m_year = (self.version >> 4 & 127) + 2000
            return getattr(self, '_m_year', None)

        def _invalidate_year(self):
            del self._m_year

    class PaddedPart(ReadWriteKaitaiStruct):
        def __init__(self, len_data, page_size, _io=None, _parent=None, _root=None):
            super(AndroidImg.PaddedPart, self).__init__(_io)
            self._parent = _parent
            self._root = _root
            self.len_data = len_data
            self.page_size = page_size

        def _read(self):
            self.data = self._io.read_bytes(self.len_data)
            self.padding = self._io.read_bytes((self.page_size - self.len_data % self.page_size) % self.page_size)
            self._dirty = False


        def _fetch_instances(self):
            pass


        def _write__seq(self, io=None):
            super(AndroidImg.PaddedPart, self)._write__seq(io)
            self._io.write_bytes(self.data)
            self._io.write_bytes(self.padding)


        def _check(self):
            if len(self.data) != self.len_data:
                raise kaitaistruct.ConsistencyError(u"data", self.len_data, len(self.data))
            if len(self.padding) != (self.page_size - self.len_data % self.page_size) % self.page_size:
                raise kaitaistruct.ConsistencyError(u"padding", (self.page_size - self.len_data % self.page_size) % self.page_size, len(self.padding))
            self._dirty = False


    @property
    def header_version(self):
        if self._should_write_header_version:
            self._write_header_version()
        if hasattr(self, '_m_header_version'):
            return self._m_header_version

        if not self.header_version__enabled:
            return None

        _pos = self._io.pos()
        self._io.seek(40)
        self._m_header_version = self._io.read_u4le()
        _ = self._m_header_version
        if not  ((_ <= 4) or (_ > 8)) :
            raise kaitaistruct.ValidationExprError(self._m_header_version, self._io, u"/instances/header_version")
        self._io.seek(_pos)
        return getattr(self, '_m_header_version', None)

    @header_version.setter
    def header_version(self, v):
        self._dirty = True
        self._m_header_version = v

    def _write_header_version(self):
        self._should_write_header_version = False
        _pos = self._io.pos()
        self._io.seek(40)
        self._io.write_u4le(self._m_header_version)
        self._io.seek(_pos)


