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
 * A **DFU (Device Firmware Upgrade) file** contains firmware for a USB
 * device that supports DFU, the USB device class for firmware updates.
 * Host tools such as [dfu-util](https://dfu-util.sourceforge.net/)
 * and [fwupd](https://github.com/fwupd/fwupd)
 * check the file and write the firmware to the device. STM32
 * microcontrollers, System76 Launch keyboards and the Flipper Zero are
 * among the devices updated this way.
 * 
 * This Kaitai Struct implementation parses two DFU formats, both with the
 * `.dfu` extension:
 * 
 * * A **plain DFU file** is the firmware followed by the DFU suffix. The
 *   suffix contains the USB vendor ID and product ID of the device to be
 *   updated and ends with a CRC.
 * * **DfuSe** is an extension of DFU by STMicroelectronics (ST). A DfuSe file
 *   starts with a prefix that begins with `DfuSe`. Then come the targets,
 *   which ST's specification UM0391
 *   [calls images](https://rc.fdr.hu/UM0391.pdf#page=5).
 *   Each target contains elements, and each element is a block of data with
 *   its address on the device. The file ends with the same DFU suffix as a
 *   plain DFU file.
 * 
 * A file that starts with `DfuSe` is parsed as a DfuSe file, and any other
 * file as a plain DFU file. This implementation reads a DfuSe file from the
 * start and stops right after the suffix, so a DfuSe file can also be parsed
 * at the start of a larger stream, e.g. when carving the DfuSe file out of a
 * larger file. In contrast, a plain DFU file has no length field at its
 * start, so this implementation reads the suffix from the end of the stream.
 * Therefore, a plain DFU file **must end where the stream ends**.
 * 
 * For plain DFU files, this implementation checks the `UFD` signature and
 * that `len_suffix` is at least 16 and at most the file size, as dfu-util
 * does. There are two differences from dfu-util:
 * 
 * * The CRC isn't checked.
 * * `dfu_version` must be 0x0100, as DFU 1.1 specifies. dfu-util accepts
 *   any value.
 * 
 * For DfuSe files, this Kaitai Struct implementation checks what ST's own
 * reader (the `STDFUFiles` library of ST's DfuSe Demo) checks, with these
 * differences:
 * 
 * * The CRC isn't checked.
 * * ST's reader takes the suffix from the last 16 bytes of the file, while
 *   this Kaitai Struct implementation reads the suffix right after the last
 *   target. ST's reader therefore rejects a file with extra bytes after the
 *   suffix, but this implementation ignores such bytes. Extra bytes between
 *   the last target and the suffix are the opposite case: ST's reader
 *   doesn't notice them, but this implementation rejects them.
 * * `len_file`, `len_elements` and `has_name_raw` are checked, although ST's
 *   reader doesn't check them.
 * * Target names are decoded as ASCII, so in some Kaitai Struct target
 *   languages (e.g. Python), a name with a byte above 0x7F would fail to
 *   parse.
 * 
 * UM0391 says that the fields of the
 * [prefix](https://rc.fdr.hu/UM0391.pdf#page=4)
 * and of the
 * [targets and elements](https://rc.fdr.hu/UM0391.pdf#page=6)
 * are big-endian. However, ST's own code, dfu-util, fwupd and all files
 * examined use little-endian, and so does this Kaitai Struct implementation.
 * 
 * Test files:
 * 
 * * <https://github.com/STMicroelectronics/STM32CubeF0/blob/693b250128d3505fe0ecf00c6271e2fa1d38f74f/Projects/STM32F072B-Discovery/Applications/USB_Device/DFU_Standalone/Binary/STM32F072B-Discovery_SysTick_0x08007000.dfu> -
 *   a DfuSe file from ST's examples for the STM32F072B-Discovery board.
 * * <https://micropython.org/download/ESPRUINO_PICO/> - DfuSe files with
 *   MicroPython for the Espruino Pico board. The download pages of many
 *   other STM32 boards have such files too.
 * * <https://github.com/particle-iot/device-os/releases/download/spark_11/core-firmware.dfu> -
 *   a plain DFU file with the firmware for Particle's Core board.
 * * <https://github.com/fwupd/fwupd-test-firmware/tree/e4ed048a3d5bbd1f1df08702052277959cca7e80/ci-tests/plugins/dfu/tests> -
 *   fwupd's plain DFU test files.
 * \sa https://www.usb.org/sites/default/files/DFU_1.1.pdf#page=40 USB DFU 1.1, Appendix B "DFU File Suffix"
 * \sa https://rc.fdr.hu/UM0391.pdf UM0391 "DfuSe File Format Specification" (ST, Rev 1)
 * \sa https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/STDFUFiles/DFUFILE.CPP ST's DfuSe reader and writer (DfuSe Demo V3.0.6, mirrored by Gadgetoid)
 * \sa https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_file.c dfu-util's DFU file reader (Git tag "v0.11")
 */

#[derive(Default, Debug, Clone)]
pub struct Dfu {
    pub _root: SharedType<Dfu>,
    pub _parent: SharedType<Dfu>,
    pub _self: SharedType<Self>,
    dfuse: RefCell<OptRc<Dfu_Dfuse>>,
    firmware: RefCell<Vec<u8>>,
    suffix: RefCell<OptRc<Dfu_Suffix>>,
    _io: RefCell<BytesReader>,
    f_bytes_lookahead: Cell<bool>,
    bytes_lookahead: RefCell<Vec<u8>>,
    f_is_dfuse: Cell<bool>,
    is_dfuse: RefCell<bool>,
    f_len_suffix_at_end: Cell<bool>,
    len_suffix_at_end: RefCell<u8>,
}
impl KStruct for Dfu {
    type Root = Dfu;
    type Parent = Dfu;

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
        if *self_rc.is_dfuse()? {
            let t = Self::read_into::<_, Dfu_Dfuse>(&*_io, Some(self_rc._root.clone()), Some(self_rc._self.clone()))?.into();
            *self_rc.dfuse.borrow_mut() = t;
        }
        if !(*self_rc.is_dfuse()?) {
            *self_rc.firmware.borrow_mut() = _io.read_bytes(((_io.size() as i32) - (*self_rc.len_suffix_at_end()? as i32)) as usize)?.into();
        }
        let f = |t : &mut Dfu_Suffix| Ok(t.set_params(*self_rc.is_dfuse()?));
        let t = Self::read_into_with_init::<_, Dfu_Suffix>(&*_io, Some(self_rc._root.clone()), Some(self_rc._self.clone()), &f)?.into();
        *self_rc.suffix.borrow_mut() = t;
        Ok(())
    }
}
impl Dfu {
    pub fn bytes_lookahead(
        &self
    ) -> KResult<Ref<'_, Vec<u8>>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_bytes_lookahead.get() {
            return Ok(self.bytes_lookahead.borrow());
        }
        self.f_bytes_lookahead.set(true);
        let _pos = _io.pos();
        _io.seek(0 as usize)?;
        *self.bytes_lookahead.borrow_mut() = _io.read_bytes(5 as usize)?.into();
        _io.seek(_pos)?;
        Ok(self.bytes_lookahead.borrow())
    }
    pub fn is_dfuse(
        &self
    ) -> KResult<Ref<'_, bool>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_is_dfuse.get() {
            return Ok(self.is_dfuse.borrow());
        }
        self.f_is_dfuse.set(true);
        *self.is_dfuse.borrow_mut() = (*self.bytes_lookahead()? == vec![0x44u8, 0x66u8, 0x75u8, 0x53u8, 0x65u8]) as bool;
        Ok(self.is_dfuse.borrow())
    }

    /**
     * `<suffix>.len_suffix`, read from the end of a plain DFU file to find
     * where the firmware ends.
     */
    pub fn len_suffix_at_end(
        &self
    ) -> KResult<Ref<'_, u8>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_len_suffix_at_end.get() {
            return Ok(self.len_suffix_at_end.borrow());
        }
        self.f_len_suffix_at_end.set(true);
        if !(*self.is_dfuse()?) {
            let _pos = _io.pos();
            _io.seek(((_io.size() as i32) - (5 as i32)) as usize)?;
            *self.len_suffix_at_end.borrow_mut() = _io.read_u1()?.into();
            if !(((*self.len_suffix_at_end()? as u8) >= (16 as u8))) {
                return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::LessThan, src_path: "/instances/len_suffix_at_end".to_string() }));
            }
            if !(((*self.len_suffix_at_end()? as i32) <= (_io.size() as i32))) {
                return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::GreaterThan, src_path: "/instances/len_suffix_at_end".to_string() }));
            }
            _io.seek(_pos)?;
        }
        Ok(self.len_suffix_at_end.borrow())
    }
}
impl Dfu {
    pub fn dfuse(&self) -> Ref<'_, OptRc<Dfu_Dfuse>> {
        self.dfuse.borrow()
    }
}

