// This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

#![allow(unused_imports)]
#![allow(non_snake_case)]
#![allow(non_camel_case_types)]
#![allow(irrefutable_let_patterns)]
#![allow(unused_comparisons)]

extern crate kaitai;
use kaitai::*;
use std::convert::{TryFrom, TryInto};
use std::cell::{Ref, Cell, RefCell};
use std::rc::{Rc, Weak};

/**
 * A **Reolink PAK** file is a firmware update for Reolink IP cameras, NVRs and
 * home hubs. It contains images of flash partitions, such as a boot loader, a
 * kernel and file systems. The section table says where each image is in the
 * file, and the partition table says where it goes on the device.
 * 
 * This Kaitai Struct implementation requires each non-empty section to have
 * the same name as the partition with the same index. For empty sections, it
 * doesn't compare the names, because in all known files they have no name,
 * while most of their partitions have one (such as `NOUSE`). As far as we
 * know, Reolink's updater checks the names too, but if they differ, it only
 * skips writing the partition instead of rejecting the file.
 * 
 * There are two variants, with 32-bit or 64-bit fields in the header and the
 * section table (see `is_64`). The partition table is the same in both. Files
 * of either variant start with `13 59 72 32` or `23 59 72 32` (see `magic`).
 * 
 * "Known files" in the `doc`s of this Kaitai Struct implementation are the 723
 * different PAK files examined for it in December 2026:
 * 
 * * 719 PAK files: all those that the links in
 *   [reolink-fw-archive 2026.11.04](https://github.com/AT0myks/reolink-fw-archive/blob/15eb44c3c9d6b904f0f83e6787a106096832a709/pak_info.json)
 *   lead to, except those available only after a login or on Google Drive,
 *   MediaFire or Dropbox,
 * * the 3 PAK files in
 *   [platima/reolink-firmwares](https://github.com/platima/reolink-firmwares/tree/6038642749f0d69edfb4dc02ab252421c497f298)
 *   that reolink-fw-archive doesn't list,
 * * the Swann NVR8-7400 firmware from
 *   [a discussion in reolink-fw-archive](https://github.com/AT0myks/reolink-fw-archive/discussions/17).
 * 
 * The links in reolink-fw-archive also lead to 112 `.paks` files, which have
 * a different format and aren't counted.
 * 
 * The statements in the `doc`s about known files can be checked with just the
 * size and the first 4 KiB of each file, which contain the header and both
 * tables. The Reolink model names in the `doc`s are as in `pak_info.json` of
 * reolink-fw-archive.
 * 
 * Some devices of the brand Swann use the same format.
 * [pakler](https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/README.md?plain=1#L3-L4)
 * is made for "`.pak` firmware files used by Swann and Reolink devices", and
 * the Swann NVR8-7400 firmware among the known files is a 32-bit PAK file.
 * \sa https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/pakler/structure.py#L37-L146 Source
 */

#[derive(Default, Debug, Clone)]
pub struct ReolinkPak {
    pub _root: SharedType<ReolinkPak>,
    pub _parent: SharedType<ReolinkPak>,
    pub _self: SharedType<Self>,
    magic: RefCell<Vec<u8>>,
    header: RefCell<Option<ReolinkPak_Header>>,
    sections: RefCell<Vec<OptRc<ReolinkPak_Section>>>,
    partitions: RefCell<Vec<OptRc<ReolinkPak_Partition>>>,
    padding: RefCell<Vec<u8>>,
    _io: RefCell<BytesReader>,
    f_header_crc32: Cell<bool>,
    header_crc32: RefCell<u32>,
    f_is_64: Cell<bool>,
    is_64: RefCell<bool>,
    f_is_offline_fw: Cell<bool>,
    is_offline_fw: RefCell<bool>,
    f_len_file: Cell<bool>,
    len_file: RefCell<u64>,
    f_num_sections: Cell<bool>,
    num_sections: RefCell<u64>,
    f_ofs_first_section: Cell<bool>,
    ofs_first_section: RefCell<Option<ReolinkPak_OfsFirstSection>>,
    f_ofs_section_data: Cell<bool>,
    ofs_section_data: RefCell<u64>,
    f_ofs_sections: Cell<bool>,
    ofs_sections: RefCell<i32>,
}
#[derive(Debug, Clone)]
pub enum ReolinkPak_Header {
    ReolinkPak_Header64(OptRc<ReolinkPak_Header64>),
    ReolinkPak_Header32(OptRc<ReolinkPak_Header32>),
}
impl From<&ReolinkPak_Header> for OptRc<ReolinkPak_Header64> {
    fn from(v: &ReolinkPak_Header) -> Self {
        if let ReolinkPak_Header::ReolinkPak_Header64(x) = v {
            return x.clone();
        }
        panic!("expected ReolinkPak_Header::ReolinkPak_Header64, got {:?}", v)
    }
}
impl From<OptRc<ReolinkPak_Header64>> for ReolinkPak_Header {
    fn from(v: OptRc<ReolinkPak_Header64>) -> Self {
        Self::ReolinkPak_Header64(v)
    }
}
impl From<&ReolinkPak_Header> for OptRc<ReolinkPak_Header32> {
    fn from(v: &ReolinkPak_Header) -> Self {
        if let ReolinkPak_Header::ReolinkPak_Header32(x) = v {
            return x.clone();
        }
        panic!("expected ReolinkPak_Header::ReolinkPak_Header32, got {:?}", v)
    }
}
impl From<OptRc<ReolinkPak_Header32>> for ReolinkPak_Header {
    fn from(v: OptRc<ReolinkPak_Header32>) -> Self {
        Self::ReolinkPak_Header32(v)
    }
}
#[derive(Debug, Clone)]
pub enum ReolinkPak_OfsFirstSection {
    U8(u64),
    U4(u32),
}
impl From<u64> for ReolinkPak_OfsFirstSection {
    fn from(v: u64) -> Self {
        Self::U8(v)
    }
}
impl From<&ReolinkPak_OfsFirstSection> for u64 {
    fn from(e: &ReolinkPak_OfsFirstSection) -> Self {
        if let ReolinkPak_OfsFirstSection::U8(v) = e {
            return *v
        }
        panic!("trying to convert from enum ReolinkPak_OfsFirstSection::U8 to u64, enum value {:?}", e)
    }
}
impl From<u32> for ReolinkPak_OfsFirstSection {
    fn from(v: u32) -> Self {
        Self::U4(v)
    }
}
impl From<&ReolinkPak_OfsFirstSection> for u32 {
    fn from(e: &ReolinkPak_OfsFirstSection) -> Self {
        if let ReolinkPak_OfsFirstSection::U4(v) = e {
            return *v
        }
        panic!("trying to convert from enum ReolinkPak_OfsFirstSection::U4 to u32, enum value {:?}", e)
    }
}
impl From<&ReolinkPak_OfsFirstSection> for usize {
    fn from(e: &ReolinkPak_OfsFirstSection) -> Self {
        match e {
            ReolinkPak_OfsFirstSection::U8(v) => *v as usize,
            ReolinkPak_OfsFirstSection::U4(v) => *v as usize,
        }
    }
}

