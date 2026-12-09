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
 * An **Android boot image** contains the kernel and the ramdisk that the
 * bootloader of an Android device loads, together with a header that describes
 * them. Recovery images have the same format, and so do
 * [`init_boot` images](https://source.android.com/docs/core/architecture/partitions/generic-boot),
 * which devices launching with Android 13 or later use for the ramdisk.
 * 
 * Header versions 0 to 2 have a configurable page size and optional parts, such
 * as a second-stage bootloader or a device tree blob. Versions 3 and 4 use
 * 4096-byte pages and drop these optional parts. The device tree blob moved to a
 * separate vendor boot image, which this Kaitai Struct implementation doesn't
 * parse. Version 4 can declare a boot signature in the header.
 * 
 * For versions 3 and 4, parsing ends where the parts declared in the header end,
 * so the image can be carved out of a partition dump. Data appended after
 * these parts isn't read, for example:
 * 
 * * the 16 KiB boot signature that Generic Kernel Image (GKI) certification
 *   [appends](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/gki/certify_bootimg.py#79)
 *   without declaring it in the header
 * * the footer that Android Verified Boot (AVB) adds at the end of the
 *   partition
 * \sa https://source.android.com/docs/core/architecture/bootloader/boot-image-header Source
 * \sa https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h Git tag "android-17.0.0_r2"
 */

#[derive(Default, Debug, Clone)]
pub struct AndroidImg {
    pub _root: SharedType<AndroidImg>,
    pub _parent: SharedType<AndroidImg>,
    pub _self: SharedType<Self>,
    magic: RefCell<Vec<u8>>,
    body: RefCell<Option<AndroidImg_Body>>,
    _io: RefCell<BytesReader>,
    f_header_version: Cell<bool>,
    header_version: RefCell<u32>,
}
#[derive(Debug, Clone)]
pub enum AndroidImg_Body {
    AndroidImg_BodyV0V1V2(OptRc<AndroidImg_BodyV0V1V2>),
    AndroidImg_BodyV3V4(OptRc<AndroidImg_BodyV3V4>),
}
impl From<&AndroidImg_Body> for OptRc<AndroidImg_BodyV0V1V2> {
    fn from(v: &AndroidImg_Body) -> Self {
        if let AndroidImg_Body::AndroidImg_BodyV0V1V2(x) = v {
            return x.clone();
        }
        panic!("expected AndroidImg_Body::AndroidImg_BodyV0V1V2, got {:?}", v)
    }
}
impl From<OptRc<AndroidImg_BodyV0V1V2>> for AndroidImg_Body {
    fn from(v: OptRc<AndroidImg_BodyV0V1V2>) -> Self {
        Self::AndroidImg_BodyV0V1V2(v)
    }
}
impl From<&AndroidImg_Body> for OptRc<AndroidImg_BodyV3V4> {
    fn from(v: &AndroidImg_Body) -> Self {
        if let AndroidImg_Body::AndroidImg_BodyV3V4(x) = v {
            return x.clone();
        }
        panic!("expected AndroidImg_Body::AndroidImg_BodyV3V4, got {:?}", v)
    }
}
impl From<OptRc<AndroidImg_BodyV3V4>> for AndroidImg_Body {
    fn from(v: OptRc<AndroidImg_BodyV3V4>) -> Self {
        Self::AndroidImg_BodyV3V4(v)
    }
}
impl KStruct for AndroidImg {
    type Root = AndroidImg;
    type Parent = AndroidImg;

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
        *self_rc.magic.borrow_mut() = _io.read_bytes(8 as usize)?.into();
        if !(*self_rc.magic() == vec![0x41u8, 0x4eu8, 0x44u8, 0x52u8, 0x4fu8, 0x49u8, 0x44u8, 0x21u8]) {
            return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::NotEqual, src_path: "/seq/0".to_string() }));
        }
        {
            let on = ((*self_rc.header_version()? as u32) < (3 as u32));
            if *on == true {
                let t = Self::read_into::<_, AndroidImg_BodyV0V1V2>(&*_io, Some(self_rc._root.clone()), Some(self_rc._self.clone()))?.into();
                *self_rc.body.borrow_mut() = Some(t);
            }
            else {
                let t = Self::read_into::<_, AndroidImg_BodyV3V4>(&*_io, Some(self_rc._root.clone()), Some(self_rc._self.clone()))?.into();
                *self_rc.body.borrow_mut() = Some(t);
            }
        }
        Ok(())
    }
}
impl AndroidImg {
    pub fn header_version(
        &self
    ) -> KResult<Ref<'_, u32>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_header_version.get() {
            return Ok(self.header_version.borrow());
        }
        self.f_header_version.set(true);
        let _pos = _io.pos();
        _io.seek(40 as usize)?;
        *self.header_version.borrow_mut() = _io.read_u4le()?.into();
        if !(((*self.header_version()? as u32) <= (4 as u32))) {
            return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::GreaterThan, src_path: "/instances/header_version".to_string() }));
        }
        _io.seek(_pos)?;
        Ok(self.header_version.borrow())
    }
}
impl AndroidImg {
    pub fn magic(&self) -> Ref<'_, Vec<u8>> {
        self.magic.borrow()
    }
}
impl AndroidImg {
    pub fn body(&self) -> Ref<'_, Option<AndroidImg_Body>> {
        self.body.borrow()
    }
}
impl AndroidImg {
    pub fn _io(&self) -> Ref<'_, BytesReader> {
        self._io.borrow()
    }
}

