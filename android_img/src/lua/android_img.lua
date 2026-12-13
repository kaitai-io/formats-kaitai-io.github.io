-- This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild
--
-- This file is compatible with Lua 5.3

local class = require("class")
require("kaitaistruct")
local str_decode = require("string_decode")
local stringstream = require("string_stream")

-- 
-- An **Android boot image** contains the kernel and the ramdisk that the
-- bootloader of an Android device loads, together with a header that describes
-- them. Recovery images have the same format, and so do
-- [`init_boot` images](https://source.android.com/docs/core/architecture/partitions/generic-boot),
-- which devices launching with Android 13 or later use for the ramdisk.
-- 
-- Header versions 0 to 2 have a configurable page size and optional parts, such
-- as a second-stage bootloader or a device tree blob. Versions 3 and 4 use
-- 4096-byte pages and drop these optional parts. The device tree blob moved to a
-- separate vendor boot image, which this Kaitai Struct implementation doesn't
-- parse. Version 4 can declare a boot signature in the header.
-- 
-- Some images use a variant of the version 0 header. In place of the header
-- version, this variant contains the size (`dt_size`) of a device tree image,
-- which is stored after the other parts. Qualcomm's LK bootloader reads this
-- variant if built without the `OSVERSION_IN_BOOTIMAGE` build option, and
-- tools such as `mkbootimg.py` of LineageOS 22.2 (with `--dt`) write it.
-- 
-- Each part is padded to a whole page. Parsing stops after the padding of the
-- last part that the header declares, so the image can be carved out of a
-- partition dump. Data appended after the image isn't read, for example:
-- 
-- * the 16 KiB boot signature that Generic Kernel Image (GKI) certification
--   [appends](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/gki/certify_bootimg.py#79)
--   without declaring it in the header
-- * the footer that Android Verified Boot (AVB) adds at the end of the
--   partition
-- See also: Source (https://source.android.com/docs/core/architecture/bootloader/boot-image-header)
-- See also: Git tag "android-17.0.0_r2" (https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h)
AndroidImg = class.class(KaitaiStruct)

function AndroidImg:_init(io, parent, root)
  KaitaiStruct._init(self, io)
  self._parent = parent
  self._root = root or self
  self:_read()
end

function AndroidImg:_read()
  self.magic = self._io:read_bytes(8)
  if not(self.magic == "\065\078\068\082\079\073\068\033") then
    error("not equal, expected " .. "\065\078\068\082\079\073\068\033" .. ", but got " .. self.magic)
  end
  local _on =  ((self.header_version < 3) or (self.header_version > 8)) 
  if _on == true then
    self.body = AndroidImg.BodyV0V1V2(self._io, self, self._root)
  else
    self.body = AndroidImg.BodyV3V4(self._io, self, self._root)
  end
end

AndroidImg.property.header_version = {}
function AndroidImg.property.header_version:get()
  if self._m_header_version ~= nil then
    return self._m_header_version
  end

  local _pos = self._io:pos()
  self._io:seek(40)
  self._m_header_version = self._io:read_u4le()
  local _ = self._m_header_version
  if not( ((_ <= 4) or (_ > 8)) ) then
    error("ValidationExprError")
  end
  self._io:seek(_pos)
  return self._m_header_version
end


AndroidImg.BodyV0V1V2 = class.class(KaitaiStruct)

function AndroidImg.BodyV0V1V2:_init(io, parent, root)
  KaitaiStruct._init(self, io)
  self._parent = parent
  self._root = root
  self:_read()
end

function AndroidImg.BodyV0V1V2:_read()
  self.len_kernel = self._io:read_u4le()
  self.kernel_addr = self._io:read_u4le()
  self.len_ramdisk = self._io:read_u4le()
  self.ramdisk_addr = self._io:read_u4le()
  self.len_second = self._io:read_u4le()
  self.second_addr = self._io:read_u4le()
  self.tags_addr = self._io:read_u4le()
  self.page_size = self._io:read_u4le()
  if not( ((self.page_size == 2048) or (self.page_size == 4096) or (self.page_size == 8192) or (self.page_size == 16384) or (self.page_size == 32768) or (self.page_size == 65536) or (self.page_size == 131072)) ) then
    error("ValidationNotAnyOfError")
  end
  self.header_version = self._io:read_u4le()
  self.os_version = AndroidImg.OsVersion(self._io, self, self._root)
  self.name = str_decode.decode(KaitaiStream.bytes_terminate(self._io:read_bytes(16), 0, false), "ASCII")
  self.cmdline = str_decode.decode(KaitaiStream.bytes_terminate(self._io:read_bytes(512), 0, false), "ASCII")
  self.id = self._io:read_bytes(32)
  self.extra_cmdline = KaitaiStream.bytes_terminate(self._io:read_bytes(1024), 0, false)
  if  ((self.header_version == 1) or (self.header_version == 2))  then
    self.len_recovery_dtbo = self._io:read_u4le()
  end
  if  ((self.header_version == 1) or (self.header_version == 2))  then
    self.ofs_recovery_dtbo = self._io:read_u8le()
  end
  if  ((self.header_version == 1) or (self.header_version == 2))  then
    self.len_header = self._io:read_u4le()
  end
  if self.header_version == 2 then
    self.len_dtb = self._io:read_u4le()
  end
  if self.header_version == 2 then
    self.dtb_addr = self._io:read_u8le()
  end
  self.header_padding = self._io:read_bytes(self.page_size - self._io:pos())
  self.kernel_img = AndroidImg.PaddedPart(self.len_kernel, self.page_size, self._io, self, self._root)
  self.ramdisk_img = AndroidImg.PaddedPart(self.len_ramdisk, self.page_size, self._io, self, self._root)
  self.second_img = AndroidImg.PaddedPart(self.len_second, self.page_size, self._io, self, self._root)
  if self.header_version > 8 then
    self.dt_img = AndroidImg.PaddedPart(self.header_version, self.page_size, self._io, self, self._root)
  end
  if  (( ((self.header_version == 1) or (self.header_version == 2)) ) and (self.len_recovery_dtbo ~= 0))  then
    self.recovery_dtbo_offset_check = self._io:read_bytes(0)
    local _ = self.recovery_dtbo_offset_check
    if not(self._io:pos() == self.ofs_recovery_dtbo) then
      error("ValidationExprError")
    end
  end
  if  ((self.header_version == 1) or (self.header_version == 2))  then
    self.recovery_dtbo_img = AndroidImg.PaddedPart(self.len_recovery_dtbo, self.page_size, self._io, self, self._root)
  end
  if self.header_version == 2 then
    self.dtb_img = AndroidImg.PaddedPart(self.len_dtb, self.page_size, self._io, self, self._root)
  end
end

-- 
-- The header and each part start at a multiple of the page size, as
-- the [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#69)
-- says ("all entities are page_size aligned in flash").
-- 
-- Header version (0, 1 or 2). In the variant with a device tree image
-- (`dt_img`), this field contains the size of that image (`dt_size`)
-- instead. This Kaitai Struct implementation takes values above 8 as
-- such a size.
-- 
-- OS version (`major`.`minor`.`patch`) and security patch level
-- (`year`-`month`), packed into 32 bits as the
-- [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#99)
-- describes.
-- 
-- `os_version` is zero if `mkbootimg.py` is given neither an OS
-- version nor a patch level (both
-- [default to 0](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#528)).
-- 
-- AOSP's `mkbootimg.py`
-- [stores a SHA-1 hash](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#229)
-- of all parts and their sizes in this field. The hash is padded with
-- zeros to 32 bytes.
-- 
-- Other tools may store something else. The
-- [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#121)
-- lists "timestamp / checksum / sha1 / etc", and osm0sis's `mkbootimg`
-- can store a
-- [SHA-256 hash](https://github.com/osm0sis/mkbootimg/blob/2375c167cbcb10d1ea2c357b7f0a90625462f9be/mkbootimg.c#L150)
-- instead.
-- 
-- Continuation of `cmdline`. Only the bytes before the first null byte
-- are kept, or all 1024 bytes if there is none.
-- 
-- It's read as bytes and not as text because some images have
-- non-ASCII bytes in this field. For example, TWRP images for the
-- recovery partition of the Barnes & Noble Nook Tablet, such as
-- [`twrp-3.0.0-0-acclaim.img`](https://dl.twrp.me/acclaim/twrp-3.0.0-0-acclaim.img.html)
-- ([archived image](https://web.archive.org/web/20261210185130/https://dl.twrp.me/acclaim/twrp-3.0.0-0-acclaim.img)),
-- have 1024 `FF` bytes in this field. The field was
-- [added in 2013](https://android.googlesource.com/platform/system/core/+/d35ce3563b4d86702cec4c8f7031fb8a1c55cac2%5E%21/);
-- before that, these bytes were part of the padding after the header.
-- 
-- Device tree image, e.g. a Qualcomm
-- [`QCDT`](https://git.codelinaro.org/clo/la/kernel/lk/-/blob/2fc1e3d6a9a4b89faabbd763e4a662965789f951/platform/msm_shared/include/dev_tree.h#L37)
-- or a Samsung [`DTBH`](https://github.com/LineageOS/android_hardware_samsung/blob/66790eac14548304f400261bdd4fa9659b141a9c/dtbhtool/dtbimg.c#L285)
-- table. For example, the TWRP image
-- [`twrp-3.0.0-0-hima.img`](https://dl.twrp.me/hima/twrp-3.0.0-0-hima.img.html)
-- ([archived image](https://web.archive.org/web/20261211152406/https://dl.twrp.me/hima/twrp-3.0.0-0-hima.img))
-- for the HTC One M9 has a `QCDT` table.
-- 
-- Images with this field use a variant of the version 0 header, which
-- has the size of the device tree image (`dt_size`) in place of
-- `header_version`. Qualcomm's LK bootloader
-- [declares `dt_size`](https://git.codelinaro.org/clo/la/kernel/lk/-/blob/2fc1e3d6a9a4b89faabbd763e4a662965789f951/app/aboot/bootimg.h#L60-66)
-- when built without `OSVERSION_IN_BOOTIMAGE`, and it
-- [reads the device tree image right after the second stage](https://git.codelinaro.org/clo/la/kernel/lk/-/blob/2fc1e3d6a9a4b89faabbd763e4a662965789f951/app/aboot/aboot.c#L2038).
-- [`mkbootimg.py --dt`](https://github.com/LineageOS/android_system_tools_mkbootimg/blob/68697756a3ad6a2f123534b21ad55b9d4a97f0b5/mkbootimg.py#L222)
-- of LineageOS 22.2 and osm0sis's
-- [`mkbootimg --dt`](https://github.com/osm0sis/mkbootimg/blob/2375c167cbcb10d1ea2c357b7f0a90625462f9be/mkbootimg.c#L446)
-- write this variant.
-- 
-- Recovery DTBO or ACPIO image: a device tree or ACPI overlay image.
-- Recovery images of non-A/B devices need it, as the
-- [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#157)
-- says. When such a device boots into recovery, the bootloader
-- [can load this overlay](https://source.android.com/docs/core/architecture/bootloader/recovery-images).

-- 
-- See also: Git tag "android-17.0.0_r2" (https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#218)
-- See also: Git tag "android-17.0.0_r2" (https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#324)
AndroidImg.BodyV3V4 = class.class(KaitaiStruct)

function AndroidImg.BodyV3V4:_init(io, parent, root)
  KaitaiStruct._init(self, io)
  self._parent = parent
  self._root = root
  self:_read()
end

function AndroidImg.BodyV3V4:_read()
  self._raw_header = self._io:read_bytes(4096 - 8)
  local _io = KaitaiStream(stringstream(self._raw_header))
  self.header = AndroidImg.HeaderV3V4(_io, self, self._root)
  self.kernel_img = AndroidImg.PaddedPart(self.header.len_kernel, 4096, self._io, self, self._root)
  self.ramdisk_img = AndroidImg.PaddedPart(self.header.len_ramdisk, 4096, self._io, self, self._root)
  if self.header.header_version > 3 then
    self.boot_signature = AndroidImg.PaddedPart(self.header.len_signature, 4096, self._io, self, self._root)
  end
end

-- 
-- Boot signature declared in the header.
-- 
-- In GKI boot images signed with the
-- [deprecated `--gki_signing_*` options](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#552)
-- of `mkbootimg.py`, the boot signature is an AVB vbmeta image that
-- [certifies](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#597)
-- the header, the kernel and the ramdisk.
-- 
-- The header is written and certified before the signature exists, so
-- `mkbootimg.py` declares a
-- [fixed size of 4096 bytes](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#138)
-- and [fills the rest of the signature with zeros](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#609).
-- 
-- `mkbootimg.py` from Android 12 declares these 4096 bytes in
-- [every version 4 image](https://android.googlesource.com/platform/system/tools/mkbootimg/+/865de6aa00d3e8523e832747921fb86f387e1954/mkbootimg.py#129)
-- and [writes only zeros](https://android.googlesource.com/platform/system/tools/mkbootimg/+/865de6aa00d3e8523e832747921fb86f387e1954/mkbootimg.py#580)
-- if no signing key is given, e.g. in TWRP recovery images. Since
-- Android 13, `mkbootimg.py`
-- [declares no boot signature](https://android.googlesource.com/platform/system/tools/mkbootimg/+/6cb944b82c819b691bc21d8228e155f1db07a446/mkbootimg.py#136)
-- in unsigned images.

-- 
-- See also: Git tag "android-17.0.0_r2" (https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#263)
-- See also: Git tag "android-17.0.0_r2" (https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#413)
AndroidImg.HeaderV3V4 = class.class(KaitaiStruct)

function AndroidImg.HeaderV3V4:_init(io, parent, root)
  KaitaiStruct._init(self, io)
  self._parent = parent
  self._root = root
  self:_read()
end

function AndroidImg.HeaderV3V4:_read()
  self.len_kernel = self._io:read_u4le()
  self.len_ramdisk = self._io:read_u4le()
  self.os_version = AndroidImg.OsVersion(self._io, self, self._root)
  self.len_header = self._io:read_u4le()
  self.reserved = self._io:read_bytes(16)
  self.header_version = self._io:read_u4le()
  self.cmdline = str_decode.decode(KaitaiStream.bytes_terminate(self._io:read_bytes(1536), 0, false), "ASCII")
  if self.header_version > 3 then
    self.len_signature = self._io:read_u4le()
  end
end

-- 
-- OS version and security patch level, as in versions 0 to 2.
-- 
-- GKI boot images from Android 13 on set `os_version` to zero, as
-- [documented](https://source.android.com/docs/core/architecture/kernel/gki-android13-5_10-release-builds#boot-image-os-version-spl)
-- for GKI releases. Device builds store the OS version and the security
-- patch level in AVB properties instead.

AndroidImg.OsVersion = class.class(KaitaiStruct)

function AndroidImg.OsVersion:_init(io, parent, root)
  KaitaiStruct._init(self, io)
  self._parent = parent
  self._root = root
  self:_read()
end

function AndroidImg.OsVersion:_read()
  self.version = self._io:read_u4le()
end

AndroidImg.OsVersion.property.major = {}
function AndroidImg.OsVersion.property.major:get()
  if self._m_major ~= nil then
    return self._m_major
  end

  self._m_major = self.version >> 25 & 127
  return self._m_major
end

AndroidImg.OsVersion.property.minor = {}
function AndroidImg.OsVersion.property.minor:get()
  if self._m_minor ~= nil then
    return self._m_minor
  end

  self._m_minor = self.version >> 18 & 127
  return self._m_minor
end

AndroidImg.OsVersion.property.month = {}
function AndroidImg.OsVersion.property.month:get()
  if self._m_month ~= nil then
    return self._m_month
  end

  self._m_month = self.version & 15
  return self._m_month
end

AndroidImg.OsVersion.property.patch = {}
function AndroidImg.OsVersion.property.patch:get()
  if self._m_patch ~= nil then
    return self._m_patch
  end

  self._m_patch = self.version >> 11 & 127
  return self._m_patch
end

AndroidImg.OsVersion.property.year = {}
function AndroidImg.OsVersion.property.year:get()
  if self._m_year ~= nil then
    return self._m_year
  end

  self._m_year = (self.version >> 4 & 127) + 2000
  return self._m_year
end


AndroidImg.PaddedPart = class.class(KaitaiStruct)

function AndroidImg.PaddedPart:_init(len_data, page_size, io, parent, root)
  KaitaiStruct._init(self, io)
  self._parent = parent
  self._root = root
  self.len_data = len_data
  self.page_size = page_size
  self:_read()
end

function AndroidImg.PaddedPart:_read()
  self.data = self._io:read_bytes(self.len_data)
  self.padding = self._io:read_bytes((self.page_size - self.len_data % self.page_size) % self.page_size)
end