impl KStruct for ReolinkPak {
    type Root = ReolinkPak;
    type Parent = ReolinkPak;

    fn read<S: KStream>(
        self_rc: &OptRc<Self>,
        _io: &S,
        _root: SharedType<Self::Root>,
        _parent: SharedType<Self::Parent>,
    ) -> KResult<()> {
        *self_rc._io.borrow_mut() = _io.clone();
        self_rc._root.set(_root.get());
        self_rc._parent.set(_parent.get());
        self_rc._self.set(Ok(self_rc.clone()));
        let _rrc = self_rc._root.get_value().borrow().upgrade();
        let _prc = self_rc._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        *self_rc.magic.borrow_mut() = _io.read_bytes(4 as usize)?.into();
        if !( ((*self_rc.magic() == vec![0x13u8, 0x59u8, 0x72u8, 0x32u8]) || (*self_rc.magic() == vec![0x23u8, 0x59u8, 0x72u8, 0x32u8])) ) {
            return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::NotAnyOf, src_path: "/seq/0".to_string() }));
        }
        {
            let on = self_rc.is_64()?;
            if *on == true {
                let t = Self::read_into::<_, ReolinkPak_Header64>(&*_io, Some(self_rc._root.clone()), Some(self_rc._self.clone()))?.into();
                *self_rc.header.borrow_mut() = Some(t);
            }
            else {
                let t = Self::read_into::<_, ReolinkPak_Header32>(&*_io, Some(self_rc._root.clone()), Some(self_rc._self.clone()))?.into();
                *self_rc.header.borrow_mut() = Some(t);
            }
        }
        *self_rc.sections.borrow_mut() = Vec::new();
        let l_sections = *self_rc.num_sections()?;
        for _i in 0..l_sections {
            let f = |t : &mut ReolinkPak_Section| Ok(t.set_params((if ((_i as i32) != (0 as i32)) { *self_rc.sections()[((_i as i32) - (1 as i32)) as usize].ofs_end()? } else { *self_rc.ofs_section_data()? }).try_into().map_err(|_| KError::CastError)?));
            let t = Self::read_into_with_init::<_, ReolinkPak_Section>(&*_io, Some(self_rc._root.clone()), Some(self_rc._self.clone()), &f)?.into();
            self_rc.sections.borrow_mut().push(t);
        }
        *self_rc.partitions.borrow_mut() = Vec::new();
        let l_partitions = *self_rc.num_sections()?;
        for _i in 0..l_partitions {
            let f = |t : &mut ReolinkPak_Partition| Ok(t.set_params(&*self_rc.sections()[_i as usize].name(), (*self_rc.sections()[_i as usize].len_section()).try_into().map_err(|_| KError::CastError)?));
            let t = Self::read_into_with_init::<_, ReolinkPak_Partition>(&*_io, Some(self_rc._root.clone()), Some(self_rc._self.clone()), &f)?.into();
            self_rc.partitions.borrow_mut().push(t);
        }
        if *self_rc.is_64()? {
            *self_rc.padding.borrow_mut() = _io.read_bytes(((*self_rc.ofs_section_data()? as i32) - (_io.pos() as i32)) as usize)?.into();
        }
        Ok(())
    }
}
impl ReolinkPak {