/**
 * The firmware. dfu-util
 * [sends](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_load.c#l113)
 * everything before the suffix to the device. Some devices expect a
 * prefix of their own at the start of the firmware, e.g. TI Stellaris
 * and NXP LPC microcontrollers. dfu-util's `dfu-prefix` tool
 * [can add either of these prefixes](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_file.c#l381).
 * This Kaitai Struct implementation leaves such a prefix in `firmware`.
 */
impl Dfu {
    pub fn firmware(&self) -> Ref<'_, Vec<u8>> {
        self.firmware.borrow()
    }
}
impl Dfu {
    pub fn suffix(&self) -> Ref<'_, OptRc<Dfu_Suffix>> {
        self.suffix.borrow()
    }
}
impl Dfu {
    pub fn _io(&self) -> Ref<'_, BytesReader> {
        self._io.borrow()
    }
}

/**
 * The DfuSe prefix (`DFUPREFIX` in UM0391 and ST's code) and the
 * targets.
 */

#[derive(Default, Debug, Clone)]
pub struct Dfu_Dfuse {
    pub _root: SharedType<Dfu>,
    pub _parent: SharedType<Dfu>,
    pub _self: SharedType<Self>,
    magic: RefCell<Vec<u8>>,
    version: RefCell<u8>,
    len_file: RefCell<u32>,
    num_targets: RefCell<u8>,
    targets: RefCell<Vec<OptRc<Dfu_Target>>>,
    unnamed5: RefCell<Vec<u8>>,
    _io: RefCell<BytesReader>,
}
impl KStruct for Dfu_Dfuse {
    type Root = Dfu;
    type Parent = Dfu;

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
        *self_rc.magic.borrow_mut() = _io.read_bytes(5 as usize)?.into();
        if !(*self_rc.magic() == vec![0x44u8, 0x66u8, 0x75u8, 0x53u8, 0x65u8]) {
            return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::NotEqual, src_path: "/types/dfuse/seq/0".to_string() }));
        }
        *self_rc.version.borrow_mut() = _io.read_u1()?.into();
        if !(((*self_rc.version() as u8) == (1 as u8))) {
            return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::NotEqual, src_path: "/types/dfuse/seq/1".to_string() }));
        }
        *self_rc.len_file.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.num_targets.borrow_mut() = _io.read_u1()?.into();
        *self_rc.targets.borrow_mut() = Vec::new();
        let l_targets = *self_rc.num_targets();
        for _i in 0..l_targets {
            let t = Self::read_into::<_, Dfu_Target>(&*_io, Some(self_rc._root.clone()), Some(self_rc._self.clone()))?.into();
            self_rc.targets.borrow_mut().push(t);
        }
        *self_rc.unnamed5.borrow_mut() = _io.read_bytes(0 as usize)?.into();
        let _tmpa = *self_rc.unnamed5();
        if !( ((((*self_rc.len_file() as i32) == (_io.pos() as i32))) || (((*self_rc.len_file() as i32) == (((_io.pos() as i32) + (16 as i32)) as i32)))) ) {
            return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::Expr, src_path: "/types/dfuse/seq/5".to_string() }));
        }
        Ok(())
    }
}
impl Dfu_Dfuse {
}
impl Dfu_Dfuse {
    pub fn magic(&self) -> Ref<'_, Vec<u8>> {
        self.magic.borrow()
    }
}
impl Dfu_Dfuse {
    pub fn version(&self) -> Ref<'_, u8> {
        self.version.borrow()
    }
}