#[derive(Default, Debug, Clone)]
pub struct AndroidImg_BodyV0V1V2 {
    pub _root: SharedType<AndroidImg>,
    pub _parent: SharedType<AndroidImg>,
    pub _self: SharedType<Self>,
    kernel: RefCell<OptRc<AndroidImg_Load>>,
    ramdisk: RefCell<OptRc<AndroidImg_Load>>,
    second: RefCell<OptRc<AndroidImg_Load>>,
    tags_load: RefCell<u32>,
    page_size: RefCell<u32>,
    header_version: RefCell<u32>,
    os_version: RefCell<OptRc<AndroidImg_OsVersion>>,
    name: RefCell<String>,
    cmdline: RefCell<String>,
    sha: RefCell<Vec<u8>>,
    extra_cmdline: RefCell<String>,
    recovery_dtbo: RefCell<OptRc<AndroidImg_SizeOffset>>,
    boot_header_size: RefCell<u32>,
    dtb: RefCell<OptRc<AndroidImg_LoadLong>>,
    _io: RefCell<BytesReader>,
    f_base: Cell<bool>,
    base: RefCell<i32>,
    f_dtb_img: Cell<bool>,
    dtb_img: RefCell<Vec<u8>>,
    f_dtb_offset: Cell<bool>,
    dtb_offset: RefCell<i32>,
    f_kernel_img: Cell<bool>,
    kernel_img: RefCell<Vec<u8>>,
    f_kernel_offset: Cell<bool>,
    kernel_offset: RefCell<i32>,
    f_ramdisk_img: Cell<bool>,
    ramdisk_img: RefCell<Vec<u8>>,
    f_ramdisk_offset: Cell<bool>,
    ramdisk_offset: RefCell<i32>,
    f_recovery_dtbo_img: Cell<bool>,
    recovery_dtbo_img: RefCell<Vec<u8>>,
    f_second_img: Cell<bool>,
    second_img: RefCell<Vec<u8>>,
    f_second_offset: Cell<bool>,
    second_offset: RefCell<i32>,
    f_tags_offset: Cell<bool>,
    tags_offset: RefCell<i32>,
}
impl KStruct for AndroidImg_BodyV0V1V2 {
    type Root = AndroidImg;
    type Parent = AndroidImg;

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
        let t = Self::read_into::<_, AndroidImg_Load>(&*_io, Some(self_rc._root.clone()), Some(self_rc._self.clone()))?.into();
        *self_rc.kernel.borrow_mut() = t;
        let t = Self::read_into::<_, AndroidImg_Load>(&*_io, Some(self_rc._root.clone()), Some(self_rc._self.clone()))?.into();
        *self_rc.ramdisk.borrow_mut() = t;
        let t = Self::read_into::<_, AndroidImg_Load>(&*_io, Some(self_rc._root.clone()), Some(self_rc._self.clone()))?.into();
        *self_rc.second.borrow_mut() = t;
        *self_rc.tags_load.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.page_size.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.header_version.borrow_mut() = _io.read_u4le()?.into();
        let t = Self::read_into::<_, AndroidImg_OsVersion>(&*_io, Some(self_rc._root.clone()), None)?.into();
        *self_rc.os_version.borrow_mut() = t;
        *self_rc.name.borrow_mut() = bytes_to_str(&bytes_terminate(&_io.read_bytes(16 as usize)?.into(), 0, false).into(), "ASCII")?;
        *self_rc.cmdline.borrow_mut() = bytes_to_str(&bytes_terminate(&_io.read_bytes(512 as usize)?.into(), 0, false).into(), "ASCII")?;
        *self_rc.sha.borrow_mut() = _io.read_bytes(32 as usize)?.into();
        *self_rc.extra_cmdline.borrow_mut() = bytes_to_str(&bytes_terminate(&_io.read_bytes(1024 as usize)?.into(), 0, false).into(), "ASCII")?;
        if ((*self_rc.header_version() as u32) > (0 as u32)) {
            let t = Self::read_into::<_, AndroidImg_SizeOffset>(&*_io, Some(self_rc._root.clone()), Some(self_rc._self.clone()))?.into();
            *self_rc.recovery_dtbo.borrow_mut() = t;
        }
        if ((*self_rc.header_version() as u32) > (0 as u32)) {
            *self_rc.boot_header_size.borrow_mut() = _io.read_u4le()?.into();
        }
        if ((*self_rc.header_version() as u32) > (1 as u32)) {
            let t = Self::read_into::<_, AndroidImg_LoadLong>(&*_io, Some(self_rc._root.clone()), Some(self_rc._self.clone()))?.into();
            *self_rc.dtb.borrow_mut() = t;
        }
        Ok(())
    }
}
impl AndroidImg_BodyV0V1V2 {