    /**
     * The 4 bytes at offset 4 as an integer, read before `header` so that
     * `is_64` can tell 32-bit and 64-bit files apart. These bytes are
     * `<header32>.crc32` in 32-bit files and `<header64>.magic_high` in 64-bit
     * files.
     */
    pub fn header_crc32(
        &self
    ) -> KResult<Ref<'_, u32>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_header_crc32.get() {
            return Ok(self.header_crc32.borrow());
        }
        self.f_header_crc32.set(true);
        let _pos = _io.pos();
        _io.seek(4 as usize)?;
        *self.header_crc32.borrow_mut() = _io.read_u4le()?.into();
        _io.seek(_pos)?;
        Ok(self.header_crc32.borrow())
    }

    /**
     * True for 64-bit files, recognized by the four zero bytes at offset 4
     * (`<header64>.magic_high`). In 32-bit files, these bytes are
     * `<header32>.crc32`, so a 32-bit file whose CRC is 0 would be taken for a
     * 64-bit file. The chance that the CRC of a file is 0 is about 1 in 4.3
     * billion (`2**32`).
     */
    pub fn is_64(
        &self
    ) -> KResult<Ref<'_, bool>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_is_64.get() {
            return Ok(self.is_64.borrow());
        }
        self.f_is_64.set(true);
        *self.is_64.borrow_mut() = (((*self.header_crc32()? as u32) == (0 as u32))) as bool;
        Ok(self.is_64.borrow())
    }

    /**
     * Whether the file starts with `23 59 72 32` instead of `13 59 72 32`.
     * 
     * Reolink's updater `update` takes an argument that its usage message calls
     * `offline_fw`. If this argument isn't 0, `update` accepts only files with
     * `23 59 72 32`, and otherwise only files with `13 59 72 32`. As far as we
     * know, `offline_fw` is 1 on devices whose firmware has the setting
     * `offline_product="1"` in its configuration file `dvr.xml`, and 0 on all
     * others.
     * 
     * Known files with `23 59 72 32` are for models such as "Duo Series P750",
     * which runs on the same hardware as "Reolink Duo 3 PoE" (whose files have
     * `13 59 72 32`). These are probably the models sold in brick-and-mortar
     * retail stores, hence "offline".
     */
    pub fn is_offline_fw(
        &self
    ) -> KResult<Ref<'_, bool>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_is_offline_fw.get() {
            return Ok(self.is_offline_fw.borrow());
        }
        self.f_is_offline_fw.set(true);
        *self.is_offline_fw.borrow_mut() = (*self.magic() == vec![0x23u8, 0x59u8, 0x72u8, 0x32u8]) as bool;
        Ok(self.is_offline_fw.borrow())
    }

    /**
     * The expected file size, computed from the section table: the end of the
     * last non-empty section. All known files have exactly this size.
     * 
     * This Kaitai Struct implementation stops parsing after the tables (and
     * `padding`) and reads the data of each section (`<section>.section`)
     * lazily, i.e. only on demand. Without reading the data, you can use this
     * expected file size to check whether the file has been truncated, to
     * carve the file out of a larger one, etc.
     */
    pub fn len_file(
        &self
    ) -> KResult<Ref<'_, u64>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_len_file.get() {
            return Ok(self.len_file.borrow());
        }
        self.f_len_file.set(true);
        *self.len_file.borrow_mut() = (*self.sections().last().ok_or(KError::EmptyIterator)?.ofs_end()?) as u64;
        Ok(self.len_file.borrow())
    }

    /**
     * The number of entries in each of the two tables, from 7 to 15 in known
     * files.
     * 
     * The number isn't stored in the file. As far as we know, Reolink's updater
     * on each device has it built in and always reads that many entries of each
     * table.
     * 
     * This Kaitai Struct implementation derives the number from the
     * `ofs_section` of the first section (`ofs_first_section`), so the first
     * section must start right after the tables (and `padding`). In all known
     * files, the first section starts there and isn't empty.
     */
    pub fn num_sections(
        &self
    ) -> KResult<Ref<'_, u64>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_num_sections.get() {
            return Ok(self.num_sections.borrow());
        }
        self.f_num_sections.set(true);
        *self.num_sections.borrow_mut() = ((((((*self.ofs_first_section()?.as_ref().unwrap() as i32) - (*self.ofs_sections()? as i32)) as i32) / (((if *self.is_64()? { 72 } else { 64 } as i32) + (76 as i32)) as i32)) as u64)) as u64;
        Ok(self.num_sections.borrow())
    }

    /**
     * The `ofs_section` of the first entry in `sections`. In the entry, it
     * comes after `name` (32 bytes) and `version` (24 bytes).
     * 
     * There must be room for at least one entry of each table between `header`
     * and the first section. Otherwise, `num_sections` would be below 1, and
     * such data isn't a PAK file.
     */
    pub fn ofs_first_section(
        &self
    ) -> KResult<Ref<'_, Option<ReolinkPak_OfsFirstSection>>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_ofs_first_section.get() {
            return Ok(self.ofs_first_section.borrow());
        }
        self.f_ofs_first_section.set(true);
        let _pos = _io.pos();
        _io.seek(((((*self.ofs_sections()? as i32) + (32 as i32)) as i32) + (24 as i32)) as usize)?;
        {
            let on = self.is_64()?;
            if *on == true {
                *self.ofs_first_section.borrow_mut() = Some(_io.read_u8le()?.into());
            }
            else {
                *self.ofs_first_section.borrow_mut() = Some(_io.read_u4le()?.into());
            }
        }
        if !(((*self.ofs_first_section()?.as_ref().unwrap() as i32) >= (((((*self.ofs_sections()? as i32) + (if *self.is_64()? { 72 } else { 64 } as i32)) as i32) + (76 as i32)) as i32))) {
            return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::LessThan, src_path: "/instances/ofs_first_section".to_string() }));
        }
        _io.seek(_pos)?;
        Ok(self.ofs_first_section.borrow())
    }

    /**
     * The offset where the first non-empty section must start, right after the
     * tables and `padding`.
     */
    pub fn ofs_section_data(
        &self
    ) -> KResult<Ref<'_, u64>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_ofs_section_data.get() {
            return Ok(self.ofs_section_data.borrow());
        }
        self.f_ofs_section_data.set(true);
        *self.ofs_section_data.borrow_mut() = ((((*self.ofs_sections()? as i32) + (if *self.is_64()? { ((((((72 as i32) + (76 as i32)) as i32) * (*self.num_sections()? as i32)) as i32) + (((4 as i32) * (((*self.num_sections()? as u64) % (2 as u64)) as i32)) as i32)) } else { ((((64 as i32) + (76 as i32)) as i32) * (*self.num_sections()? as i32)) } as i32)) as u64)) as u64;
        Ok(self.ofs_section_data.borrow())
    }

    /**
     * The offset where the section table (`sections`) starts, after `magic`
     * and `header`.
     */
    pub fn ofs_sections(
        &self
    ) -> KResult<Ref<'_, i32>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_ofs_sections.get() {
            return Ok(self.ofs_sections.borrow());
        }
        self.f_ofs_sections.set(true);
        *self.ofs_sections.borrow_mut() = (((4 as i32) + (if *self.is_64()? { 20 } else { 8 } as i32))) as i32;
        Ok(self.ofs_sections.borrow())
    }
}