/**
 * Length of the file, either with or without the 16-byte suffix
 * (writers differ).
 */
impl Dfu_Dfuse {
    pub fn len_file(&self) -> Ref<'_, u32> {
        self.len_file.borrow()
    }
}
impl Dfu_Dfuse {
    pub fn num_targets(&self) -> Ref<'_, u8> {
        self.num_targets.borrow()
    }
}
impl Dfu_Dfuse {
    pub fn targets(&self) -> Ref<'_, Vec<OptRc<Dfu_Target>>> {
        self.targets.borrow()
    }
}
impl Dfu_Dfuse {
    pub fn unnamed5(&self) -> Ref<'_, Vec<u8>> {
        self.unnamed5.borrow()
    }
}
impl Dfu_Dfuse {
    pub fn _io(&self) -> Ref<'_, BytesReader> {
        self._io.borrow()
    }
}

#[derive(Default, Debug, Clone)]
pub struct Dfu_Element {
    pub _root: SharedType<Dfu>,
    pub _parent: SharedType<Dfu_Target>,
    pub _self: SharedType<Self>,
    address: RefCell<u32>,
    len_data: RefCell<u32>,
    data: RefCell<Vec<u8>>,
    _io: RefCell<BytesReader>,
}
impl KStruct for Dfu_Element {
    type Root = Dfu;
    type Parent = Dfu_Target;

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
        *self_rc.address.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.len_data.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.data.borrow_mut() = _io.read_bytes(*self_rc.len_data() as usize)?.into();
        Ok(())
    }
}
impl Dfu_Element {
}

