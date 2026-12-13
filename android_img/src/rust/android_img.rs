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
 * Some images use a variant of the version 0 header. In place of the header
 * version, this variant contains the size (`dt_size`) of a device tree image,
 * which is stored after the other parts. Qualcomm's LK bootloader reads this
 * variant if built without the `OSVERSION_IN_BOOTIMAGE` build option, and
 * tools such as `mkbootimg.py` of LineageOS 22.2 (with `--dt`) write it.
 * 
 * Each part is padded to a whole page. Parsing stops after the padding of the
 * last part that the header declares, so the image can be carved out of a
 * partition dump. Data appended after the image isn't read, for example:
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
            let on =  ((((*self_rc.header_version()? as u32) < (3 as u32))) || (((*self_rc.header_version()? as u32) > (8 as u32)))) ;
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
        let _tmpa = *self.header_version()?;
        if !( ((((_tmpa as u32) <= (4 as u32))) || (((_tmpa as u32) > (8 as u32)))) ) {
            return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::Expr, src_path: "/instances/header_version".to_string() }));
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
    len_kernel: RefCell<u32>,
    kernel_addr: RefCell<u32>,
    len_ramdisk: RefCell<u32>,
    ramdisk_addr: RefCell<u32>,
    len_second: RefCell<u32>,
    second_addr: RefCell<u32>,
    tags_addr: RefCell<u32>,
    page_size: RefCell<u32>,
    header_version: RefCell<u32>,
    os_version: RefCell<OptRc<AndroidImg_OsVersion>>,
    name: RefCell<String>,
    cmdline: RefCell<String>,
    id: RefCell<Vec<u8>>,
    extra_cmdline: RefCell<Vec<u8>>,
    len_recovery_dtbo: RefCell<u32>,
    ofs_recovery_dtbo: RefCell<u64>,
    len_header: RefCell<u32>,
    len_dtb: RefCell<u32>,
    dtb_addr: RefCell<u64>,
    header_padding: RefCell<Vec<u8>>,
    kernel_img: RefCell<OptRc<AndroidImg_PaddedPart>>,
    ramdisk_img: RefCell<OptRc<AndroidImg_PaddedPart>>,
    second_img: RefCell<OptRc<AndroidImg_PaddedPart>>,
    dt_img: RefCell<OptRc<AndroidImg_PaddedPart>>,
    recovery_dtbo_offset_check: RefCell<Vec<u8>>,
    recovery_dtbo_img: RefCell<OptRc<AndroidImg_PaddedPart>>,
    dtb_img: RefCell<OptRc<AndroidImg_PaddedPart>>,
    _io: RefCell<BytesReader>,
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
        *self_rc.len_kernel.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.kernel_addr.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.len_ramdisk.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.ramdisk_addr.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.len_second.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.second_addr.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.tags_addr.borrow_mut() = _io.read_u4le()?.into();
        *self_rc.page_size.borrow_mut() = _io.read_u4le()?.into();
        if !( ((((*self_rc.page_size() as i32) == (2048 as i32))) || (((*self_rc.page_size() as i32) == (4096 as i32))) || (((*self_rc.page_size() as i32) == (8192 as i32))) || (((*self_rc.page_size() as i32) == (16384 as i32))) || (((*self_rc.page_size() as i32) == (32768 as i32))) || (((*self_rc.page_size() as i32) == (65536 as i32))) || (((*self_rc.page_size() as i32) == (131072 as i32)))) ) {
            return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::NotAnyOf, src_path: "/types/body_v0_v1_v2/seq/7".to_string() }));
        }
        *self_rc.header_version.borrow_mut() = _io.read_u4le()?.into();
        let t = Self::read_into::<_, AndroidImg_OsVersion>(&*_io, Some(self_rc._root.clone()), None)?.into();
        *self_rc.os_version.borrow_mut() = t;
        *self_rc.name.borrow_mut() = bytes_to_str(&bytes_terminate(&_io.read_bytes(16 as usize)?.into(), 0, false).into(), "ASCII")?;
        *self_rc.cmdline.borrow_mut() = bytes_to_str(&bytes_terminate(&_io.read_bytes(512 as usize)?.into(), 0, false).into(), "ASCII")?;
        *self_rc.id.borrow_mut() = _io.read_bytes(32 as usize)?.into();
        *self_rc.extra_cmdline.borrow_mut() = bytes_terminate(&_io.read_bytes(1024 as usize)?.into(), 0, false).into();
        if  ((((*self_rc.header_version() as u32) == (1 as u32))) || (((*self_rc.header_version() as u32) == (2 as u32))))  {
            *self_rc.len_recovery_dtbo.borrow_mut() = _io.read_u4le()?.into();
        }
        if  ((((*self_rc.header_version() as u32) == (1 as u32))) || (((*self_rc.header_version() as u32) == (2 as u32))))  {
            *self_rc.ofs_recovery_dtbo.borrow_mut() = _io.read_u8le()?.into();
        }
        if  ((((*self_rc.header_version() as u32) == (1 as u32))) || (((*self_rc.header_version() as u32) == (2 as u32))))  {
            *self_rc.len_header.borrow_mut() = _io.read_u4le()?.into();
        }
        if ((*self_rc.header_version() as u32) == (2 as u32)) {
            *self_rc.len_dtb.borrow_mut() = _io.read_u4le()?.into();
        }
        if ((*self_rc.header_version() as u32) == (2 as u32)) {
            *self_rc.dtb_addr.borrow_mut() = _io.read_u8le()?.into();
        }
        *self_rc.header_padding.borrow_mut() = _io.read_bytes(((*self_rc.page_size() as i32) - (_io.pos() as i32)) as usize)?.into();
        let f = |t : &mut AndroidImg_PaddedPart| Ok(t.set_params((*self_rc.len_kernel()).try_into().map_err(|_| KError::CastError)?, (*self_rc.page_size()).try_into().map_err(|_| KError::CastError)?));
        let t = Self::read_into_with_init::<_, AndroidImg_PaddedPart>(&*_io, Some(self_rc._root.clone()), None, &f)?.into();
        *self_rc.kernel_img.borrow_mut() = t;
        let f = |t : &mut AndroidImg_PaddedPart| Ok(t.set_params((*self_rc.len_ramdisk()).try_into().map_err(|_| KError::CastError)?, (*self_rc.page_size()).try_into().map_err(|_| KError::CastError)?));
        let t = Self::read_into_with_init::<_, AndroidImg_PaddedPart>(&*_io, Some(self_rc._root.clone()), None, &f)?.into();
        *self_rc.ramdisk_img.borrow_mut() = t;
        let f = |t : &mut AndroidImg_PaddedPart| Ok(t.set_params((*self_rc.len_second()).try_into().map_err(|_| KError::CastError)?, (*self_rc.page_size()).try_into().map_err(|_| KError::CastError)?));
        let t = Self::read_into_with_init::<_, AndroidImg_PaddedPart>(&*_io, Some(self_rc._root.clone()), None, &f)?.into();
        *self_rc.second_img.borrow_mut() = t;
        if ((*self_rc.header_version() as u32) > (8 as u32)) {
            let f = |t : &mut AndroidImg_PaddedPart| Ok(t.set_params((*self_rc.header_version()).try_into().map_err(|_| KError::CastError)?, (*self_rc.page_size()).try_into().map_err(|_| KError::CastError)?));
            let t = Self::read_into_with_init::<_, AndroidImg_PaddedPart>(&*_io, Some(self_rc._root.clone()), None, &f)?.into();
            *self_rc.dt_img.borrow_mut() = t;
        }
        if  (( ((((*self_rc.header_version() as u32) == (1 as u32))) || (((*self_rc.header_version() as u32) == (2 as u32)))) ) && (((*self_rc.len_recovery_dtbo() as u32) != (0 as u32))))  {
            *self_rc.recovery_dtbo_offset_check.borrow_mut() = _io.read_bytes(0 as usize)?.into();
            let _tmpa = *self_rc.recovery_dtbo_offset_check();
            if !(((_io.pos() as i32) == (*self_rc.ofs_recovery_dtbo() as i32))) {
                return Err(KError::ValidationFailed(ValidationFailedError { kind: ValidationKind::Expr, src_path: "/types/body_v0_v1_v2/seq/24".to_string() }));
            }
        }
        if  ((((*self_rc.header_version() as u32) == (1 as u32))) || (((*self_rc.header_version() as u32) == (2 as u32))))  {
            let f = |t : &mut AndroidImg_PaddedPart| Ok(t.set_params((*self_rc.len_recovery_dtbo()).try_into().map_err(|_| KError::CastError)?, (*self_rc.page_size()).try_into().map_err(|_| KError::CastError)?));
            let t = Self::read_into_with_init::<_, AndroidImg_PaddedPart>(&*_io, Some(self_rc._root.clone()), None, &f)?.into();
            *self_rc.recovery_dtbo_img.borrow_mut() = t;
        }
        if ((*self_rc.header_version() as u32) == (2 as u32)) {
            let f = |t : &mut AndroidImg_PaddedPart| Ok(t.set_params((*self_rc.len_dtb()).try_into().map_err(|_| KError::CastError)?, (*self_rc.page_size()).try_into().map_err(|_| KError::CastError)?));
            let t = Self::read_into_with_init::<_, AndroidImg_PaddedPart>(&*_io, Some(self_rc._root.clone()), None, &f)?.into();
            *self_rc.dtb_img.borrow_mut() = t;
        }
        Ok(())
    }
}
impl AndroidImg_BodyV0V1V2 {
}
impl AndroidImg_BodyV0V1V2 {
    pub fn len_kernel(&self) -> Ref<'_, u32> {
        self.len_kernel.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn kernel_addr(&self) -> Ref<'_, u32> {
        self.kernel_addr.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn len_ramdisk(&self) -> Ref<'_, u32> {
        self.len_ramdisk.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn ramdisk_addr(&self) -> Ref<'_, u32> {
        self.ramdisk_addr.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn len_second(&self) -> Ref<'_, u32> {
        self.len_second.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn second_addr(&self) -> Ref<'_, u32> {
        self.second_addr.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn tags_addr(&self) -> Ref<'_, u32> {
        self.tags_addr.borrow()
    }
}