/**
 * Most known files start with `13 59 72 32`. Files with `23 59 72 32` have
 * the same layout. Reolink's updater accepts only one of the two, depending
 * on one of its arguments (see `is_offline_fw`).
 */
impl ReolinkPak {
    pub fn magic(&self) -> Ref<'_, Vec<u8>> {
        self.magic.borrow()
    }
}
impl ReolinkPak {
    pub fn header(&self) -> Ref<'_, Option<ReolinkPak_Header>> {
        self.header.borrow()
    }
}
impl ReolinkPak {
    pub fn sections(&self) -> Ref<'_, Vec<OptRc<ReolinkPak_Section>>> {
        self.sections.borrow()
    }
}
impl ReolinkPak {
    pub fn partitions(&self) -> Ref<'_, Vec<OptRc<ReolinkPak_Partition>>> {
        self.partitions.borrow()
    }
}

/**
 * In 64-bit files, padding to an offset that is a multiple of 8: 4 bytes if
 * the number of sections is odd, otherwise none. Its bytes are zero in all
 * known files.
 */
impl ReolinkPak {
    pub fn padding(&self) -> Ref<'_, Vec<u8>> {
        self.padding.borrow()
    }
}
impl ReolinkPak {
    pub fn _io(&self) -> Ref<'_, BytesReader> {
        self._io.borrow()
    }
}

#[derive(Default, Debug, Clone)]
pub struct ReolinkPak_Header32 {
    pub _root: SharedType<ReolinkPak>,
    pub _parent: SharedType<ReolinkPak>,
    pub _self: SharedType<Self>,
    crc32: RefCell<u32>,
    type: RefCell<u8>,
    board_type: RefCell<u8>,
    reserved: RefCell<Vec<u8>>,
    _io: RefCell<BytesReader>,
}
impl KStruct for ReolinkPak_Header32 {
    type Root = ReolinkPak;
    type Parent = ReolinkPak;

    fn read<S: KStream>(
        self_rc: &OptRc<Self>,
        _io: &S,
        _root: SharedType<Self::Root>,
        _parent: SharedType<Self::Parent>,
    ) -> KResult<()> {
        *self_rc._io.borrow_mut() = _io.clone();
        self_rc._root.set(_root.get());
        self_rc._parent.set(_parent.get());
        self_rc._self.set(Ok(self_rc.clone()));
        let _rrc = self_rc._root.get_value().borrow().upgrade();
        let _prc = self_rc._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        *self_rc.crc32.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.type.borrow_mut() = _io.read_u1()?.into();
        *self_rc.board_type.borrow_mut() = _io.read_u1()?.into();
        *self_rc.reserved.borrow_mut() = _io.read_bytes(2 as usize)?.into();
        Ok(())
    }
}
impl ReolinkPak_Header32 {
}