    /**
     * base loading address
     */
    pub fn base(
        &self
    ) -> KResult<Ref<'_, i32>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_base.get() {
            return Ok(self.base.borrow());
        }
        self.f_base.set(true);
        *self.base.borrow_mut() = (((*self.kernel().addr() as i32) - (32768 as i32))) as i32;
        Ok(self.base.borrow())
    }
    pub fn dtb_img(
        &self
    ) -> KResult<Ref<'_, Vec<u8>>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_dtb_img.get() {
            return Ok(self.dtb_img.borrow());
        }
        self.f_dtb_img.set(true);
        if  ((((*self.header_version() as u32) > (1 as u32))) && (((*self.dtb().size() as u32) > (0 as u32))))  {
            let _pos = _io.pos();
            _io.seek(((((((((((((((((*self.page_size() as u32) + (*self.kernel().size() as u32)) as i32) + (*self.ramdisk().size() as i32)) as i32) + (*self.second().size() as i32)) as i32) + (*self.recovery_dtbo().size() as i32)) as i32) + (*self.page_size() as i32)) as i32) - (1 as i32)) as i32) / (*self.page_size() as i32)) as i32) * (*self.page_size() as i32)) as usize)?;
            *self.dtb_img.borrow_mut() = _io.read_bytes(*self.dtb().size() as usize)?.into();
            _io.seek(_pos)?;
        }
        Ok(self.dtb_img.borrow())
    }

    /**
     * dtb offset from base
     */
    pub fn dtb_offset(
        &self
    ) -> KResult<Ref<'_, i32>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_dtb_offset.get() {
            return Ok(self.dtb_offset.borrow());
        }
        self.f_dtb_offset.set(true);
        if ((*self.header_version() as u32) > (1 as u32)) {
            *self.dtb_offset.borrow_mut() = (if ((*self.dtb().addr() as u64) > (0 as u64)) { ((*self.dtb().addr() as i32) - (*self.base()? as i32)) } else { 0 }) as i32;
        }
        Ok(self.dtb_offset.borrow())
    }
    pub fn kernel_img(
        &self
    ) -> KResult<Ref<'_, Vec<u8>>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_kernel_img.get() {
            return Ok(self.kernel_img.borrow());
        }
        self.f_kernel_img.set(true);
        let _pos = _io.pos();
        _io.seek(*self.page_size() as usize)?;
        *self.kernel_img.borrow_mut() = _io.read_bytes(*self.kernel().size() as usize)?.into();
        _io.seek(_pos)?;
        Ok(self.kernel_img.borrow())
    }

    /**
     * kernel offset from base
     */
    pub fn kernel_offset(
        &self
    ) -> KResult<Ref<'_, i32>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_kernel_offset.get() {
            return Ok(self.kernel_offset.borrow());
        }
        self.f_kernel_offset.set(true);
        *self.kernel_offset.borrow_mut() = (((*self.kernel().addr() as i32) - (*self.base()? as i32))) as i32;
        Ok(self.kernel_offset.borrow())
    }
    pub fn ramdisk_img(
        &self
    ) -> KResult<Ref<'_, Vec<u8>>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_ramdisk_img.get() {
            return Ok(self.ramdisk_img.borrow());
        }
        self.f_ramdisk_img.set(true);
        if ((*self.ramdisk().size() as u32) > (0 as u32)) {
            let _pos = _io.pos();
            _io.seek(((((((((((*self.page_size() as u32) + (*self.kernel().size() as u32)) as i32) + (*self.page_size() as i32)) as i32) - (1 as i32)) as i32) / (*self.page_size() as i32)) as i32) * (*self.page_size() as i32)) as usize)?;
            *self.ramdisk_img.borrow_mut() = _io.read_bytes(*self.ramdisk().size() as usize)?.into();
            _io.seek(_pos)?;
        }
        Ok(self.ramdisk_img.borrow())
    }

    /**
     * ramdisk offset from base
     */
    pub fn ramdisk_offset(
        &self
    ) -> KResult<Ref<'_, i32>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_ramdisk_offset.get() {
            return Ok(self.ramdisk_offset.borrow());
        }
        self.f_ramdisk_offset.set(true);
        *self.ramdisk_offset.borrow_mut() = (if ((*self.ramdisk().addr() as u32) > (0 as u32)) { ((*self.ramdisk().addr() as i32) - (*self.base()? as i32)) } else { 0 }) as i32;
        Ok(self.ramdisk_offset.borrow())
    }
    pub fn recovery_dtbo_img(
        &self
    ) -> KResult<Ref<'_, Vec<u8>>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_recovery_dtbo_img.get() {
            return Ok(self.recovery_dtbo_img.borrow());
        }
        self.f_recovery_dtbo_img.set(true);
        if  ((((*self.header_version() as u32) > (0 as u32))) && (((*self.recovery_dtbo().size() as u32) > (0 as u32))))  {
            let _pos = _io.pos();
            _io.seek(*self.recovery_dtbo().offset() as usize)?;
            *self.recovery_dtbo_img.borrow_mut() = _io.read_bytes(*self.recovery_dtbo().size() as usize)?.into();
            _io.seek(_pos)?;
        }
        Ok(self.recovery_dtbo_img.borrow())
    }
    pub fn second_img(
        &self
    ) -> KResult<Ref<'_, Vec<u8>>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_second_img.get() {
            return Ok(self.second_img.borrow());
        }
        self.f_second_img.set(true);
        if ((*self.second().size() as u32) > (0 as u32)) {
            let _pos = _io.pos();
            _io.seek(((((((((((((*self.page_size() as u32) + (*self.kernel().size() as u32)) as i32) + (*self.ramdisk().size() as i32)) as i32) + (*self.page_size() as i32)) as i32) - (1 as i32)) as i32) / (*self.page_size() as i32)) as i32) * (*self.page_size() as i32)) as usize)?;
            *self.second_img.borrow_mut() = _io.read_bytes(*self.second().size() as usize)?.into();
            _io.seek(_pos)?;
        }
        Ok(self.second_img.borrow())
    }

    /**
     * 2nd bootloader offset from base
     */
    pub fn second_offset(
        &self
    ) -> KResult<Ref<'_, i32>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_second_offset.get() {
            return Ok(self.second_offset.borrow());
        }
        self.f_second_offset.set(true);
        *self.second_offset.borrow_mut() = (if ((*self.second().addr() as u32) > (0 as u32)) { ((*self.second().addr() as i32) - (*self.base()? as i32)) } else { 0 }) as i32;
        Ok(self.second_offset.borrow())
    }

    /**
     * tags offset from base
     */
    pub fn tags_offset(
        &self
    ) -> KResult<Ref<'_, i32>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_tags_offset.get() {
            return Ok(self.tags_offset.borrow());
        }
        self.f_tags_offset.set(true);
        *self.tags_offset.borrow_mut() = (((*self.tags_load() as i32) - (*self.base()? as i32))) as i32;
        Ok(self.tags_offset.borrow())
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn kernel(&self) -> Ref<'_, OptRc<AndroidImg_Load>> {
        self.kernel.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn ramdisk(&self) -> Ref<'_, OptRc<AndroidImg_Load>> {
        self.ramdisk.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn second(&self) -> Ref<'_, OptRc<AndroidImg_Load>> {
        self.second.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn tags_load(&self) -> Ref<'_, u32> {
        self.tags_load.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn page_size(&self) -> Ref<'_, u32> {
        self.page_size.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn header_version(&self) -> Ref<'_, u32> {
        self.header_version.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn os_version(&self) -> Ref<'_, OptRc<AndroidImg_OsVersion>> {
        self.os_version.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn name(&self) -> Ref<'_, String> {
        self.name.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn cmdline(&self) -> Ref<'_, String> {
        self.cmdline.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn sha(&self) -> Ref<'_, Vec<u8>> {
        self.sha.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn extra_cmdline(&self) -> Ref<'_, String> {
        self.extra_cmdline.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn recovery_dtbo(&self) -> Ref<'_, OptRc<AndroidImg_SizeOffset>> {
        self.recovery_dtbo.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn boot_header_size(&self) -> Ref<'_, u32> {
        self.boot_header_size.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn dtb(&self) -> Ref<'_, OptRc<AndroidImg_LoadLong>> {
        self.dtb.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn _io(&self) -> Ref<'_, BytesReader> {
        self._io.borrow()
    }
}

