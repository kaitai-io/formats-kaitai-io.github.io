-- This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild
--
-- This file is compatible with Lua 5.3

local class = require("class")
require("kaitaistruct")
local utils = require("utils")
local str_decode = require("string_decode")

-- 
-- A **DFU (Device Firmware Upgrade) file** contains firmware for a USB
-- device that supports DFU, the USB device class for firmware updates.
-- Host tools such as [dfu-util](https://dfu-util.sourceforge.net/)
-- and [fwupd](https://github.com/fwupd/fwupd)
-- check the file and write the firmware to the device. STM32
-- microcontrollers, System76 Launch keyboards and the Flipper Zero are
-- among the devices updated this way.
-- 
-- This Kaitai Struct implementation parses two DFU formats, both with the
-- `.dfu` extension:
-- 
-- * A **plain DFU file** is the firmware followed by the DFU suffix. The
--   suffix contains the USB vendor ID and product ID of the device to be
--   updated and ends with a CRC.
-- * **DfuSe** is an extension of DFU by STMicroelectronics (ST). A DfuSe file
--   starts with a prefix that begins with `DfuSe`. Then come the targets,
--   which ST's specification UM0391
--   [calls images](https://rc.fdr.hu/UM0391.pdf#page=5).
--   Each target contains elements, and each element is a block of data with
--   its address on the device. The file ends with the same DFU suffix as a
--   plain DFU file.
-- 
-- A file that starts with `DfuSe` is parsed as a DfuSe file, and any other
-- file as a plain DFU file. This implementation reads a DfuSe file from the
-- start and stops right after the suffix, so a DfuSe file can also be parsed
-- at the start of a larger stream, e.g. when carving the DfuSe file out of a
-- larger file. In contrast, a plain DFU file has no length field at its
-- start, so this implementation reads the suffix from the end of the stream.
-- Therefore, a plain DFU file **must end where the stream ends**.
-- 
-- For plain DFU files, this implementation checks the `UFD` signature and
-- that `len_suffix` is at least 16 and at most the file size, as dfu-util
-- does. There are two differences from dfu-util:
-- 
-- * The CRC isn't checked.
-- * `dfu_version` must be 0x0100, as DFU 1.1 specifies. dfu-util accepts
--   any value.
-- 
-- For DfuSe files, this Kaitai Struct implementation checks what ST's own
-- reader (the `STDFUFiles` library of ST's DfuSe Demo) checks, with these
-- differences:
-- 
-- * The CRC isn't checked.
-- * ST's reader takes the suffix from the last 16 bytes of the file, while
--   this Kaitai Struct implementation reads the suffix right after the last
--   target. ST's reader therefore rejects a file with extra bytes after the
--   suffix, but this implementation ignores such bytes. Extra bytes between
--   the last target and the suffix are the opposite case: ST's reader
--   doesn't notice them, but this implementation rejects them.
-- * `len_file`, `len_elements` and `has_name_raw` are checked, although ST's
--   reader doesn't check them.
-- * Target names are decoded as ASCII, so in some Kaitai Struct target
--   languages (e.g. Python), a name with a byte above 0x7F would fail to
--   parse.
-- 
-- UM0391 says that the fields of the
-- [prefix](https://rc.fdr.hu/UM0391.pdf#page=4)
-- and of the
-- [targets and elements](https://rc.fdr.hu/UM0391.pdf#page=6)
-- are big-endian. However, ST's own code, dfu-util, fwupd and all files
-- examined use little-endian, and so does this Kaitai Struct implementation.
-- 
-- Test files:
-- 
-- * <https://github.com/STMicroelectronics/STM32CubeF0/blob/693b250128d3505fe0ecf00c6271e2fa1d38f74f/Projects/STM32F072B-Discovery/Applications/USB_Device/DFU_Standalone/Binary/STM32F072B-Discovery_SysTick_0x08007000.dfu> -
--   a DfuSe file from ST's examples for the STM32F072B-Discovery board.
-- * <https://micropython.org/download/ESPRUINO_PICO/> - DfuSe files with
--   MicroPython for the Espruino Pico board. The download pages of many
--   other STM32 boards have such files too.
-- * <https://github.com/particle-iot/device-os/releases/download/spark_11/core-firmware.dfu> -
--   a plain DFU file with the firmware for Particle's Core board.
-- * <https://github.com/fwupd/fwupd-test-firmware/tree/e4ed048a3d5bbd1f1df08702052277959cca7e80/ci-tests/plugins/dfu/tests> -
--   fwupd's plain DFU test files.
-- See also: USB DFU 1.1, Appendix B "DFU File Suffix" (https://www.usb.org/sites/default/files/DFU_1.1.pdf#page=40)
-- See also: UM0391 "DfuSe File Format Specification" (ST, Rev 1) (https://rc.fdr.hu/UM0391.pdf)
-- See also: ST's DfuSe reader and writer (DfuSe Demo V3.0.6, mirrored by Gadgetoid) (https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/STDFUFiles/DFUFILE.CPP)
-- See also: dfu-util's DFU file reader (Git tag "v0.11") (https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_file.c)
Dfu = class.class(KaitaiStruct)

function Dfu:_init(io, parent, root)
  KaitaiStruct._init(self, io)
  self._parent = parent
  self._root = root or self
  self:_read()
end

function Dfu:_read()
  if self.is_dfuse then
    self.dfuse = Dfu.Dfuse(self._io, self, self._root)
  end
  if not(self.is_dfuse) then
    self.firmware = self._io:read_bytes(self._io:size() - self.len_suffix_at_end)
  end
  self.suffix = Dfu.Suffix(self.is_dfuse, self._io, self, self._root)
end

Dfu.property.bytes_lookahead = {}
function Dfu.property.bytes_lookahead:get()
  if self._m_bytes_lookahead ~= nil then
    return self._m_bytes_lookahead
  end

  local _pos = self._io:pos()
  self._io:seek(0)
  self._m_bytes_lookahead = self._io:read_bytes(5)
  self._io:seek(_pos)
  return self._m_bytes_lookahead
end

Dfu.property.is_dfuse = {}
function Dfu.property.is_dfuse:get()
  if self._m_is_dfuse ~= nil then
    return self._m_is_dfuse
  end

  self._m_is_dfuse = self.bytes_lookahead == "\068\102\117\083\101"
  return self._m_is_dfuse
end

-- 
-- `<suffix>.len_suffix`, read from the end of a plain DFU file to find
-- where the firmware ends.
Dfu.property.len_suffix_at_end = {}
function Dfu.property.len_suffix_at_end:get()
  if self._m_len_suffix_at_end ~= nil then
    return self._m_len_suffix_at_end
  end

  if not(self.is_dfuse) then
    local _pos = self._io:pos()
    self._io:seek(self._io:size() - 5)
    self._m_len_suffix_at_end = self._io:read_u1()
    if not(self._m_len_suffix_at_end >= 16) then
      error("ValidationLessThanError")
    end
    if not(self._m_len_suffix_at_end <= self._io:size()) then
      error("ValidationGreaterThanError")
    end
    self._io:seek(_pos)
  end
  return self._m_len_suffix_at_end
end

-- 
-- The firmware. dfu-util
-- [sends](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_load.c#l113)
-- everything before the suffix to the device. Some devices expect a
-- prefix of their own at the start of the firmware, e.g. TI Stellaris
-- and NXP LPC microcontrollers. dfu-util's `dfu-prefix` tool
-- [can add either of these prefixes](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_file.c#l381).
-- This Kaitai Struct implementation leaves such a prefix in `firmware`.

-- 
-- The DfuSe prefix (`DFUPREFIX` in UM0391 and ST's code) and the
-- targets.
Dfu.Dfuse = class.class(KaitaiStruct)

function Dfu.Dfuse:_init(io, parent, root)
  KaitaiStruct._init(self, io)
  self._parent = parent
  self._root = root
  self:_read()
end

function Dfu.Dfuse:_read()
  self.magic = self._io:read_bytes(5)
  if not(self.magic == "\068\102\117\083\101") then
    error("not equal, expected " .. "\068\102\117\083\101" .. ", but got " .. self.magic)
  end
  self.version = self._io:read_u1()
  if not(self.version == 1) then
    error("not equal, expected " .. 1 .. ", but got " .. self.version)
  end
  self.len_file = self._io:read_u4le()
  self.num_targets = self._io:read_u1()
  self.targets = {}
  for i = 0, self.num_targets - 1 do
    self.targets[i + 1] = Dfu.Target(self._io, self, self._root)
  end
  self._unnamed5 = self._io:read_bytes(0)
  local _ = self._unnamed5
  if not( ((self.len_file == self._io:pos()) or (self.len_file == self._io:pos() + 16)) ) then
    error("ValidationExprError")
  end
end

-- 
-- Length of the file, either with or without the 16-byte suffix
-- (writers differ).

Dfu.Element = class.class(KaitaiStruct)

function Dfu.Element:_init(io, parent, root)
  KaitaiStruct._init(self, io)
  self._parent = parent
  self._root = root
  self:_read()
end

function Dfu.Element:_read()
  self.address = self._io:read_u4le()
  self.len_data = self._io:read_u4le()
  self.data = self._io:read_bytes(self.len_data)
end

-- 
-- Address on the device where `data` is written.

Dfu.Suffix = class.class(KaitaiStruct)

function Dfu.Suffix:_init(is_dfuse, io, parent, root)
  KaitaiStruct._init(self, io)
  self._parent = parent
  self._root = root
  self.is_dfuse = is_dfuse
  self:_read()
end

function Dfu.Suffix:_read()
  if not(self.is_dfuse) then
    self.extra = self._io:read_bytes(self._parent.len_suffix_at_end - 16)
  end
  self.firmware_version = self._io:read_u2le()
  self.product_id = self._io:read_u2le()
  self.vendor_id = self._io:read_u2le()
  self.dfu_version = self._io:read_u2le()
  if not(self.dfu_version == utils.box_unwrap((self.is_dfuse) and utils.box_wrap(282) or (256))) then
    error("not equal, expected " .. utils.box_unwrap((self.is_dfuse) and utils.box_wrap(282) or (256)) .. ", but got " .. self.dfu_version)
  end
  self.magic = self._io:read_bytes(3)
  if not(self.magic == "\085\070\068") then
    error("not equal, expected " .. "\085\070\068" .. ", but got " .. self.magic)
  end
  self.len_suffix = self._io:read_u1()
  if not(self.len_suffix == utils.box_unwrap((self.is_dfuse) and utils.box_wrap(16) or (self._parent.len_suffix_at_end))) then
    error("not equal, expected " .. utils.box_unwrap((self.is_dfuse) and utils.box_wrap(16) or (self._parent.len_suffix_at_end)) .. ", but got " .. self.len_suffix)
  end
  self.crc32 = self._io:read_u4le()
end

-- 
-- Fields that vendors or later revisions of DFU add before the
-- standard fields of the suffix, as
-- [DFU 1.1](https://www.usb.org/sites/default/files/DFU_1.1.pdf#page=40)
-- allows. fwupd's test file
-- [`metadata.dfu`](https://github.com/fwupd/fwupd-test-firmware/blob/e4ed048a3d5bbd1f1df08702052277959cca7e80/ci-tests/plugins/dfu/tests/metadata.dfu)
-- has 13 bytes here.
-- 
-- Version of the firmware as a BCD number, or 0xFFFF if none is
-- given.
-- 
-- USB product ID of the device to be updated, or 0xFFFF for any
-- product of the vendor.
-- 
-- USB vendor ID of the device to be updated, or 0xFFFF for any
-- device. Vendor and product IDs are listed at
-- <http://www.linux-usb.org/usb.ids>.
-- 
-- Version of the DFU specification: 0x0100 in plain DFU files and
-- 0x011A in DfuSe files. dfu-util
-- [calls 0x011A](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfuse.c#l758)
-- "DfuSe file version 1.1a".
-- 
-- Length of the suffix, from `extra` (if any) to `crc32`.
-- 
-- CRC-32 of all bytes of the file before this field, without the
-- final XOR of the usual CRC-32. In Python, this is
-- `zlib.crc32(data) ^ 0xffffffff`, where `data` contains these bytes.
-- 
-- This Kaitai Struct implementation doesn't check the CRC.
-- [ST's reader](https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/STDFUFiles/DFUFILE.CPP#L152),
-- [dfu-util](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_file.c#l301)
-- and
-- [fwupd](https://github.com/fwupd/fwupd/blob/27be80ac78856aeb297d7ce7b0c6eead6682d6ec/libfwupdplugin/fu-dfu-firmware.c#L253-L264)
-- do.

-- 
-- The target prefix (`TARGETPREFIX` in ST's code) and the elements.
-- UM0391 calls this a DFU image.
Dfu.Target = class.class(KaitaiStruct)

function Dfu.Target:_init(io, parent, root)
  KaitaiStruct._init(self, io)
  self._parent = parent
  self._root = root
  self:_read()
end

function Dfu.Target:_read()
  self.magic = self._io:read_bytes(6)
  if not(self.magic == "\084\097\114\103\101\116") then
    error("not equal, expected " .. "\084\097\114\103\101\116" .. ", but got " .. self.magic)
  end
  self.alt_setting = self._io:read_u1()
  self.has_name_raw = self._io:read_u4le()
  if not( ((self.has_name_raw == 0) or (self.has_name_raw == 1)) ) then
    error("ValidationNotAnyOfError")
  end
  if self.has_name then
    self.name = str_decode.decode(KaitaiStream.bytes_terminate(self._io:read_bytes(255), 0, false), "ASCII")
  end
  if not(self.has_name) then
    self.unused_name = self._io:read_bytes(255)
  end
  self.len_elements = self._io:read_u4le()
  self.num_elements = self._io:read_u4le()
  if self.ofs_elements < 0 then
    self._unnamed7 = self._io:read_bytes(0)
  end
  self.elements = {}
  for i = 0, self.num_elements - 1 do
    self.elements[i + 1] = Dfu.Element(self._io, self, self._root)
  end
  self._unnamed9 = self._io:read_bytes(0)
  local _ = self._unnamed9
  if not(self._io:pos() - self.ofs_elements == self.len_elements) then
    error("ValidationExprError")
  end
end

Dfu.Target.property.has_name = {}
function Dfu.Target.property.has_name:get()
  if self._m_has_name ~= nil then
    return self._m_has_name
  end

  self._m_has_name = self.has_name_raw ~= 0
  return self._m_has_name
end

Dfu.Target.property.ofs_elements = {}
function Dfu.Target.property.ofs_elements:get()
  if self._m_ofs_elements ~= nil then
    return self._m_ofs_elements
  end

  self._m_ofs_elements = self._io:pos()
  return self._m_ofs_elements
end

-- 
-- Alternate setting of the device's DFU interface to use when writing
-- the target.
-- 
-- Name of the target, e.g. `Flipper Zero F7` or `ST...`. The three
-- dots are part of the name: `ST...` is the default name in
-- [ST's DfuFileMgr](https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/DfuFileMgr/DfuFileMgrDlg.cpp#L53)
-- and in dfu-util v0.11's
-- [`dfuse-pack.py`](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/dfuse-pack.py#l17).
-- 
-- ST's tools write names in the Windows ANSI code page of the
-- writer's system
-- ([build settings](https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/DfuFileMgr/DfuFileMgr.vcxproj#L28-L51)).
-- This Kaitai Struct implementation decodes names as ASCII, which all
-- Windows ANSI code pages share. All names in the files examined are
-- ASCII. In some Kaitai Struct target languages (e.g. Python), a name
-- with a byte above 0x7F would fail to parse.
-- 
-- The name ends at the first null byte. ST's writer
-- [leaves](https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/STDFUFiles/DFUFILE.CPP#L239)
-- uninitialized bytes after it, which this implementation ignores.
-- 
-- The name field of a target without a name. Readers ignore it.
-- 
-- Length of `elements` in bytes.

