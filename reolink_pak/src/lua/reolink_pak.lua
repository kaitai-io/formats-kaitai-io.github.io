-- This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild
--
-- This file is compatible with Lua 5.3

local class = require("class")
require("kaitaistruct")
local utils = require("utils")
local str_decode = require("string_decode")

-- 
-- A **Reolink PAK** file is a firmware update for Reolink IP cameras, NVRs and
-- home hubs. It contains images of flash partitions, such as a boot loader, a
-- kernel and file systems. The section table says where each image is in the
-- file, and the partition table says where it goes on the device.
-- 
-- This Kaitai Struct implementation requires each non-empty section to have
-- the same name as the partition with the same index. For empty sections, it
-- doesn't compare the names, because in all known files they have no name,
-- while most of their partitions have one (such as `NOUSE`). As far as we
-- know, Reolink's updater checks the names too, but if they differ, it only
-- skips writing the partition instead of rejecting the file.
-- 
-- There are two variants, with 32-bit or 64-bit fields in the header and the
-- section table (see `is_64`). The partition table is the same in both. Files
-- of either variant start with `13 59 72 32` or `23 59 72 32` (see `magic`).
-- 
-- "Known files" in the `doc`s of this Kaitai Struct implementation are the 723
-- different PAK files examined for it in December 2026:
-- 
-- * 719 PAK files: all those that the links in
--   [reolink-fw-archive 2026.11.04](https://github.com/AT0myks/reolink-fw-archive/blob/15eb44c3c9d6b904f0f83e6787a106096832a709/pak_info.json)
--   lead to, except those available only after a login or on Google Drive,
--   MediaFire or Dropbox,
-- * the 3 PAK files in
--   [platima/reolink-firmwares](https://github.com/platima/reolink-firmwares/tree/6038642749f0d69edfb4dc02ab252421c497f298)
--   that reolink-fw-archive doesn't list,
-- * the Swann NVR8-7400 firmware from
--   [a discussion in reolink-fw-archive](https://github.com/AT0myks/reolink-fw-archive/discussions/17).
-- 
-- The links in reolink-fw-archive also lead to 112 `.paks` files, which have
-- a different format and aren't counted.
-- 
-- The statements in the `doc`s about known files can be checked with just the
-- size and the first 4 KiB of each file, which contain the header and both
-- tables. The Reolink model names in the `doc`s are as in `pak_info.json` of
-- reolink-fw-archive.
-- 
-- Some devices of the brand Swann use the same format.
-- [pakler](https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/README.md?plain=1#L3-L4)
-- is made for "`.pak` firmware files used by Swann and Reolink devices", and
-- the Swann NVR8-7400 firmware among the known files is a 32-bit PAK file.
-- See also: Source (https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/pakler/structure.py#L37-L146)
ReolinkPak = class.class(KaitaiStruct)

function ReolinkPak:_init(io, parent, root)
  KaitaiStruct._init(self, io)
  self._parent = parent
  self._root = root or self
  self:_read()
end

function ReolinkPak:_read()
  self.magic = self._io:read_bytes(4)
  if not( ((self.magic == "\019\089\114\050") or (self.magic == "\035\089\114\050")) ) then
    error("ValidationNotAnyOfError")
  end
  local _on = self.is_64
  if _on == true then
    self.header = ReolinkPak.Header64(self._io, self, self._root)
  else
    self.header = ReolinkPak.Header32(self._io, self, self._root)
  end
  self.sections = {}
  for i = 0, self.num_sections - 1 do
    self.sections[i + 1] = ReolinkPak.Section(utils.box_unwrap((i ~= 0) and utils.box_wrap(self.sections[(i - 1) + 1].ofs_end) or (self.ofs_section_data)), self._io, self, self._root)
  end
  self.partitions = {}
  for i = 0, self.num_sections - 1 do
    self.partitions[i + 1] = ReolinkPak.Partition(self.sections[i + 1].name, self.sections[i + 1].len_section, self._io, self, self._root)
  end
  if self.is_64 then
    self.padding = self._io:read_bytes(self.ofs_section_data - self._io:pos())
  end
end

-- 
-- The 4 bytes at offset 4 as an integer, read before `header` so that
-- `is_64` can tell 32-bit and 64-bit files apart. These bytes are
-- `<header32>.crc32` in 32-bit files and `<header64>.magic_high` in 64-bit
-- files.
ReolinkPak.property.header_crc32 = {}
function ReolinkPak.property.header_crc32:get()
  if self._m_header_crc32 ~= nil then
    return self._m_header_crc32
  end

  local _pos = self._io:pos()
  self._io:seek(4)
  self._m_header_crc32 = self._io:read_u4le()
  self._io:seek(_pos)
  return self._m_header_crc32
end

-- 
-- True for 64-bit files, recognized by the four zero bytes at offset 4
-- (`<header64>.magic_high`). In 32-bit files, these bytes are
-- `<header32>.crc32`, so a 32-bit file whose CRC is 0 would be taken for a
-- 64-bit file. The chance that the CRC of a file is 0 is about 1 in 4.3
-- billion (`2**32`).
ReolinkPak.property.is_64 = {}
function ReolinkPak.property.is_64:get()
  if self._m_is_64 ~= nil then
    return self._m_is_64
  end

  self._m_is_64 = self.header_crc32 == 0
  return self._m_is_64
end

-- 
-- Whether the file starts with `23 59 72 32` instead of `13 59 72 32`.
-- 
-- Reolink's updater `update` takes an argument that its usage message calls
-- `offline_fw`. If this argument isn't 0, `update` accepts only files with
-- `23 59 72 32`, and otherwise only files with `13 59 72 32`. As far as we
-- know, `offline_fw` is 1 on devices whose firmware has the setting
-- `offline_product="1"` in its configuration file `dvr.xml`, and 0 on all
-- others.
-- 
-- Known files with `23 59 72 32` are for models such as "Duo Series P750",
-- which runs on the same hardware as "Reolink Duo 3 PoE" (whose files have
-- `13 59 72 32`). These are probably the models sold in brick-and-mortar
-- retail stores, hence "offline".
ReolinkPak.property.is_offline_fw = {}
function ReolinkPak.property.is_offline_fw:get()
  if self._m_is_offline_fw ~= nil then
    return self._m_is_offline_fw
  end

  self._m_is_offline_fw = self.magic == "\035\089\114\050"
  return self._m_is_offline_fw
end

-- 
-- The expected file size, computed from the section table: the end of the
-- last non-empty section. All known files have exactly this size.
-- 
-- This Kaitai Struct implementation stops parsing after the tables (and
-- `padding`) and reads the data of each section (`<section>.section`)
-- lazily, i.e. only on demand. Without reading the data, you can use this
-- expected file size to check whether the file has been truncated, to
-- carve the file out of a larger one, etc.
ReolinkPak.property.len_file = {}
function ReolinkPak.property.len_file:get()
  if self._m_len_file ~= nil then
    return self._m_len_file
  end

  self._m_len_file = self.sections[#self.sections].ofs_end
  return self._m_len_file
end

-- 
-- The number of entries in each of the two tables, from 7 to 15 in known
-- files.
-- 
-- The number isn't stored in the file. As far as we know, Reolink's updater
-- on each device has it built in and always reads that many entries of each
-- table.
-- 
-- This Kaitai Struct implementation derives the number from the
-- `ofs_section` of the first section (`ofs_first_section`), so the first
-- section must start right after the tables (and `padding`). In all known
-- files, the first section starts there and isn't empty.
ReolinkPak.property.num_sections = {}
function ReolinkPak.property.num_sections:get()
  if self._m_num_sections ~= nil then
    return self._m_num_sections
  end

  self._m_num_sections = math.floor((self.ofs_first_section - self.ofs_sections) / (utils.box_unwrap((self.is_64) and utils.box_wrap(72) or (64)) + 76))
  return self._m_num_sections
end

-- 
-- The `ofs_section` of the first entry in `sections`. In the entry, it
-- comes after `name` (32 bytes) and `version` (24 bytes).
-- 
-- There must be room for at least one entry of each table between `header`
-- and the first section. Otherwise, `num_sections` would be below 1, and
-- such data isn't a PAK file.
ReolinkPak.property.ofs_first_section = {}
function ReolinkPak.property.ofs_first_section:get()
  if self._m_ofs_first_section ~= nil then
    return self._m_ofs_first_section
  end

  local _pos = self._io:pos()
  self._io:seek((self.ofs_sections + 32) + 24)
  local _on = self.is_64
  if _on == true then
    self._m_ofs_first_section = self._io:read_u8le()
  else
    self._m_ofs_first_section = self._io:read_u4le()
  end
  if not(self._m_ofs_first_section >= (self.ofs_sections + utils.box_unwrap((self.is_64) and utils.box_wrap(72) or (64))) + 76) then
    error("ValidationLessThanError")
  end
  self._io:seek(_pos)
  return self._m_ofs_first_section
end

-- 
-- The offset where the first non-empty section must start, right after the
-- tables and `padding`.
ReolinkPak.property.ofs_section_data = {}
function ReolinkPak.property.ofs_section_data:get()
  if self._m_ofs_section_data ~= nil then
    return self._m_ofs_section_data
  end

  self._m_ofs_section_data = (self.ofs_sections + utils.box_unwrap((self.is_64) and utils.box_wrap((72 + 76) * self.num_sections + 4 * (self.num_sections % 2)) or ((64 + 76) * self.num_sections)))
  return self._m_ofs_section_data
end

-- 
-- The offset where the section table (`sections`) starts, after `magic`
-- and `header`.
ReolinkPak.property.ofs_sections = {}
function ReolinkPak.property.ofs_sections:get()
  if self._m_ofs_sections ~= nil then
    return self._m_ofs_sections
  end

  self._m_ofs_sections = 4 + utils.box_unwrap((self.is_64) and utils.box_wrap(20) or (8))
  return self._m_ofs_sections
end

-- 
-- Most known files start with `13 59 72 32`. Files with `23 59 72 32` have
-- the same layout. Reolink's updater accepts only one of the two, depending
-- on one of its arguments (see `is_offline_fw`).
-- 
-- In 64-bit files, padding to an offset that is a multiple of 8: 4 bytes if
-- the number of sections is odd, otherwise none. Its bytes are zero in all
-- known files.

ReolinkPak.Header32 = class.class(KaitaiStruct)

function ReolinkPak.Header32:_init(io, parent, root)
  KaitaiStruct._init(self, io)
  self._parent = parent
  self._root = root
  self:_read()
end

function ReolinkPak.Header32:_read()
  self.crc32 = self._io:read_u4le()
  self.type = self._io:read_u1()
  self.board_type = self._io:read_u1()
  self.reserved = self._io:read_bytes(2)
end

-- 
-- A CRC-32 like zlib's, but with the initial value 0 and no final XOR.
-- In Python, it's `zlib.crc32(data, 0xffffffff) ^ 0xffffffff`, because
-- `zlib.crc32` inverts both its `value` argument and its result. In
-- this expression, `data` consists of, in this order:
-- 
-- 1. the bytes from `ofs_section_data` to the end of the file (to
--    `len_file` in all known files),
-- 2. the bytes `02 00 00 00` in place of `type`, `board_type` and
--    `reserved`,
-- 3. the section table, from the start of `sections` to the start of
--    `partitions`.
-- 
-- It doesn't cover `magic`, `crc32`, the stored values of `type`,
-- `board_type` and `reserved`, or the partition table.
-- 
-- Instead of `02 00 00 00`,
-- [the unpacker in hn/reolink-camera](https://github.com/hn/reolink-camera/blob/c21a26aed2b1544a55d214be4417a640ef8116f9/unpack-novatek-firmware.pl#L115-L126)
-- hashes the stored `type` and `reserved`, with a zero byte in place of
-- `board_type`. This gives the same CRC, because `type` is 2 and
-- `reserved` is zero in all known files.
-- 
-- Its value is 2 in all known files. As far as we know, Reolink's
-- updater doesn't check it.
-- 
-- The board type of the devices that the file is for. As far as we
-- know, Reolink's updater rejects the file unless this is 1 or the
-- device's board type, which is built into the updater. No known file
-- has the value 1.
-- 
-- This number isn't the `board_type` in `pak_info.json` of
-- reolink-fw-archive, a string such as `IPC_51516M5M`. The two don't
-- correspond one to one: files with different strings there can have
-- the same number here, and files with the same string there can have
-- different numbers here.
-- 
-- These bytes are zero in all known files. As far as we know,
-- Reolink's updater doesn't check them.

ReolinkPak.Header64 = class.class(KaitaiStruct)

function ReolinkPak.Header64:_init(io, parent, root)
  KaitaiStruct._init(self, io)
  self._parent = parent
  self._root = root
  self:_read()
end

function ReolinkPak.Header64:_read()
  self.magic_high = self._io:read_bytes(4)
  if not(self.magic_high == "\000\000\000\000") then
    error("not equal, expected " .. "\000\000\000\000" .. ", but got " .. self.magic_high)
  end
  self.crc32 = self._io:read_u4le()
  self.crc32_high = self._io:read_bytes(4)
  if not(self.crc32_high == "\000\000\000\000") then
    error("not equal, expected " .. "\000\000\000\000" .. ", but got " .. self.crc32_high)
  end
  self.type = self._io:read_u1()
  self.board_type = self._io:read_u1()
  self.reserved = self._io:read_bytes(6)
end

-- 
-- Four zero bytes, by which the value instance `is_64` recognizes
-- 64-bit files.
-- [pakler](https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/pakler/structure.py#L60-L65)
-- reads `magic` and these four bytes as the low and high halves of one
-- 64-bit little-endian magic.
-- 
-- Like `<header32>.crc32`, except that `type`, `board_type` and
-- `reserved` together have 8 bytes here, so the CRC is computed with
-- the 8 bytes `02 00 00 00 00 00 00 00` in their place. It doesn't
-- cover `magic_high`, `crc32_high` or `padding` either.
-- 
-- [pakler](https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/pakler/__init__.py#L115-L116)
-- hashes `02 00 00 00` instead of `02 00 00 00 00 00 00 00`, so the
-- CRC that it computes for a 64-bit file doesn't match `crc32`.
-- 
-- The upper half of the 8-byte CRC field, after `crc32`. As far as we
-- know, Reolink's updater compares all 8 bytes with the 32-bit CRC, so
-- these four bytes must be zero, as they are in all known files.
-- 
-- Like `<header32>.type`.
-- 
-- Like `<header32>.board_type`.
-- 
-- Like `<header32>.reserved`.

ReolinkPak.Partition = class.class(KaitaiStruct)

function ReolinkPak.Partition:_init(section_name, len_section, io, parent, root)
  KaitaiStruct._init(self, io)
  self._parent = parent
  self._root = root
  self.section_name = section_name
  self.len_section = len_section
  self:_read()
end

function ReolinkPak.Partition:_read()
  self.name = str_decode.decode(KaitaiStream.bytes_terminate(self._io:read_bytes(32), 0, false), "ASCII")
  local _ = self.name
  if not( ((self.len_section == 0) or (_ == self.section_name)) ) then
    error("ValidationExprError")
  end
  self.ofs_partition = self._io:read_u4le()
  self.mtd = str_decode.decode(KaitaiStream.bytes_terminate(self._io:read_bytes(32), 0, false), "ASCII")
  self.start_address = self._io:read_u4le()
  self.len_partition = self._io:read_u4le()
end

-- 
-- An offset on the device, equal to `start_address` in all known files
-- except 15. In these, `ofs_partition` and `start_address` differ only
-- for the partition `para`, whose section is empty. As far as we know,
-- Reolink's updater writes the data at `start_address` and only prints
-- `ofs_partition`.
-- 
-- The path of an MTD device, such as `/dev/mtd12`, or an empty string.
-- As far as we know, Reolink's updater falls back to this device if its
-- own search finds no MTD device (see `start_address`).
-- 
-- As far as we know, Reolink's updater writes the data of the section
-- with the same index as this partition at this offset in the largest
-- MTD device that it finds. If it finds none, it uses the MTD device
-- `mtd`.
-- 
-- The partition `ptzmcu` is an exception: as far as we know, the
-- updater doesn't write its section, but waits for another program to
-- update the microcontroller of the pan-tilt-zoom (PTZ) unit. In all
-- 422 known files with a partition `ptzmcu`, its `start_address` is
-- 0xFFFFFFFF, including the 42 where its section isn't empty.

ReolinkPak.Section = class.class(KaitaiStruct)

function ReolinkPak.Section:_init(prev_ofs_end, io, parent, root)
  KaitaiStruct._init(self, io)
  self._parent = parent
  self._root = root
  self.prev_ofs_end = prev_ofs_end
  self:_read()
end

function ReolinkPak.Section:_read()
  self.name = str_decode.decode(KaitaiStream.bytes_terminate(self._io:read_bytes(32), 0, false), "ASCII")
  self.version = str_decode.decode(KaitaiStream.bytes_terminate(self._io:read_bytes(24), 0, false), "ASCII")
  local _on = self._root.is_64
  if _on == true then
    self.ofs_section = self._io:read_u8le()
  else
    self.ofs_section = self._io:read_u4le()
  end
  if not( ((self.ofs_section == self.prev_ofs_end) or (self.ofs_section == 0)) ) then
    error("ValidationNotAnyOfError")
  end
  local _on = self._root.is_64
  if _on == true then
    self.len_section = self._io:read_u8le()
  else
    self.len_section = self._io:read_u4le()
  end
  local _ = self.len_section
  if not( ((_ == 0) or (self.ofs_section ~= 0)) ) then
    error("ValidationExprError")
  end
end

-- 
-- The offset where the next non-empty section must start: the end of
-- this section, or `prev_ofs_end` if this section is empty.
ReolinkPak.Section.property.ofs_end = {}
function ReolinkPak.Section.property.ofs_end:get()
  if self._m_ofs_end ~= nil then
    return self._m_ofs_end
  end

  self._m_ofs_end = utils.box_unwrap((self.len_section ~= 0) and utils.box_wrap((self.ofs_section + self.len_section)) or (self.prev_ofs_end))
  return self._m_ofs_end
end

-- 
-- The data of the section, for the partition with the same index.
ReolinkPak.Section.property.section = {}
function ReolinkPak.Section.property.section:get()
  if self._m_section ~= nil then
    return self._m_section
  end

  local _io = self._root._io
  local _pos = _io:pos()
  _io:seek(self.ofs_section)
  self._m_section = _io:read_bytes(self.len_section)
  _io:seek(_pos)
  return self._m_section
end

-- 
-- In known files, it's an empty string in empty sections and
-- `v1.0.0.1` or `v1.0.0.0` in most others, so it isn't the version of
-- the firmware. Most of the exceptions, such as `v1.0.0.30`, are in
-- sections of the partition `ptzmcu`.
-- 
-- A non-empty section must start where the previous non-empty section
-- ends. The first non-empty section must start at `ofs_section_data`,
-- right after the tables and `padding`. An empty section must have
-- either the `ofs_section` that a non-empty section in its place would
-- have, or 0. Both occur in known files, but never in the same file.
-- The first section can't have the offset 0 even if it is empty (see
-- `ofs_first_section`).
-- 
-- [pakler](https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/pakler/__init__.py#L125-L127)
-- reads each section from its `ofs_section` without such checks, so it
-- would accept files with gaps between sections, overlapping sections or
-- sections in another order, but no such file is known.
-- 
-- A section with `len_section` 0 is empty. A non-empty section can't
-- start at offset 0, where `magic` is.