/**
 * \sa https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#218 Git tag "android-17.0.0_r2"
 * \sa https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#324 Git tag "android-17.0.0_r2"
 */

#[derive(Default, Debug, Clone)]
pub struct AndroidImg_BodyV3V4 {
    pub _root: SharedType<AndroidImg>,
    pub _parent: SharedType<AndroidImg>,
    pub _self: SharedType<Self>,
    header: RefCell<OptRc<AndroidImg_HeaderV3V4>>,
    kernel_img: RefCell<Vec<u8>>,
    kernel_padding: RefCell<Vec<u8>>,
    ramdisk_img: RefCell<Vec<u8>>,
    ramdisk_padding: RefCell<Vec<u8>>,
    boot_signature: RefCell<Vec<u8>>,
    boot_signature_padding: RefCell<Vec<u8>>,
    _io: RefCell<BytesReader>,
    header_raw: RefCell<Vec<u8>>,
}
impl KStruct for AndroidImg_BodyV3V4 {
    type Root = AndroidImg;
    type Parent = AndroidImg;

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
        *self_rc.header_raw.borrow_mut() = _io.read_bytes((4096 - 8) as usize)?.into();
        let header_raw = self_rc.header_raw.borrow();
        let _t_header_raw_io = BytesReader::from(header_raw.clone());
        let t = Self::read_into::<BytesReader, AndroidImg_HeaderV3V4>(&_t_header_raw_io, Some(self_rc._root.clone()), Some(self_rc._self.clone()))?.into();
        *self_rc.header.borrow_mut() = t;
        *self_rc.kernel_img.borrow_mut() = _io.read_bytes(*self_rc.header().len_kernel() as usize)?.into();
        *self_rc.kernel_padding.borrow_mut() = _io.read_bytes(modulo(((4096 as i32) - (((*self_rc.header().len_kernel() as i32) % (4096 as i32)) as i32)) as i64, 4096 as i64) as usize)?.into();
        *self_rc.ramdisk_img.borrow_mut() = _io.read_bytes(*self_rc.header().len_ramdisk() as usize)?.into();
        *self_rc.ramdisk_padding.borrow_mut() = _io.read_bytes(modulo(((4096 as i32) - (((*self_rc.header().len_ramdisk() as i32) % (4096 as i32)) as i32)) as i64, 4096 as i64) as usize)?.into();
        if ((*self_rc.header().header_version() as u32) > (3 as u32)) {
            *self_rc.boot_signature.borrow_mut() = _io.read_bytes(*self_rc.header().len_signature() as usize)?.into();
        }
        if ((*self_rc.header().header_version() as u32) > (3 as u32)) {
            *self_rc.boot_signature_padding.borrow_mut() = _io.read_bytes(modulo(((4096 as i32) - (((*self_rc.header().len_signature() as i32) % (4096 as i32)) as i32)) as i64, 4096 as i64) as usize)?.into();
        }
        Ok(())
    }
}
impl AndroidImg_BodyV3V4 {
}
impl AndroidImg_BodyV3V4 {
    pub fn header(&self) -> Ref<'_, OptRc<AndroidImg_HeaderV3V4>> {
        self.header.borrow()
    }
}
impl AndroidImg_BodyV3V4 {
    pub fn kernel_img(&self) -> Ref<'_, Vec<u8>> {
        self.kernel_img.borrow()
    }
}
impl AndroidImg_BodyV3V4 {
    pub fn kernel_padding(&self) -> Ref<'_, Vec<u8>> {
        self.kernel_padding.borrow()
    }
}
impl AndroidImg_BodyV3V4 {
    pub fn ramdisk_img(&self) -> Ref<'_, Vec<u8>> {
        self.ramdisk_img.borrow()
    }
}
impl AndroidImg_BodyV3V4 {
    pub fn ramdisk_padding(&self) -> Ref<'_, Vec<u8>> {
        self.ramdisk_padding.borrow()
    }
}