/**
 * A CRC-32 like zlib's, but with the initial value 0 and no final XOR.
 * In Python, it's `zlib.crc32(data, 0xffffffff) ^ 0xffffffff`, because
 * `zlib.crc32` inverts both its `value` argument and its result. In
 * this expression, `data` consists of, in this order:
 * 
 * 1. the bytes from `ofs_section_data` to the end of the file (to
 *    `len_file` in all known files),
 * 2. the bytes `02 00 00 00` in place of `type`, `board_type` and
 *    `reserved`,
 * 3. the section table, from the start of `sections` to the start of
 *    `partitions`.
 * 
 * It doesn't cover `magic`, `crc32`, the stored values of `type`,
 * `board_type` and `reserved`, or the partition table.
 * 
 * Instead of `02 00 00 00`,
 * [the unpacker in hn/reolink-camera](https://github.com/hn/reolink-camera/blob/c21a26aed2b1544a55d214be4417a640ef8116f9/unpack-novatek-firmware.pl#L115-L126)
 * hashes the stored `type` and `reserved`, with a zero byte in place of
 * `board_type`. This gives the same CRC, because `type` is 2 and
 * `reserved` is zero in all known files.
 */
impl ReolinkPak_Header32 {
    pub fn crc32(&self) -> Ref<'_, u32> {
        self.crc32.borrow()
    }
}

/**
 * Its value is 2 in all known files. As far as we know, Reolink's
 * updater doesn't check it.
 */
impl ReolinkPak_Header32 {
    pub fn type(&self) -> Ref<'_, u8> {
        self.type.borrow()
    }
}

/**
 * The board type of the devices that the file is for. As far as we
 * know, Reolink's updater rejects the file unless this is 1 or the
 * device's board type, which is built into the updater. No known file
 * has the value 1.
 * 
 * This number isn't the `board_type` in `pak_info.json` of
 * reolink-fw-archive, a string such as `IPC_51516M5M`. The two don't
 * correspond one to one: files with different strings there can have
 * the same number here, and files with the same string there can have
 * different numbers here.
 */
impl ReolinkPak_Header32 {
    pub fn board_type(&self) -> Ref<'_, u8> {
        self.board_type.borrow()
    }
}

/**
 * These bytes are zero in all known files. As far as we know,
 * Reolink's updater doesn't check them.
 */
impl ReolinkPak_Header32 {
    pub fn reserved(&self) -> Ref<'_, Vec<u8>> {
        self.reserved.borrow()
    }
}
impl ReolinkPak_Header32 {
    pub fn _io(&self) -> Ref<'_, BytesReader> {
        self._io.borrow()
    }
}

#[derive(Default, Debug, Clone)]
pub struct ReolinkPak_Header64 {
    pub _root: SharedType<ReolinkPak>,
    pub _parent: SharedType<ReolinkPak>,
    pub _self: SharedType<Self>,
    magic_high: RefCell<Vec<u8>>,
    crc32: RefCell<u32>,
    crc32_high: RefCell<Vec<u8>>,
    type: RefCell<u8>,
    board_type: RefCell<u8>,
    reserved: RefCell<Vec<u8>>,
    _io: RefCell<BytesReader>,
}
impl KStruct for ReolinkPak_Header64 {
    type Root = ReolinkPak;
    type Parent = ReolinkPak;

    fn read<S: KStream>(
        self_rc: &OptRc<Self>,
        _io: &S,
        _root: SharedType<Self::Root>,
        _parent: SharedType<Self::Parent>,
    ) -> KResult<()> {
        *self_rc._io.borrow_mut() = _io.clone();
        self_rc._root.set(_root.get());
        self_rc._parent.set(_parent.get());
        self_rc._self.set(Ok(self_rc.clone()));
        let _rrc = self_rc._root.get_value().borrow().upgrade();
        let _prc = self_rc._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        *self_rc.magic_high.borrow_mut() = _io.read_bytes(4 as usize)?.into();
        if !(*self_rc.magic_high() == vec![0x0u8, 0x0u8, 0x0u8, 0x0u8]) {
            return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::NotEqual, src_path: "/types/header64/seq/0".to_string() }));
        }
        *self_rc.crc32.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.crc32_high.borrow_mut() = _io.read_bytes(4 as usize)?.into();
        if !(*self_rc.crc32_high() == vec![0x0u8, 0x0u8, 0x0u8, 0x0u8]) {
            return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::NotEqual, src_path: "/types/header64/seq/2".to_string() }));
        }
        *self_rc.type.borrow_mut() = _io.read_u1()?.into();
        *self_rc.board_type.borrow_mut() = _io.read_u1()?.into();
        *self_rc.reserved.borrow_mut() = _io.read_bytes(6 as usize)?.into();
        Ok(())
    }
}
impl ReolinkPak_Header64 {
}

/**
 * Four zero bytes, by which the value instance `is_64` recognizes
 * 64-bit files.
 * [pakler](https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/pakler/structure.py#L60-L65)
 * reads `magic` and these four bytes as the low and high halves of one
 * 64-bit little-endian magic.
 */
impl ReolinkPak_Header64 {
    pub fn magic_high(&self) -> Ref<'_, Vec<u8>> {
        self.magic_high.borrow()
    }
}

/**
 * Like `<header32>.crc32`, except that `type`, `board_type` and
 * `reserved` together have 8 bytes here, so the CRC is computed with
 * the 8 bytes `02 00 00 00 00 00 00 00` in their place. It doesn't
 * cover `magic_high`, `crc32_high` or `padding` either.
 * 
 * [pakler](https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/pakler/__init__.py#L115-L116)
 * hashes `02 00 00 00` instead of `02 00 00 00 00 00 00 00`, so the
 * CRC that it computes for a 64-bit file doesn't match `crc32`.
 */
