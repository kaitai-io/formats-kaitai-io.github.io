-- This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild
--
-- This file is compatible with Lua 5.3

local class = require("class")
require("kaitaistruct")
local str_decode = require("string_decode")
local utils = require("utils")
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
-- For versions 3 and 4, parsing ends where the parts declared in the header end,
-- so the image can be carved out of a partition dump. Data appended after
-- these parts isn't read, for example:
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
  local _on = self.header_version < 3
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
  if not(self._m_header_version <= 4) then
    error("ValidationGreaterThanError")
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
  self.kernel = AndroidImg.Load(self._io, self, self._root)
  self.ramdisk = AndroidImg.Load(self._io, self, self._root)
  self.second = AndroidImg.Load(self._io, self, self._root)
  self.tags_load = self._io:read_u4le()
  self.page_size = self._io:read_u4le()
  self.header_version = self._io:read_u4le()
  self.os_version = AndroidImg.OsVersion(self._io, self, self._root)
  self.name = str_decode.decode(KaitaiStream.bytes_terminate(self._io:read_bytes(16), 0, false), "ASCII")
  self.cmdline = str_decode.decode(KaitaiStream.bytes_terminate(self._io:read_bytes(512), 0, false), "ASCII")
  self.sha = self._io:read_bytes(32)
  self.extra_cmdline = str_decode.decode(KaitaiStream.bytes_terminate(self._io:read_bytes(1024), 0, false), "ASCII")
  if self.header_version > 0 then
    self.recovery_dtbo = AndroidImg.SizeOffset(self._io, self, self._root)
  end
  if self.header_version > 0 then
    self.boot_header_size = self._io:read_u4le()
  end
  if self.header_version > 1 then
    self.dtb = AndroidImg.LoadLong(self._io, self, self._root)
  end
end

-- 
-- base loading address.
AndroidImg.BodyV0V1V2.property.base = {}
function AndroidImg.BodyV0V1V2.property.base:get()
  if self._m_base ~= nil then
    return self._m_base
  end

  self._m_base = self.kernel.addr - 32768
  return self._m_base
end

AndroidImg.BodyV0V1V2.property.dtb_img = {}
function AndroidImg.BodyV0V1V2.property.dtb_img:get()
  if self._m_dtb_img ~= nil then
    return self._m_dtb_img
  end

  if  ((self.header_version > 1) and (self.dtb.size > 0))  then
    local _pos = self._io:pos()
    self._io:seek(math.floor(((((((self.page_size + self.kernel.size) + self.ramdisk.size) + self.second.size) + self.recovery_dtbo.size) + self.page_size) - 1) / self.page_size) * self.page_size)
    self._m_dtb_img = self._io:read_bytes(self.dtb.size)
    self._io:seek(_pos)
  end
  return self._m_dtb_img
end

-- 
-- dtb offset from base.
AndroidImg.BodyV0V1V2.property.dtb_offset = {}
function AndroidImg.BodyV0V1V2.property.dtb_offset:get()
  if self._m_dtb_offset ~= nil then
    return self._m_dtb_offset
  end

  if self.header_version > 1 then
    self._m_dtb_offset = utils.box_unwrap((self.dtb.addr > 0) and utils.box_wrap(self.dtb.addr - self.base) or (0))
  end
  return self._m_dtb_offset
end

AndroidImg.BodyV0V1V2.property.kernel_img = {}
function AndroidImg.BodyV0V1V2.property.kernel_img:get()
  if self._m_kernel_img ~= nil then
    return self._m_kernel_img
  end

  local _pos = self._io:pos()
  self._io:seek(self.page_size)
  self._m_kernel_img = self._io:read_bytes(self.kernel.size)
  self._io:seek(_pos)
  return self._m_kernel_img
end

-- 
-- kernel offset from base.
AndroidImg.BodyV0V1V2.property.kernel_offset = {}
function AndroidImg.BodyV0V1V2.property.kernel_offset:get()
  if self._m_kernel_offset ~= nil then
    return self._m_kernel_offset
  end

  self._m_kernel_offset = self.kernel.addr - self.base
  return self._m_kernel_offset
end

AndroidImg.BodyV0V1V2.property.ramdisk_img = {}
function AndroidImg.BodyV0V1V2.property.ramdisk_img:get()
  if self._m_ramdisk_img ~= nil then
    return self._m_ramdisk_img
  end

  if self.ramdisk.size > 0 then
    local _pos = self._io:pos()
    self._io:seek(math.floor((((self.page_size + self.kernel.size) + self.page_size) - 1) / self.page_size) * self.page_size)
    self._m_ramdisk_img = self._io:read_bytes(self.ramdisk.size)
    self._io:seek(_pos)
  end
  return self._m_ramdisk_img