/**
 * Boot signature declared in the header.
 * 
 * In GKI boot images signed with the
 * [deprecated `--gki_signing_*` options](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#552)
 * of `mkbootimg.py`, the boot signature is an AVB vbmeta image that
 * [certifies](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#597)
 * the header, the kernel and the ramdisk.
 * 
 * The header is written and certified before the signature exists, so
 * `mkbootimg.py` declares a
 * [fixed size of 4096 bytes](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#138)
 * and [fills the rest of the signature with zeros](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#609).
 * 
 * `mkbootimg.py` from Android 12 declares these 4096 bytes in
 * [every version 4 image](https://android.googlesource.com/platform/system/tools/mkbootimg/+/865de6aa00d3e8523e832747921fb86f387e1954/mkbootimg.py#129)
 * and [writes only zeros](https://android.googlesource.com/platform/system/tools/mkbootimg/+/865de6aa00d3e8523e832747921fb86f387e1954/mkbootimg.py#580)
 * if no signing key is given, e.g. in TWRP recovery images. Since
 * Android 13, `mkbootimg.py`
 * [declares no boot signature](https://android.googlesource.com/platform/system/tools/mkbootimg/+/6cb944b82c819b691bc21d8228e155f1db07a446/mkbootimg.py#136)
 * in unsigned images.
 */