/**
 * The header and each part start at a multiple of the page size, as
 * the [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#69)
 * says ("all entities are page_size aligned in flash").
 */
impl AndroidImg_BodyV0V1V2 {
    pub fn page_size(&self) -> Ref<'_, u32> {
        self.page_size.borrow()
    }
}

/**
 * Header version (0, 1 or 2). In the variant with a device tree image
 * (`dt_img`), this field contains the size of that image (`dt_size`)
 * instead. This Kaitai Struct implementation takes values above 8 as
 * such a size.
 */
impl AndroidImg_BodyV0V1V2 {
    pub fn header_version(&self) -> Ref<'_, u32> {
        self.header_version.borrow()
    }
}

/**
 * OS version (`major`.`minor`.`patch`) and security patch level
 * (`year`-`month`), packed into 32 bits as the
 * [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#99)
 * describes.
 * 
 * `os_version` is zero if `mkbootimg.py` is given neither an OS
 * version nor a patch level (both
 * [default to 0](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#528)).
 */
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

/**
 * AOSP's `mkbootimg.py`
 * [stores a SHA-1 hash](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#229)
 * of all parts and their sizes in this field. The hash is padded with
 * zeros to 32 bytes.
 * 
 * Other tools may store something else. The
 * [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#121)
 * lists "timestamp / checksum / sha1 / etc", and osm0sis's `mkbootimg`
 * can store a
 * [SHA-256 hash](https://github.com/osm0sis/mkbootimg/blob/2375c167cbcb10d1ea2c357b7f0a90625462f9be/mkbootimg.c#L150)
 * instead.
 */