/**
 * Address on the device where `data` is written.
 */
impl Dfu_Element {
    pub fn address(&self) -> Ref<'_, u32> {
        self.address.borrow()
    }
}
impl Dfu_Element {
    pub fn len_data(&self) -> Ref<'_, u32> {
        self.len_data.borrow()
    }
}
impl Dfu_Element {
    pub fn data(&self) -> Ref<'_, Vec<u8>> {
        self.data.borrow()
    }
}
impl Dfu_Element {
    pub fn _io(&self) -> Ref<'_, BytesReader> {
        self._io.borrow()
    }
}

#[derive(Default, Debug, Clone)]
pub struct Dfu_Suffix {
    pub _root: SharedType<Dfu>,
    pub _parent: SharedType<Dfu>,
    pub _self: SharedType<Self>,
    is_dfuse: RefCell<bool>,
    extra: RefCell<Vec<u8>>,
    firmware_version: RefCell<u16>,
    product_id: RefCell<u16>,
    vendor_id: RefCell<u16>,
    dfu_version: RefCell<u16>,
    magic: RefCell<Vec<u8>>,
    len_suffix: RefCell<u8>,
    crc32: RefCell<u32>,
    _io: RefCell<BytesReader>,
}
impl KStruct for Dfu_Suffix {
    type Root = Dfu;
    type Parent = Dfu;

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
        if !(*self_rc.is_dfuse()) {
            *self_rc.extra.borrow_mut() = _io.read_bytes(((*_prc.as_ref().unwrap().len_suffix_at_end()? as u8) - (16 as u8)) as usize)?.into();
        }
        *self_rc.firmware_version.borrow_mut() = _io.read_u2le()?.into();
        *self_rc.product_id.borrow_mut() = _io.read_u2le()?.into();
        *self_rc.vendor_id.borrow_mut() = _io.read_u2le()?.into();
        *self_rc.dfu_version.borrow_mut() = _io.read_u2le()?.into();
        if !(((*self_rc.dfu_version() as i32) == (if *self_rc.is_dfuse() { 282 } else { 256 } as i32))) {
            return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::NotEqual, src_path: "/types/suffix/seq/4".to_string() }));
        }
        *self_rc.magic.borrow_mut() = _io.read_bytes(3 as usize)?.into();
        if !(*self_rc.magic() == vec![0x55u8, 0x46u8, 0x44u8]) {
            return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::NotEqual, src_path: "/types/suffix/seq/5".to_string() }));
        }
        *self_rc.len_suffix.borrow_mut() = _io.read_u1()?.into();
        if !(*self_rc.len_suffix() == if *self_rc.is_dfuse() { 16 } else { *_prc.as_ref().unwrap().len_suffix_at_end()? }) {
            return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::NotEqual, src_path: "/types/suffix/seq/6".to_string() }));
        }
        *self_rc.crc32.borrow_mut() = _io.read_u4le()?.into();
        Ok(())
    }
}
impl Dfu_Suffix {
    pub fn is_dfuse(&self) -> Ref<'_, bool> {
        self.is_dfuse.borrow()
    }
}
impl Dfu_Suffix {
    pub fn set_params(&mut self, is_dfuse: bool) {
        *self.is_dfuse.borrow_mut() = is_dfuse;
    }
}
impl Dfu_Suffix {
}