impl AndroidImg_BodyV3V4 {
    pub fn boot_signature(&self) -> Ref<'_, Vec<u8>> {
        self.boot_signature.borrow()
    }
}
impl AndroidImg_BodyV3V4 {
    pub fn boot_signature_padding(&self) -> Ref<'_, Vec<u8>> {
        self.boot_signature_padding.borrow()
    }
}
impl AndroidImg_BodyV3V4 {
    pub fn _io(&self) -> Ref<'_, BytesReader> {
        self._io.borrow()
    }
}
impl AndroidImg_BodyV3V4 {
    pub fn header_raw(&self) -> Ref<'_, Vec<u8>> {
        self.header_raw.borrow()
    }
}

/**
 * \sa https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#263 Git tag "android-17.0.0_r2"
 * \sa https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#413 Git tag "android-17.0.0_r2"
 */

#[derive(Default, Debug, Clone)]
pub struct AndroidImg_HeaderV3V4 {
    pub _root: SharedType<AndroidImg>,
    pub _parent: SharedType<AndroidImg_BodyV3V4>,
    pub _self: SharedType<Self>,
    len_kernel: RefCell<u32>,
    len_ramdisk: RefCell<u32>,
    os_version: RefCell<OptRc<AndroidImg_OsVersion>>,
    len_header: RefCell<u32>,
    reserved: RefCell<Vec<u8>>,
    header_version: RefCell<u32>,
    cmdline: RefCell<String>,
    len_signature: RefCell<u32>,
    _io: RefCell<BytesReader>,
}
impl KStruct for AndroidImg_HeaderV3V4 {
    type Root = AndroidImg;
    type Parent = AndroidImg_BodyV3V4;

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
        *self_rc.len_kernel.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.len_ramdisk.borrow_mut() = _io.read_u4le()?.into();
        let t = Self::read_into::<_, AndroidImg_OsVersion>(&*_io, Some(self_rc._root.clone()), None)?.into();
        *self_rc.os_version.borrow_mut() = t;
        *self_rc.len_header.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.reserved.borrow_mut() = _io.read_bytes(16 as usize)?.into();
        *self_rc.header_version.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.cmdline.borrow_mut() = bytes_to_str(&bytes_terminate(&_io.read_bytes(1536 as usize)?.into(), 0, false).into(), "ASCII")?;
        if ((*self_rc.header_version() as u32) > (3 as u32)) {
            *self_rc.len_signature.borrow_mut() = _io.read_u4le()?.into();
        }
        Ok(())
    }
}
impl AndroidImg_HeaderV3V4 {
}
impl AndroidImg_HeaderV3V4 {
    pub fn len_kernel(&self) -> Ref<'_, u32> {
        self.len_kernel.borrow()
    }
}
impl AndroidImg_HeaderV3V4 {
    pub fn len_ramdisk(&self) -> Ref<'_, u32> {
        self.len_ramdisk.borrow()
    }
}