end

-- 
-- ramdisk offset from base.
AndroidImg.BodyV0V1V2.property.ramdisk_offset = {}
function AndroidImg.BodyV0V1V2.property.ramdisk_offset:get()
  if self._m_ramdisk_offset ~= nil then
    return self._m_ramdisk_offset
  end

  self._m_ramdisk_offset = utils.box_unwrap((self.ramdisk.addr > 0) and utils.box_wrap(self.ramdisk.addr - self.base) or (0))
  return self._m_ramdisk_offset
end

AndroidImg.BodyV0V1V2.property.recovery_dtbo_img = {}
function AndroidImg.BodyV0V1V2.property.recovery_dtbo_img:get()
  if self._m_recovery_dtbo_img ~= nil then
    return self._m_recovery_dtbo_img
  end

  if  ((self.header_version > 0) and (self.recovery_dtbo.size > 0))  then
    local _pos = self._io:pos()
    self._io:seek(self.recovery_dtbo.offset)
    self._m_recovery_dtbo_img = self._io:read_bytes(self.recovery_dtbo.size)
    self._io:seek(_pos)
  end
  return self._m_recovery_dtbo_img
end

AndroidImg.BodyV0V1V2.property.second_img = {}
function AndroidImg.BodyV0V1V2.property.second_img:get()
  if self._m_second_img ~= nil then
    return self._m_second_img
  end

  if self.second.size > 0 then
    local _pos = self._io:pos()
    self._io:seek(math.floor(((((self.page_size + self.kernel.size) + self.ramdisk.size) + self.page_size) - 1) / self.page_size) * self.page_size)
    self._m_second_img = self._io:read_bytes(self.second.size)
    self._io:seek(_pos)
  end
  return self._m_second_img
end

-- 
-- 2nd bootloader offset from base.
AndroidImg.BodyV0V1V2.property.second_offset = {}
function AndroidImg.BodyV0V1V2.property.second_offset:get()
  if self._m_second_offset ~= nil then
    return self._m_second_offset
  end

  self._m_second_offset = utils.box_unwrap((self.second.addr > 0) and utils.box_wrap(self.second.addr - self.base) or (0))
  return self._m_second_offset
end

-- 
-- tags offset from base.
AndroidImg.BodyV0V1V2.property.tags_offset = {}
function AndroidImg.BodyV0V1V2.property.tags_offset:get()
  if self._m_tags_offset ~= nil then
    return self._m_tags_offset
  end

  self._m_tags_offset = self.tags_load - self.base
  return self._m_tags_offset
end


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
  self.kernel_img = self._io:read_bytes(self.header.len_kernel)
  self.kernel_padding = self._io:read_bytes((4096 - self.header.len_kernel % 4096) % 4096)
  self.ramdisk_img = self._io:read_bytes(self.header.len_ramdisk)
  self.ramdisk_padding = self._io:read_bytes((4096 - self.header.len_ramdisk % 4096) % 4096)
  if self.header.header_version > 3 then
    self.boot_signature = self._io:read_bytes(self.header.len_signature)
  end
  if self.header.header_version > 3 then
    self.boot_signature_padding = self._io:read_bytes((4096 - self.header.len_signature % 4096) % 4096)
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

AndroidImg.Load = class.class(KaitaiStruct)

function AndroidImg.Load:_init(io, parent, root)
  KaitaiStruct._init(self, io)
  self._parent = parent
  self._root = root
  self:_read()
end

function AndroidImg.Load:_read()
  self.size = self._io:read_u4le()
  self.addr = self._io:read_u4le()
end


AndroidImg.LoadLong = class.class(KaitaiStruct)

function AndroidImg.LoadLong:_init(io, parent, root)
  KaitaiStruct._init(self, io)
  self._parent = parent
  self._root = root
  self:_read()
end

function AndroidImg.LoadLong:_read()
  self.size = self._io:read_u4le()
  self.addr = self._io:read_u8le()
end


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


AndroidImg.SizeOffset = class.class(KaitaiStruct)

function AndroidImg.SizeOffset:_init(io, parent, root)
  KaitaiStruct._init(self, io)
  self._parent = parent
  self._root = root
  self:_read()
end

function AndroidImg.SizeOffset:_read()
  self.size = self._io:read_u4le()
  self.offset = self._io:read_u8le()
end