/**
 * Fields that vendors or later revisions of DFU add before the
 * standard fields of the suffix, as
 * [DFU 1.1](https://www.usb.org/sites/default/files/DFU_1.1.pdf#page=40)
 * allows. fwupd's test file
 * [`metadata.dfu`](https://github.com/fwupd/fwupd-test-firmware/blob/e4ed048a3d5bbd1f1df08702052277959cca7e80/ci-tests/plugins/dfu/tests/metadata.dfu)
 * has 13 bytes here.
 */
impl Dfu_Suffix {
    pub fn extra(&self) -> Ref<'_, Vec<u8>> {
        self.extra.borrow()
    }
}

/**
 * Version of the firmware as a BCD number, or 0xFFFF if none is
 * given.
 */
impl Dfu_Suffix {
    pub fn firmware_version(&self) -> Ref<'_, u16> {
        self.firmware_version.borrow()
    }
}

/**
 * USB product ID of the device to be updated, or 0xFFFF for any
 * product of the vendor.
 */
impl Dfu_Suffix {
    pub fn product_id(&self) -> Ref<'_, u16> {
        self.product_id.borrow()
    }
}

/**
 * USB vendor ID of the device to be updated, or 0xFFFF for any
 * device. Vendor and product IDs are listed at
 * <http://www.linux-usb.org/usb.ids>.
 */
impl Dfu_Suffix {
    pub fn vendor_id(&self) -> Ref<'_, u16> {
        self.vendor_id.borrow()
    }
}

/**
 * Version of the DFU specification: 0x0100 in plain DFU files and
 * 0x011A in DfuSe files. dfu-util
 * [calls 0x011A](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfuse.c#l758)
 * "DfuSe file version 1.1a".
 */
impl Dfu_Suffix {
    pub fn dfu_version(&self) -> Ref<'_, u16> {
        self.dfu_version.borrow()
    }
}
impl Dfu_Suffix {
    pub fn magic(&self) -> Ref<'_, Vec<u8>> {
        self.magic.borrow()
    }
}

/**
 * Length of the suffix, from `extra` (if any) to `crc32`.
 */
impl Dfu_Suffix {
    pub fn len_suffix(&self) -> Ref<'_, u8> {
        self.len_suffix.borrow()
    }
}