/**
 * OS version and security patch level, as in versions 0 to 2.
 * 
 * GKI boot images from Android 13 on set `os_version` to zero, as
 * [documented](https://source.android.com/docs/core/architecture/kernel/gki-android13-5_10-release-builds#boot-image-os-version-spl)
 * for GKI releases. Device builds store the OS version and the security
 * patch level in AVB properties instead.
 */
impl AndroidImg_HeaderV3V4 {
    pub fn os_version(&self) -> Ref<'_, OptRc<AndroidImg_OsVersion>> {
        self.os_version.borrow()
    }
}
impl AndroidImg_HeaderV3V4 {
    pub fn len_header(&self) -> Ref<'_, u32> {
        self.len_header.borrow()
    }
}
impl AndroidImg_HeaderV3V4 {
    pub fn reserved(&self) -> Ref<'_, Vec<u8>> {
        self.reserved.borrow()
    }
}
impl AndroidImg_HeaderV3V4 {
    pub fn header_version(&self) -> Ref<'_, u32> {
        self.header_version.borrow()
    }
}
impl AndroidImg_HeaderV3V4 {
    pub fn cmdline(&self) -> Ref<'_, String> {
        self.cmdline.borrow()
    }
}
impl AndroidImg_HeaderV3V4 {
    pub fn len_signature(&self) -> Ref<'_, u32> {
        self.len_signature.borrow()
    }
}
impl AndroidImg_HeaderV3V4 {
    pub fn _io(&self) -> Ref<'_, BytesReader> {
        self._io.borrow()
    }
}

#[derive(Default, Debug, Clone)]
pub struct AndroidImg_Load {
    pub _root: SharedType<AndroidImg>,
    pub _parent: SharedType<AndroidImg_BodyV0V1V2>,
    pub _self: SharedType<Self>,
    size: RefCell<u32>,
    addr: RefCell<u32>,
    _io: RefCell<BytesReader>,
}
impl KStruct for AndroidImg_Load {
    type Root = AndroidImg;
    type Parent = AndroidImg_BodyV0V1V2;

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
        *self_rc.size.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.addr.borrow_mut() = _io.read_u4le()?.into();
        Ok(())
    }
}
impl AndroidImg_Load {
}
impl AndroidImg_Load {
    pub fn size(&self) -> Ref<'_, u32> {
        self.size.borrow()
    }
}
impl AndroidImg_Load {
    pub fn addr(&self) -> Ref<'_, u32> {
        self.addr.borrow()
    }
}
impl AndroidImg_Load {
    pub fn _io(&self) -> Ref<'_, BytesReader> {
        self._io.borrow()
    }
}

#[derive(Default, Debug, Clone)]
pub struct AndroidImg_LoadLong {
    pub _root: SharedType<AndroidImg>,
    pub _parent: SharedType<AndroidImg_BodyV0V1V2>,
    pub _self: SharedType<Self>,
    size: RefCell<u32>,
    addr: RefCell<u64>,
    _io: RefCell<BytesReader>,
}
impl KStruct for AndroidImg_LoadLong {
    type Root = AndroidImg;
    type Parent = AndroidImg_BodyV0V1V2;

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
        *self_rc.size.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.addr.borrow_mut() = _io.read_u8le()?.into();
        Ok(())
    }
}
impl AndroidImg_LoadLong {
}
impl AndroidImg_LoadLong {
    pub fn size(&self) -> Ref<'_, u32> {
        self.size.borrow()
    }
}
impl AndroidImg_LoadLong {
    pub fn addr(&self) -> Ref<'_, u64> {
        self.addr.borrow()
    }
}
impl AndroidImg_LoadLong {
    pub fn _io(&self) -> Ref<'_, BytesReader> {
        self._io.borrow()
    }
}