impl AndroidImg_BodyV0V1V2 {
    pub fn id(&self) -> Ref<'_, Vec<u8>> {
        self.id.borrow()
    }
}

/**
 * Continuation of `cmdline`. Only the bytes before the first null byte
 * are kept, or all 1024 bytes if there is none.
 * 
 * It's read as bytes and not as text because some images have
 * non-ASCII bytes in this field. For example, TWRP images for the
 * recovery partition of the Barnes & Noble Nook Tablet, such as
 * [`twrp-3.0.0-0-acclaim.img`](https://dl.twrp.me/acclaim/twrp-3.0.0-0-acclaim.img.html)
 * ([archived image](https://web.archive.org/web/20261210185130/https://dl.twrp.me/acclaim/twrp-3.0.0-0-acclaim.img)),
 * have 1024 `FF` bytes in this field. The field was
 * [added in 2013](https://android.googlesource.com/platform/system/core/+/d35ce3563b4d86702cec4c8f7031fb8a1c55cac2%5E%21/);
 * before that, these bytes were part of the padding after the header.
 */
impl AndroidImg_BodyV0V1V2 {
    pub fn extra_cmdline(&self) -> Ref<'_, Vec<u8>> {
        self.extra_cmdline.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn len_recovery_dtbo(&self) -> Ref<'_, u32> {
        self.len_recovery_dtbo.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn ofs_recovery_dtbo(&self) -> Ref<'_, u64> {
        self.ofs_recovery_dtbo.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn len_header(&self) -> Ref<'_, u32> {
        self.len_header.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn len_dtb(&self) -> Ref<'_, u32> {
        self.len_dtb.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn dtb_addr(&self) -> Ref<'_, u64> {
        self.dtb_addr.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn header_padding(&self) -> Ref<'_, Vec<u8>> {
        self.header_padding.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn kernel_img(&self) -> Ref<'_, OptRc<AndroidImg_PaddedPart>> {
        self.kernel_img.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn ramdisk_img(&self) -> Ref<'_, OptRc<AndroidImg_PaddedPart>> {
        self.ramdisk_img.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn second_img(&self) -> Ref<'_, OptRc<AndroidImg_PaddedPart>> {
        self.second_img.borrow()
    }
}