impl ReolinkPak_Header64 {
    pub fn crc32(&self) -> Ref<'_, u32> {
        self.crc32.borrow()
    }
}

/**
 * The upper half of the 8-byte CRC field, after `crc32`. As far as we
 * know, Reolink's updater compares all 8 bytes with the 32-bit CRC, so
 * these four bytes must be zero, as they are in all known files.
 */
impl ReolinkPak_Header64 {
    pub fn crc32_high(&self) -> Ref<'_, Vec<u8>> {
        self.crc32_high.borrow()
    }
}

/**
 * Like `<header32>.type`.
 */
impl ReolinkPak_Header64 {
    pub fn type(&self) -> Ref<'_, u8> {
        self.type.borrow()
    }
}

/**
 * Like `<header32>.board_type`.
 */
impl ReolinkPak_Header64 {
    pub fn board_type(&self) -> Ref<'_, u8> {
        self.board_type.borrow()
    }
}

/**
 * Like `<header32>.reserved`.
 */
impl ReolinkPak_Header64 {
    pub fn reserved(&self) -> Ref<'_, Vec<u8>> {
        self.reserved.borrow()
    }
}
impl ReolinkPak_Header64 {
    pub fn _io(&self) -> Ref<'_, BytesReader> {
        self._io.borrow()
    }
}

#[derive(Default, Debug, Clone)]
pub struct ReolinkPak_Partition {
    pub _root: SharedType<ReolinkPak>,
    pub _parent: SharedType<ReolinkPak>,
    pub _self: SharedType<Self>,
    section_name: RefCell<String>,
    len_section: RefCell<u64>,
    name: RefCell<String>,
    ofs_partition: RefCell<u32>,
    mtd: RefCell<String>,
    start_address: RefCell<u32>,
    len_partition: RefCell<u32>,
    _io: RefCell<BytesReader>,
}
impl KStruct for ReolinkPak_Partition {
    type Root = ReolinkPak;
    type Parent = ReolinkPak;

    fn read<S: KStream>(
        self_rc: &OptRc<Self>,
        _io: &S,
        _root: SharedType<Self::Root>,
        _parent: SharedType<Self::Parent>,
    ) -> KResult<()> {
        *self_rc._io.borrow_mut() = _io.clone();
        self_rc._root.set(_root.get());
        self_rc._parent.set(_parent.get());
        self_rc._self.set(Ok(self_rc.clone()));
        let _rrc = self_rc._root.get_value().borrow().upgrade();
        let _prc = self_rc._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        *self_rc.name.borrow_mut() = bytes_to_str(&bytes_terminate(&_io.read_bytes(32 as usize)?.into(), 0, false).into(), "ASCII")?;
        let _tmpa = *self_rc.name();
        if !( ((((*self_rc.len_section() as u64) == (0 as u64))) || (_tmpa == self_rc.section_name().to_string())) ) {
            return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::Expr, src_path: "/types/partition/seq/0".to_string() }));
        }
        *self_rc.ofs_partition.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.mtd.borrow_mut() = bytes_to_str(&bytes_terminate(&_io.read_bytes(32 as usize)?.into(), 0, false).into(), "ASCII")?;
        *self_rc.start_address.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.len_partition.borrow_mut() = _io.read_u4le()?.into();
        Ok(())
    }
}
impl ReolinkPak_Partition {
    pub fn section_name(&self) -> Ref<'_, String> {
        self.section_name.borrow()
    }
}
impl ReolinkPak_Partition {
    pub fn len_section(&self) -> Ref<'_, u64> {
        self.len_section.borrow()
    }
}
impl ReolinkPak_Partition {
    pub fn set_params(&mut self, section_name: &String, len_section: u64) {
        *self.section_name.borrow_mut() = section_name.clone();
        *self.len_section.borrow_mut() = len_section;
    }
}
impl ReolinkPak_Partition {
}
impl ReolinkPak_Partition {
    pub fn name(&self) -> Ref<'_, String> {
        self.name.borrow()
    }
}

/**
 * An offset on the device, equal to `start_address` in all known files
 * except 15. In these, `ofs_partition` and `start_address` differ only
 * for the partition `para`, whose section is empty. As far as we know,
 * Reolink's updater writes the data at `start_address` and only prints
 * `ofs_partition`.
 */
impl ReolinkPak_Partition {
    pub fn ofs_partition(&self) -> Ref<'_, u32> {
        self.ofs_partition.borrow()
    }
}

/**
 * The path of an MTD device, such as `/dev/mtd12`, or an empty string.
 * As far as we know, Reolink's updater falls back to this device if its
 * own search finds no MTD device (see `start_address`).
 */
impl ReolinkPak_Partition {
    pub fn mtd(&self) -> Ref<'_, String> {
        self.mtd.borrow()
    }
}