/**
 * CRC-32 of all bytes of the file before this field, without the
 * final XOR of the usual CRC-32. In Python, this is
 * `zlib.crc32(data) ^ 0xffffffff`, where `data` contains these bytes.
 * 
 * This Kaitai Struct implementation doesn't check the CRC.
 * [ST's reader](https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/STDFUFiles/DFUFILE.CPP#L152),
 * [dfu-util](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_file.c#l301)
 * and
 * [fwupd](https://github.com/fwupd/fwupd/blob/27be80ac78856aeb297d7ce7b0c6eead6682d6ec/libfwupdplugin/fu-dfu-firmware.c#L253-L264)
 * do.
 */
impl Dfu_Suffix {
    pub fn crc32(&self) -> Ref<'_, u32> {
        self.crc32.borrow()
    }
}
impl Dfu_Suffix {
    pub fn _io(&self) -> Ref<'_, BytesReader> {
        self._io.borrow()
    }
}

/**
 * The target prefix (`TARGETPREFIX` in ST's code) and the elements.
 * UM0391 calls this a DFU image.
 */

#[derive(Default, Debug, Clone)]
pub struct Dfu_Target {
    pub _root: SharedType<Dfu>,
    pub _parent: SharedType<Dfu_Dfuse>,
    pub _self: SharedType<Self>,
    magic: RefCell<Vec<u8>>,
    alt_setting: RefCell<u8>,
    has_name_raw: RefCell<u32>,
    name: RefCell<String>,
    unused_name: RefCell<Vec<u8>>,
    len_elements: RefCell<u32>,
    num_elements: RefCell<u32>,
    unnamed7: RefCell<Vec<u8>>,
    elements: RefCell<Vec<OptRc<Dfu_Element>>>,
    unnamed9: RefCell<Vec<u8>>,
    _io: RefCell<BytesReader>,
    f_has_name: Cell<bool>,
    has_name: RefCell<bool>,
    f_ofs_elements: Cell<bool>,
    ofs_elements: RefCell<i32>,
}
impl KStruct for Dfu_Target {
    type Root = Dfu;
    type Parent = Dfu_Dfuse;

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
        *self_rc.magic.borrow_mut() = _io.read_bytes(6 as usize)?.into();
        if !(*self_rc.magic() == vec![0x54u8, 0x61u8, 0x72u8, 0x67u8, 0x65u8, 0x74u8]) {
            return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::NotEqual, src_path: "/types/target/seq/0".to_string() }));
        }
        *self_rc.alt_setting.borrow_mut() = _io.read_u1()?.into();
        *self_rc.has_name_raw.borrow_mut() = _io.read_u4le()?.into();
        if !( ((((*self_rc.has_name_raw() as u32) == (0 as u32))) || (((*self_rc.has_name_raw() as u32) == (1 as u32)))) ) {
            return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::NotAnyOf, src_path: "/types/target/seq/2".to_string() }));
        }
        if *self_rc.has_name()? {
            *self_rc.name.borrow_mut() = bytes_to_str(&bytes_terminate(&_io.read_bytes(255 as usize)?.into(), 0, false).into(), "ASCII")?;
        }
        if !(*self_rc.has_name()?) {
            *self_rc.unused_name.borrow_mut() = _io.read_bytes(255 as usize)?.into();
        }
        *self_rc.len_elements.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.num_elements.borrow_mut() = _io.read_u4le()?.into();
        if ((*self_rc.ofs_elements()? as i32) < (0 as i32)) {
            *self_rc.unnamed7.borrow_mut() = _io.read_bytes(0 as usize)?.into();
        }
        *self_rc.elements.borrow_mut() = Vec::new();
        let l_elements = *self_rc.num_elements();
        for _i in 0..l_elements {
            let t = Self::read_into::<_, Dfu_Element>(&*_io, Some(self_rc._root.clone()), Some(self_rc._self.clone()))?.into();
            self_rc.elements.borrow_mut().push(t);
        }
        *self_rc.unnamed9.borrow_mut() = _io.read_bytes(0 as usize)?.into();
        let _tmpa = *self_rc.unnamed9();
        if !(((((_io.pos() as i32) - (*self_rc.ofs_elements()? as i32)) as i32) == (*self_rc.len_elements() as i32))) {
            return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::Expr, src_path: "/types/target/seq/9".to_string() }));
        }
        Ok(())
    }
}
impl Dfu_Target {
    pub fn has_name(
        &self
    ) -> KResult<Ref<'_, bool>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_has_name.get() {
            return Ok(self.has_name.borrow());
        }
        self.f_has_name.set(true);
        *self.has_name.borrow_mut() = (((*self.has_name_raw() as u32) != (0 as u32))) as bool;
        Ok(self.has_name.borrow())
    }
    pub fn ofs_elements(
        &self
    ) -> KResult<Ref<'_, i32>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_ofs_elements.get() {
            return Ok(self.ofs_elements.borrow());
        }
        self.f_ofs_elements.set(true);
        *self.ofs_elements.borrow_mut() = (_io.pos()) as i32;
        Ok(self.ofs_elements.borrow())
    }
}
impl Dfu_Target {
    pub fn magic(&self) -> Ref<'_, Vec<u8>> {
        self.magic.borrow()
    }
}