/**
 * Device tree image, e.g. a Qualcomm
 * [`QCDT`](https://git.codelinaro.org/clo/la/kernel/lk/-/blob/2fc1e3d6a9a4b89faabbd763e4a662965789f951/platform/msm_shared/include/dev_tree.h#L37)
 * or a Samsung [`DTBH`](https://github.com/LineageOS/android_hardware_samsung/blob/66790eac14548304f400261bdd4fa9659b141a9c/dtbhtool/dtbimg.c#L285)
 * table. For example, the TWRP image
 * [`twrp-3.0.0-0-hima.img`](https://dl.twrp.me/hima/twrp-3.0.0-0-hima.img.html)
 * ([archived image](https://web.archive.org/web/20261211152406/https://dl.twrp.me/hima/twrp-3.0.0-0-hima.img))
 * for the HTC One M9 has a `QCDT` table.
 * 
 * Images with this field use a variant of the version 0 header, which
 * has the size of the device tree image (`dt_size`) in place of
 * `header_version`. Qualcomm's LK bootloader
 * [declares `dt_size`](https://git.codelinaro.org/clo/la/kernel/lk/-/blob/2fc1e3d6a9a4b89faabbd763e4a662965789f951/app/aboot/bootimg.h#L60-66)
 * when built without `OSVERSION_IN_BOOTIMAGE`, and it
 * [reads the device tree image right after the second stage](https://git.codelinaro.org/clo/la/kernel/lk/-/blob/2fc1e3d6a9a4b89faabbd763e4a662965789f951/app/aboot/aboot.c#L2038).
 * [`mkbootimg.py --dt`](https://github.com/LineageOS/android_system_tools_mkbootimg/blob/68697756a3ad6a2f123534b21ad55b9d4a97f0b5/mkbootimg.py#L222)
 * of LineageOS 22.2 and osm0sis's
 * [`mkbootimg --dt`](https://github.com/osm0sis/mkbootimg/blob/2375c167cbcb10d1ea2c357b7f0a90625462f9be/mkbootimg.c#L446)
 * write this variant.
 */
impl AndroidImg_BodyV0V1V2 {
    pub fn dt_img(&self) -> Ref<'_, OptRc<AndroidImg_PaddedPart>> {
        self.dt_img.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn recovery_dtbo_offset_check(&self) -> Ref<'_, Vec<u8>> {
        self.recovery_dtbo_offset_check.borrow()
    }
}

/**
 * Recovery DTBO or ACPIO image: a device tree or ACPI overlay image.
 * Recovery images of non-A/B devices need it, as the
 * [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#157)
 * says. When such a device boots into recovery, the bootloader
 * [can load this overlay](https://source.android.com/docs/core/architecture/bootloader/recovery-images).
 */