/**
 * As far as we know, Reolink's updater writes the data of the section
 * with the same index as this partition at this offset in the largest
 * MTD device that it finds. If it finds none, it uses the MTD device
 * `mtd`.
 * 
 * The partition `ptzmcu` is an exception: as far as we know, the
 * updater doesn't write its section, but waits for another program to
 * update the microcontroller of the pan-tilt-zoom (PTZ) unit. In all
 * 422 known files with a partition `ptzmcu`, its `start_address` is
 * 0xFFFFFFFF, including the 42 where its section isn't empty.
 */
impl ReolinkPak_Partition {
    pub fn start_address(&self) -> Ref<'_, u32> {
        self.start_address.borrow()
    }
}
impl ReolinkPak_Partition {
    pub fn len_partition(&self) -> Ref<'_, u32> {
        self.len_partition.borrow()
    }
}
impl ReolinkPak_Partition {
    pub fn _io(&self) -> Ref<'_, BytesReader> {
        self._io.borrow()
    }
}

#[derive(Default, Debug, Clone)]
pub struct ReolinkPak_Section {
    pub _root: SharedType<ReolinkPak>,
    pub _parent: SharedType<ReolinkPak>,
    pub _self: SharedType<Self>,
    prev_ofs_end: RefCell<u64>,
    name: RefCell<String>,
    version: RefCell<String>,
    ofs_section: RefCell<Option<ReolinkPak_Section_OfsSection>>,
    len_section: RefCell<Option<ReolinkPak_Section_LenSection>>,
    _io: RefCell<BytesReader>,
    f_ofs_end: Cell<bool>,
    ofs_end: RefCell<u64>,
    f_section: Cell<bool>,
    section: RefCell<Vec<u8>>,
}
#[derive(Debug, Clone)]
pub enum ReolinkPak_Section_OfsSection {
    U8(u64),
    U4(u32),
}
impl From<u64> for ReolinkPak_Section_OfsSection {
    fn from(v: u64) -> Self {
        Self::U8(v)
    }
}
impl From<&ReolinkPak_Section_OfsSection> for u64 {
    fn from(e: &ReolinkPak_Section_OfsSection) -> Self {
        if let ReolinkPak_Section_OfsSection::U8(v) = e {
            return *v
        }
        panic!("trying to convert from enum ReolinkPak_Section_OfsSection::U8 to u64, enum value {:?}", e)
    }
}
impl From<u32> for ReolinkPak_Section_OfsSection {
    fn from(v: u32) -> Self {
        Self::U4(v)
    }
}
impl From<&ReolinkPak_Section_OfsSection> for u32 {
    fn from(e: &ReolinkPak_Section_OfsSection) -> Self {
        if let ReolinkPak_Section_OfsSection::U4(v) = e {
            return *v
        }
        panic!("trying to convert from enum ReolinkPak_Section_OfsSection::U4 to u32, enum value {:?}", e)
    }
}
impl From<&ReolinkPak_Section_OfsSection> for usize {
    fn from(e: &ReolinkPak_Section_OfsSection) -> Self {
        match e {
            ReolinkPak_Section_OfsSection::U8(v) => *v as usize,
            ReolinkPak_Section_OfsSection::U4(v) => *v as usize,
        }
    }
}

#[derive(Debug, Clone)]
pub enum ReolinkPak_Section_LenSection {
    U8(u64),
    U4(u32),
}
impl From<u64> for ReolinkPak_Section_LenSection {
    fn from(v: u64) -> Self {
        Self::U8(v)
    }
}
impl From<&ReolinkPak_Section_LenSection> for u64 {
    fn from(e: &ReolinkPak_Section_LenSection) -> Self {
        if let ReolinkPak_Section_LenSection::U8(v) = e {
            return *v
        }
        panic!("trying to convert from enum ReolinkPak_Section_LenSection::U8 to u64, enum value {:?}", e)
    }
}
impl From<u32> for ReolinkPak_Section_LenSection {
    fn from(v: u32) -> Self {
        Self::U4(v)
    }
}
impl From<&ReolinkPak_Section_LenSection> for u32 {
    fn from(e: &ReolinkPak_Section_LenSection) -> Self {
        if let ReolinkPak_Section_LenSection::U4(v) = e {
            return *v
        }
        panic!("trying to convert from enum ReolinkPak_Section_LenSection::U4 to u32, enum value {:?}", e)
    }
}
impl From<&ReolinkPak_Section_LenSection> for usize {
    fn from(e: &ReolinkPak_Section_LenSection) -> Self {
        match e {
            ReolinkPak_Section_LenSection::U8(v) => *v as usize,
            ReolinkPak_Section_LenSection::U4(v) => *v as usize,
        }
    }
}

impl KStruct for ReolinkPak_Section {
    type Root = ReolinkPak;
    type Parent = ReolinkPak;