/**
 * Alternate setting of the device's DFU interface to use when writing
 * the target.
 */
impl Dfu_Target {
    pub fn alt_setting(&self) -> Ref<'_, u8> {
        self.alt_setting.borrow()
    }
}
impl Dfu_Target {
    pub fn has_name_raw(&self) -> Ref<'_, u32> {
        self.has_name_raw.borrow()
    }
}

/**
 * Name of the target, e.g. `Flipper Zero F7` or `ST...`. The three
 * dots are part of the name: `ST...` is the default name in
 * [ST's DfuFileMgr](https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/DfuFileMgr/DfuFileMgrDlg.cpp#L53)
 * and in dfu-util v0.11's
 * [`dfuse-pack.py`](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/dfuse-pack.py#l17).
 * 
 * ST's tools write names in the Windows ANSI code page of the
 * writer's system
 * ([build settings](https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/DfuFileMgr/DfuFileMgr.vcxproj#L28-L51)).
 * This Kaitai Struct implementation decodes names as ASCII, which all
 * Windows ANSI code pages share. All names in the files examined are
 * ASCII. In some Kaitai Struct target languages (e.g. Python), a name
 * with a byte above 0x7F would fail to parse.
 * 
 * The name ends at the first null byte. ST's writer
 * [leaves](https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/STDFUFiles/DFUFILE.CPP#L239)
 * uninitialized bytes after it, which this implementation ignores.
 */
impl Dfu_Target {
    pub fn name(&self) -> Ref<'_, String> {
        self.name.borrow()
    }
}

/**
 * The name field of a target without a name. Readers ignore it.
 */
impl Dfu_Target {
    pub fn unused_name(&self) -> Ref<'_, Vec<u8>> {
        self.unused_name.borrow()
    }
}

/**
 * Length of `elements` in bytes.
 */
impl Dfu_Target {
    pub fn len_elements(&self) -> Ref<'_, u32> {
        self.len_elements.borrow()
    }
}
impl Dfu_Target {
    pub fn num_elements(&self) -> Ref<'_, u32> {
        self.num_elements.borrow()
    }
}
impl Dfu_Target {
    pub fn unnamed7(&self) -> Ref<'_, Vec<u8>> {
        self.unnamed7.borrow()
    }
}
impl Dfu_Target {
    pub fn elements(&self) -> Ref<'_, Vec<OptRc<Dfu_Element>>> {
        self.elements.borrow()
    }
}
impl Dfu_Target {
    pub fn unnamed9(&self) -> Ref<'_, Vec<u8>> {
        self.unnamed9.borrow()
    }
}
impl Dfu_Target {
    pub fn _io(&self) -> Ref<'_, BytesReader> {
        self._io.borrow()
    }
}