impl AndroidImg_BodyV0V1V2 {
    pub fn recovery_dtbo_img(&self) -> Ref<'_, OptRc<AndroidImg_PaddedPart>> {
        self.recovery_dtbo_img.borrow()
    }
}
impl AndroidImg_BodyV0V1V2 {
    pub fn dtb_img(&self) -> Ref<'_, OptRc<AndroidImg_PaddedPart>> {
        self.dtb_img.borrow()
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
    kernel_img: RefCell<OptRc<AndroidImg_PaddedPart>>,
    ramdisk_img: RefCell<OptRc<AndroidImg_PaddedPart>>,
    boot_signature: RefCell<OptRc<AndroidImg_PaddedPart>>,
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
        let f = |t : &mut AndroidImg_PaddedPart| Ok(t.set_params((*self_rc.header().len_kernel()).try_into().map_err(|_| KError::CastError)?, (4096).try_into().map_err(|_| KError::CastError)?));
        let t = Self::read_into_with_init::<_, AndroidImg_PaddedPart>(&*_io, Some(self_rc._root.clone()), None, &f)?.into();
        *self_rc.kernel_img.borrow_mut() = t;
        let f = |t : &mut AndroidImg_PaddedPart| Ok(t.set_params((*self_rc.header().len_ramdisk()).try_into().map_err(|_| KError::CastError)?, (4096).try_into().map_err(|_| KError::CastError)?));
        let t = Self::read_into_with_init::<_, AndroidImg_PaddedPart>(&*_io, Some(self_rc._root.clone()), None, &f)?.into();
        *self_rc.ramdisk_img.borrow_mut() = t;
        if ((*self_rc.header().header_version() as u32) > (3 as u32)) {
            let f = |t : &mut AndroidImg_PaddedPart| Ok(t.set_params((*self_rc.header().len_signature()).try_into().map_err(|_| KError::CastError)?, (4096).try_into().map_err(|_| KError::CastError)?));
            let t = Self::read_into_with_init::<_, AndroidImg_PaddedPart>(&*_io, Some(self_rc._root.clone()), None, &f)?.into();
            *self_rc.boot_signature.borrow_mut() = t;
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
    pub fn kernel_img(&self) -> Ref<'_, OptRc<AndroidImg_PaddedPart>> {
        self.kernel_img.borrow()
    }
}
impl AndroidImg_BodyV3V4 {
    pub fn ramdisk_img(&self) -> Ref<'_, OptRc<AndroidImg_PaddedPart>> {
        self.ramdisk_img.borrow()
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
    pub fn boot_signature(&self) -> Ref<'_, OptRc<AndroidImg_PaddedPart>> {
        self.boot_signature.borrow()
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
pub struct AndroidImg_PaddedPart {
    pub _root: SharedType<AndroidImg>,
    pub _parent: SharedType<KStructUnit>,
    pub _self: SharedType<Self>,
    len_data: RefCell<u32>,
    page_size: RefCell<u32>,
    data: RefCell<Vec<u8>>,
    padding: RefCell<Vec<u8>>,
    _io: RefCell<BytesReader>,
}
impl KStruct for AndroidImg_PaddedPart {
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
        *self_rc.data.borrow_mut() = _io.read_bytes(*self_rc.len_data() as usize)?.into();
        *self_rc.padding.borrow_mut() = _io.read_bytes(((((*self_rc.page_size() as i32) - (((*self_rc.len_data() as u32) % (*self_rc.page_size() as u32)) as i32)) as i32) % (*self_rc.page_size() as i32)) as usize)?.into();
        Ok(())
    }
}
impl AndroidImg_PaddedPart {
    pub fn len_data(&self) -> Ref<'_, u32> {
        self.len_data.borrow()
    }
}
impl AndroidImg_PaddedPart {
    pub fn page_size(&self) -> Ref<'_, u32> {
        self.page_size.borrow()
    }
}
impl AndroidImg_PaddedPart {
    pub fn set_params(&mut self, len_data: u32, page_size: u32) {
        *self.len_data.borrow_mut() = len_data;
        *self.page_size.borrow_mut() = page_size;
    }
}
impl AndroidImg_PaddedPart {
}
impl AndroidImg_PaddedPart {
    pub fn data(&self) -> Ref<'_, Vec<u8>> {
        self.data.borrow()
    }
}
impl AndroidImg_PaddedPart {
    pub fn padding(&self) -> Ref<'_, Vec<u8>> {
        self.padding.borrow()
    }
}
impl AndroidImg_PaddedPart {
    pub fn _io(&self) -> Ref<'_, BytesReader> {
        self._io.borrow()
    }
}