    fn read<S: KStream>(
        self_rc: &OptRc<Self>,
        _io: &S,
        _root: SharedType<Self::Root>,
        _parent: SharedType<Self::Parent>,
    ) -> KResult<()> {
        *self_rc._io.borrow_mut() = _io.clone();
        self_rc._root.set(_root.get());
        self_rc._parent.set(_parent.get());
        self_rc._self.set(Ok(self_rc.clone()));
        let _rrc = self_rc._root.get_value().borrow().upgrade();
        let _prc = self_rc._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        *self_rc.name.borrow_mut() = bytes_to_str(&bytes_terminate(&_io.read_bytes(32 as usize)?.into(), 0, false).into(), "ASCII")?;
        *self_rc.version.borrow_mut() = bytes_to_str(&bytes_terminate(&_io.read_bytes(24 as usize)?.into(), 0, false).into(), "ASCII")?;
        {
            let on = _r.is_64()?;
            if *on == true {
                *self_rc.ofs_section.borrow_mut() = Some(_io.read_u8le()?.into());
            }
            else {
                *self_rc.ofs_section.borrow_mut() = Some(_io.read_u4le()?.into());
            }
        }
        if !( ((((self_rc.ofs_section() as i32) == (*self_rc.prev_ofs_end() as i32))) || (((self_rc.ofs_section() as u64) == (0 as u64)))) ) {
            return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::NotAnyOf, src_path: "/types/section/seq/2".to_string() }));
        }
        {
            let on = _r.is_64()?;
            if *on == true {
                *self_rc.len_section.borrow_mut() = Some(_io.read_u8le()?.into());
            }
            else {
                *self_rc.len_section.borrow_mut() = Some(_io.read_u4le()?.into());
            }
        }
        let _tmpa = self_rc.len_section();
        if !( ((((_tmpa as u64) == (0 as u64))) || (((self_rc.ofs_section() as u64) != (0 as u64)))) ) {
            return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::Expr, src_path: "/types/section/seq/3".to_string() }));
        }
        Ok(())
    }
}
impl ReolinkPak_Section {
    pub fn prev_ofs_end(&self) -> Ref<'_, u64> {
        self.prev_ofs_end.borrow()
    }
}
impl ReolinkPak_Section {
    pub fn set_params(&mut self, prev_ofs_end: u64) {
        *self.prev_ofs_end.borrow_mut() = prev_ofs_end;
    }
}
impl ReolinkPak_Section {

    /**
     * The offset where the next non-empty section must start: the end of
     * this section, or `prev_ofs_end` if this section is empty.
     */
    pub fn ofs_end(
        &self
    ) -> KResult<Ref<'_, u64>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_ofs_end.get() {
            return Ok(self.ofs_end.borrow());
        }
        self.f_ofs_end.set(true);
        *self.ofs_end.borrow_mut() = (if ((self.len_section() as u64) != (0 as u64)) { (((self.ofs_section() as u64) + (self.len_section() as u64)) as u64) } else { *self.prev_ofs_end() }) as u64;
        Ok(self.ofs_end.borrow())
    }

    /**
     * The data of the section, for the partition with the same index.
     */
    pub fn section(
        &self
    ) -> KResult<Ref<'_, Vec<u8>>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_section.get() {
            return Ok(self.section.borrow());
        }
        self.f_section.set(true);
        let io = Clone::clone(&*_r._io());
        let _pos = io.pos();
        io.seek(self.ofs_section() as usize)?;
        *self.section.borrow_mut() = io.read_bytes(self.len_section() as usize)?.into();
        io.seek(_pos)?;
        Ok(self.section.borrow())
    }
}
impl ReolinkPak_Section {
    pub fn name(&self) -> Ref<'_, String> {
        self.name.borrow()
    }
}

/**
 * In known files, it's an empty string in empty sections and
 * `v1.0.0.1` or `v1.0.0.0` in most others, so it isn't the version of
 * the firmware. Most of the exceptions, such as `v1.0.0.30`, are in
 * sections of the partition `ptzmcu`.
 */
impl ReolinkPak_Section {
    pub fn version(&self) -> Ref<'_, String> {
        self.version.borrow()
    }
}

/**
 * A non-empty section must start where the previous non-empty section
 * ends. The first non-empty section must start at `ofs_section_data`,
 * right after the tables and `padding`. An empty section must have
 * either the `ofs_section` that a non-empty section in its place would
 * have, or 0. Both occur in known files, but never in the same file.
 * The first section can't have the offset 0 even if it is empty (see
 * `ofs_first_section`).
 * 
 * [pakler](https://github.com/vmallet/pakler/blob/62dc878ff06326c8a92febbbcf2c15ea0d7db62d/pakler/__init__.py#L125-L127)
 * reads each section from its `ofs_section` without such checks, so it
 * would accept files with gaps between sections, overlapping sections or
 * sections in another order, but no such file is known.
 */
impl ReolinkPak_Section {
    pub fn ofs_section(&self) -> usize {
        self.ofs_section.borrow().as_ref().unwrap().into()
    }
    pub fn ofs_section_enum(&self) -> Ref<'_, Option<ReolinkPak_Section_OfsSection>> {
        self.ofs_section.borrow()
    }
}

/**
 * A section with `len_section` 0 is empty. A non-empty section can't
 * start at offset 0, where `magic` is.
 */
impl ReolinkPak_Section {
    pub fn len_section(&self) -> usize {
        self.len_section.borrow().as_ref().unwrap().into()
    }
    pub fn len_section_enum(&self) -> Ref<'_, Option<ReolinkPak_Section_LenSection>> {
        self.len_section.borrow()
    }
}
impl ReolinkPak_Section {
    pub fn _io(&self) -> Ref<'_, BytesReader> {
        self._io.borrow()
    }
}
