# This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild
# type: ignore

import kaitaistruct
from kaitaistruct import KaitaiStruct, KaitaiStream, BytesIO


if getattr(kaitaistruct, 'API_VERSION', (0, 9)) < (0, 11):
    raise Exception("Incompatible Kaitai Struct Python API: 0.11 or later is required, but you have %s" % (kaitaistruct.__version__))

class AndroidImg(KaitaiStruct):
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
    def __init__(self, _io, _parent=None, _root=None):
        super(AndroidImg, self).__init__(_io)
        self._parent = _parent
        self._root = _root or self
        self._read()

    def _read(self):
        self.magic = self._io.read_bytes(8)
        if not self.magic == b"\x41\x4E\x44\x52\x4F\x49\x44\x21":
            raise kaitaistruct.ValidationNotEqualError(b"\x41\x4E\x44\x52\x4F\x49\x44\x21", self.magic, self._io, u"/seq/0")
        _on =  ((self.header_version < 3) or (self.header_version > 8)) 
        if _on == True:
            pass
            self.body = AndroidImg.BodyV0V1V2(self._io, self, self._root)
        else:
            pass
            self.body = AndroidImg.BodyV3V4(self._io, self, self._root)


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


    class BodyV0V1V2(KaitaiStruct):
        def __init__(self, _io, _parent=None, _root=None):
            super(AndroidImg.BodyV0V1V2, self).__init__(_io)
            self._parent = _parent
            self._root = _root
            self._read()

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
            self.ramdisk_img = AndroidImg.PaddedPart(self.len_ramdisk, self.page_size, self._io, self, self._root)
            self.second_img = AndroidImg.PaddedPart(self.len_second, self.page_size, self._io, self, self._root)
            if self.header_version > 8:
                pass
                self.dt_img = AndroidImg.PaddedPart(self.header_version, self.page_size, self._io, self, self._root)

            if  (( ((self.header_version == 1) or (self.header_version == 2)) ) and (self.len_recovery_dtbo != 0)) :
                pass
                self.recovery_dtbo_offset_check = self._io.read_bytes(0)
                _ = self.recovery_dtbo_offset_check
                if not self._io.pos() == self.ofs_recovery_dtbo:
                    raise kaitaistruct.ValidationExprError(self.recovery_dtbo_offset_check, self._io, u"/types/body_v0_v1_v2/seq/24")

            if  ((self.header_version == 1) or (self.header_version == 2)) :
                pass
                self.recovery_dtbo_img = AndroidImg.PaddedPart(self.len_recovery_dtbo, self.page_size, self._io, self, self._root)

            if self.header_version == 2:
                pass
                self.dtb_img = AndroidImg.PaddedPart(self.len_dtb, self.page_size, self._io, self, self._root)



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



    class BodyV3V4(KaitaiStruct):
        """
        .. seealso::
           Git tag "android-17.0.0_r2" - https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#218
        
        
        .. seealso::
           Git tag "android-17.0.0_r2" - https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#324
        """
        def __init__(self, _io, _parent=None, _root=None):
            super(AndroidImg.BodyV3V4, self).__init__(_io)
            self._parent = _parent
            self._root = _root
            self._read()

        def _read(self):
            self._raw_header = self._io.read_bytes(4096 - 8)
            _io__raw_header = KaitaiStream(BytesIO(self._raw_header))
            self.header = AndroidImg.HeaderV3V4(_io__raw_header, self, self._root)
            self.kernel_img = AndroidImg.PaddedPart(self.header.len_kernel, 4096, self._io, self, self._root)
            self.ramdisk_img = AndroidImg.PaddedPart(self.header.len_ramdisk, 4096, self._io, self, self._root)
            if self.header.header_version > 3:
                pass
                self.boot_signature = AndroidImg.PaddedPart(self.header.len_signature, 4096, self._io, self, self._root)



        def _fetch_instances(self):
            pass
            self.header._fetch_instances()
            self.kernel_img._fetch_instances()
            self.ramdisk_img._fetch_instances()
            if self.header.header_version > 3:
                pass
                self.boot_signature._fetch_instances()



    class HeaderV3V4(KaitaiStruct):
        """
        .. seealso::
           Git tag "android-17.0.0_r2" - https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#263
        
        
        .. seealso::
           Git tag "android-17.0.0_r2" - https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#413
        """
        def __init__(self, _io, _parent=None, _root=None):
            super(AndroidImg.HeaderV3V4, self).__init__(_io)
            self._parent = _parent
            self._root = _root
            self._read()

        def _read(self):
            self.len_kernel = self._io.read_u4le()
            self.len_ramdisk = self._io.read_u4le()
            self.os_version = AndroidImg.OsVersion(self._io, self, self._root)
            self.len_header = self._io.read_u4le()
            self.reserved = self._io.read_bytes(16)
            self.header_version = self._io.read_u4le()
            self.cmdline = (KaitaiStream.bytes_terminate(self._io.read_bytes(1536), 0, False)).decode(u"ASCII")
            if self.header_version > 3:
                pass
                self.len_signature = self._io.read_u4le()



        def _fetch_instances(self):
            pass
            self.os_version._fetch_instances()
            if self.header_version > 3:
                pass



    class OsVersion(KaitaiStruct):
        def __init__(self, _io, _parent=None, _root=None):
            super(AndroidImg.OsVersion, self).__init__(_io)
            self._parent = _parent
            self._root = _root
            self._read()

        def _read(self):
            self.version = self._io.read_u4le()


        def _fetch_instances(self):
            pass

        @property
        def major(self):
            if hasattr(self, '_m_major'):
                return self._m_major

            self._m_major = self.version >> 25 & 127
            return getattr(self, '_m_major', None)

        @property
        def minor(self):
            if hasattr(self, '_m_minor'):
                return self._m_minor

            self._m_minor = self.version >> 18 & 127
            return getattr(self, '_m_minor', None)

        @property
        def month(self):
            if hasattr(self, '_m_month'):
                return self._m_month

            self._m_month = self.version & 15
            return getattr(self, '_m_month', None)

        @property
        def patch(self):
            if hasattr(self, '_m_patch'):
                return self._m_patch

            self._m_patch = self.version >> 11 & 127
            return getattr(self, '_m_patch', None)

        @property
        def year(self):
            if hasattr(self, '_m_year'):
                return self._m_year

            self._m_year = (self.version >> 4 & 127) + 2000
            return getattr(self, '_m_year', None)


    class PaddedPart(KaitaiStruct):
        def __init__(self, len_data, page_size, _io, _parent=None, _root=None):
            super(AndroidImg.PaddedPart, self).__init__(_io)
            self._parent = _parent
            self._root = _root
            self.len_data = len_data
            self.page_size = page_size
            self._read()

        def _read(self):
            self.data = self._io.read_bytes(self.len_data)
            self.padding = self._io.read_bytes((self.page_size - self.len_data % self.page_size) % self.page_size)


        def _fetch_instances(self):
            pass


    @property
    def header_version(self):
        if hasattr(self, '_m_header_version'):
            return self._m_header_version

        _pos = self._io.pos()
        self._io.seek(40)
        self._m_header_version = self._io.read_u4le()
        _ = self._m_header_version
        if not  ((_ <= 4) or (_ > 8)) :
            raise kaitaistruct.ValidationExprError(self._m_header_version, self._io, u"/instances/header_version")
        self._io.seek(_pos)
        return getattr(self, '_m_header_version', None)