#[derive(Default, Debug, Clone)]
pub struct AndroidImg_OsVersion {
    pub _root: SharedType<AndroidImg>,
    pub _parent: SharedType<KStructUnit>,
    pub _self: SharedType<Self>,
    version: RefCell<u32>,
    _io: RefCell<BytesReader>,
    f_major: Cell<bool>,
    major: RefCell<i32>,
    f_minor: Cell<bool>,
    minor: RefCell<i32>,
    f_month: Cell<bool>,
    month: RefCell<i32>,
    f_patch: Cell<bool>,
    patch: RefCell<i32>,
    f_year: Cell<bool>,
    year: RefCell<i32>,
}
impl KStruct for AndroidImg_OsVersion {
    type Root = AndroidImg;
    type Parent = KStructUnit;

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
        *self_rc.version.borrow_mut() = _io.read_u4le()?.into();
        Ok(())
    }
}
impl AndroidImg_OsVersion {
    pub fn major(
        &self
    ) -> KResult<Ref<'_, i32>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_major.get() {
            return Ok(self.major.borrow());
        }
        self.f_major.set(true);
        *self.major.borrow_mut() = (((((*self.version() as u32) >> (25 as u32)) as i32) & (127 as i32))) as i32;
        Ok(self.major.borrow())
    }
    pub fn minor(
        &self
    ) -> KResult<Ref<'_, i32>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_minor.get() {
            return Ok(self.minor.borrow());
        }
        self.f_minor.set(true);
        *self.minor.borrow_mut() = (((((*self.version() as u32) >> (18 as u32)) as i32) & (127 as i32))) as i32;
        Ok(self.minor.borrow())
    }
    pub fn month(
        &self
    ) -> KResult<Ref<'_, i32>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_month.get() {
            return Ok(self.month.borrow());
        }
        self.f_month.set(true);
        *self.month.borrow_mut() = (((*self.version() as u32) & (15 as u32))) as i32;
        Ok(self.month.borrow())
    }
    pub fn patch(
        &self
    ) -> KResult<Ref<'_, i32>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_patch.get() {
            return Ok(self.patch.borrow());
        }
        self.f_patch.set(true);
        *self.patch.borrow_mut() = (((((*self.version() as u32) >> (11 as u32)) as i32) & (127 as i32))) as i32;
        Ok(self.patch.borrow())
    }
    pub fn year(
        &self
    ) -> KResult<Ref<'_, i32>> {
        let _io = self._io.borrow();
        let _rrc = self._root.get_value().borrow().upgrade();
        let _prc = self._parent.get_value().borrow().upgrade();
        let _r = _rrc.as_ref().unwrap();
        if self.f_year.get() {
            return Ok(self.year.borrow());
        }
        self.f_year.set(true);
        *self.year.borrow_mut() = (((((((*self.version() as u32) >> (4 as u32)) as i32) & (127 as i32)) as i32) + (2000 as i32))) as i32;
        Ok(self.year.borrow())
    }
}
impl AndroidImg_OsVersion {
    pub fn version(&self) -> Ref<'_, u32> {
        self.version.borrow()
    }
}
impl AndroidImg_OsVersion {
    pub fn _io(&self) -> Ref<'_, BytesReader> {
        self._io.borrow()
    }
}

#[derive(Default, Debug, Clone)]
pub struct AndroidImg_SizeOffset {
    pub _root: SharedType<AndroidImg>,
    pub _parent: SharedType<AndroidImg_BodyV0V1V2>,
    pub _self: SharedType<Self>,
    size: RefCell<u32>,
    offset: RefCell<u64>,
    _io: RefCell<BytesReader>,
}
impl KStruct for AndroidImg_SizeOffset {
    type Root = AndroidImg;
    type Parent = AndroidImg_BodyV0V1V2;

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
        *self_rc.size.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.offset.borrow_mut() = _io.read_u8le()?.into();
        Ok(())
    }
}
impl AndroidImg_SizeOffset {
}
impl AndroidImg_SizeOffset {
    pub fn size(&self) -> Ref<'_, u32> {
        self.size.borrow()
    }
}
impl AndroidImg_SizeOffset {
    pub fn offset(&self) -> Ref<'_, u64> {
        self.offset.borrow()
    }
}
impl AndroidImg_SizeOffset {
    pub fn _io(&self) -> Ref<'_, BytesReader> {
        self._io.borrow()
    }
}
