import kaitai_struct_nim_runtime
import options

type
  AndroidImg* = ref object of KaitaiStruct
    `magic`*: seq[byte]
    `body`*: KaitaiStruct
    `parent`*: KaitaiStruct
    `headerVersionInst`: uint32
    `headerVersionInstFlag`: bool
  AndroidImg_BodyV0V1V2* = ref object of KaitaiStruct
    `kernel`*: AndroidImg_Load
    `ramdisk`*: AndroidImg_Load
    `second`*: AndroidImg_Load
    `tagsLoad`*: uint32
    `pageSize`*: uint32
    `headerVersion`*: uint32
    `osVersion`*: AndroidImg_OsVersion
    `name`*: string
    `cmdline`*: string
    `sha`*: seq[byte]
    `extraCmdline`*: string
    `recoveryDtbo`*: AndroidImg_SizeOffset
    `bootHeaderSize`*: uint32
    `dtb`*: AndroidImg_LoadLong
    `parent`*: AndroidImg
    `baseInst`: int
    `baseInstFlag`: bool
    `dtbImgInst`: seq[byte]
    `dtbImgInstFlag`: bool
    `dtbOffsetInst`: int
    `dtbOffsetInstFlag`: bool
    `kernelImgInst`: seq[byte]
    `kernelImgInstFlag`: bool
    `kernelOffsetInst`: int
    `kernelOffsetInstFlag`: bool
    `ramdiskImgInst`: seq[byte]
    `ramdiskImgInstFlag`: bool
    `ramdiskOffsetInst`: int
    `ramdiskOffsetInstFlag`: bool
    `recoveryDtboImgInst`: seq[byte]
    `recoveryDtboImgInstFlag`: bool
    `secondImgInst`: seq[byte]
    `secondImgInstFlag`: bool
    `secondOffsetInst`: int
    `secondOffsetInstFlag`: bool
    `tagsOffsetInst`: int
    `tagsOffsetInstFlag`: bool
  AndroidImg_BodyV3V4* = ref object of KaitaiStruct
    `header`*: AndroidImg_HeaderV3V4
    `kernelImg`*: seq[byte]
    `kernelPadding`*: seq[byte]
    `ramdiskImg`*: seq[byte]
    `ramdiskPadding`*: seq[byte]
    `bootSignature`*: seq[byte]
    `bootSignaturePadding`*: seq[byte]
    `parent`*: AndroidImg
    `rawHeader`*: seq[byte]
  AndroidImg_HeaderV3V4* = ref object of KaitaiStruct
    `lenKernel`*: uint32
    `lenRamdisk`*: uint32
    `osVersion`*: AndroidImg_OsVersion
    `lenHeader`*: uint32
    `reserved`*: seq[byte]
    `headerVersion`*: uint32
    `cmdline`*: string
    `lenSignature`*: uint32
    `parent`*: AndroidImg_BodyV3V4
  AndroidImg_Load* = ref object of KaitaiStruct
    `size`*: uint32
    `addr`*: uint32
    `parent`*: AndroidImg_BodyV0V1V2
  AndroidImg_LoadLong* = ref object of KaitaiStruct
    `size`*: uint32
    `addr`*: uint64
    `parent`*: AndroidImg_BodyV0V1V2
  AndroidImg_OsVersion* = ref object of KaitaiStruct
    `version`*: uint32
    `parent`*: KaitaiStruct
    `majorInst`: int
    `majorInstFlag`: bool
    `minorInst`: int
    `minorInstFlag`: bool
    `monthInst`: int
    `monthInstFlag`: bool
    `patchInst`: int
    `patchInstFlag`: bool
    `yearInst`: int
    `yearInstFlag`: bool
  AndroidImg_SizeOffset* = ref object of KaitaiStruct
    `size`*: uint32
    `offset`*: uint64
    `parent`*: AndroidImg_BodyV0V1V2

proc read*(_: typedesc[AndroidImg], io: KaitaiStream, root: KaitaiStruct, parent: KaitaiStruct): AndroidImg
proc read*(_: typedesc[AndroidImg_BodyV0V1V2], io: KaitaiStream, root: KaitaiStruct, parent: AndroidImg): AndroidImg_BodyV0V1V2
proc read*(_: typedesc[AndroidImg_BodyV3V4], io: KaitaiStream, root: KaitaiStruct, parent: AndroidImg): AndroidImg_BodyV3V4
proc read*(_: typedesc[AndroidImg_HeaderV3V4], io: KaitaiStream, root: KaitaiStruct, parent: AndroidImg_BodyV3V4): AndroidImg_HeaderV3V4
proc read*(_: typedesc[AndroidImg_Load], io: KaitaiStream, root: KaitaiStruct, parent: AndroidImg_BodyV0V1V2): AndroidImg_Load
proc read*(_: typedesc[AndroidImg_LoadLong], io: KaitaiStream, root: KaitaiStruct, parent: AndroidImg_BodyV0V1V2): AndroidImg_LoadLong
proc read*(_: typedesc[AndroidImg_OsVersion], io: KaitaiStream, root: KaitaiStruct, parent: KaitaiStruct): AndroidImg_OsVersion
proc read*(_: typedesc[AndroidImg_SizeOffset], io: KaitaiStream, root: KaitaiStruct, parent: AndroidImg_BodyV0V1V2): AndroidImg_SizeOffset

proc headerVersion*(this: AndroidImg): uint32
proc base*(this: AndroidImg_BodyV0V1V2): int
proc dtbImg*(this: AndroidImg_BodyV0V1V2): seq[byte]
proc dtbOffset*(this: AndroidImg_BodyV0V1V2): int
proc kernelImg*(this: AndroidImg_BodyV0V1V2): seq[byte]
proc kernelOffset*(this: AndroidImg_BodyV0V1V2): int
proc ramdiskImg*(this: AndroidImg_BodyV0V1V2): seq[byte]
proc ramdiskOffset*(this: AndroidImg_BodyV0V1V2): int
proc recoveryDtboImg*(this: AndroidImg_BodyV0V1V2): seq[byte]
proc secondImg*(this: AndroidImg_BodyV0V1V2): seq[byte]
proc secondOffset*(this: AndroidImg_BodyV0V1V2): int
proc tagsOffset*(this: AndroidImg_BodyV0V1V2): int
proc major*(this: AndroidImg_OsVersion): int
proc minor*(this: AndroidImg_OsVersion): int
proc month*(this: AndroidImg_OsVersion): int
proc patch*(this: AndroidImg_OsVersion): int
proc year*(this: AndroidImg_OsVersion): int


##[
An **Android boot image** contains the kernel and the ramdisk that the
bootloader of an Android device loads, together with a header that describes
them. Recovery images have the same format, and so do
[`init_boot` images](https://source.android.com/docs/core/architecture/partitions/generic-boot),
which devices launching with Android 13 or later use for the ramdisk.

Header versions 0 to 2 have a configurable page size and optional parts, such
as a second-stage bootloader or a device tree blob. Versions 3 and 4 use
4096-byte pages and drop these optional parts. The device tree blob moved to a
separate vendor boot image, which this Kaitai Struct implementation doesn't
parse. Version 4 can declare a boot signature in the header.

For versions 3 and 4, parsing ends where the parts declared in the header end,
so the image can be carved out of a partition dump. Data appended after
these parts isn't read, for example:

* the 16 KiB boot signature that Generic Kernel Image (GKI) certification
  [appends](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/gki/certify_bootimg.py#79)
  without declaring it in the header
* the footer that Android Verified Boot (AVB) adds at the end of the
  partition

@see <a href="https://source.android.com/docs/core/architecture/bootloader/boot-image-header">Source</a>
@see <a href="https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h">Git tag "android-17.0.0_r2"</a>
]##
proc read*(_: typedesc[AndroidImg], io: KaitaiStream, root: KaitaiStruct, parent: KaitaiStruct): AndroidImg =
  template this: untyped = result
  this = new(AndroidImg)
  let root = if root == nil: cast[AndroidImg](this) else: cast[AndroidImg](root)
  this.io = io
  this.root = root
  this.parent = parent

  let magicExpr = this.io.readBytes(int(8))
  this.magic = magicExpr
  block:
    let on = this.headerVersion < 3
    if on == true:
      let bodyExpr = AndroidImg_BodyV0V1V2.read(this.io, this.root, this)
      this.body = bodyExpr
    else:
      let bodyExpr = AndroidImg_BodyV3V4.read(this.io, this.root, this)
      this.body = bodyExpr

proc headerVersion(this: AndroidImg): uint32 = 
  if this.headerVersionInstFlag:
    return this.headerVersionInst
  let pos = this.io.pos()
  this.io.seek(int(40))
  let headerVersionInstExpr = this.io.readU4le()
  this.headerVersionInst = headerVersionInstExpr
  this.io.seek(pos)
  this.headerVersionInstFlag = true
  return this.headerVersionInst

proc fromFile*(_: typedesc[AndroidImg], filename: string): AndroidImg =
  AndroidImg.read(newKaitaiFileStream(filename), nil, nil)

proc read*(_: typedesc[AndroidImg_BodyV0V1V2], io: KaitaiStream, root: KaitaiStruct, parent: AndroidImg): AndroidImg_BodyV0V1V2 =
  template this: untyped = result
  this = new(AndroidImg_BodyV0V1V2)
  let root = if root == nil: cast[AndroidImg](this) else: cast[AndroidImg](root)
  this.io = io
  this.root = root
  this.parent = parent

  let kernelExpr = AndroidImg_Load.read(this.io, this.root, this)
  this.kernel = kernelExpr
  let ramdiskExpr = AndroidImg_Load.read(this.io, this.root, this)
  this.ramdisk = ramdiskExpr
  let secondExpr = AndroidImg_Load.read(this.io, this.root, this)
  this.second = secondExpr
  let tagsLoadExpr = this.io.readU4le()
  this.tagsLoad = tagsLoadExpr
  let pageSizeExpr = this.io.readU4le()
  this.pageSize = pageSizeExpr
  let headerVersionExpr = this.io.readU4le()
  this.headerVersion = headerVersionExpr
  let osVersionExpr = AndroidImg_OsVersion.read(this.io, this.root, this)
  this.osVersion = osVersionExpr
  let nameExpr = encode(this.io.readBytes(int(16)).bytesTerminate(0, false), "ASCII")
  this.name = nameExpr
  let cmdlineExpr = encode(this.io.readBytes(int(512)).bytesTerminate(0, false), "ASCII")
  this.cmdline = cmdlineExpr
  let shaExpr = this.io.readBytes(int(32))
  this.sha = shaExpr
  let extraCmdlineExpr = encode(this.io.readBytes(int(1024)).bytesTerminate(0, false), "ASCII")
  this.extraCmdline = extraCmdlineExpr
  if this.headerVersion > 0:
    let recoveryDtboExpr = AndroidImg_SizeOffset.read(this.io, this.root, this)
    this.recoveryDtbo = recoveryDtboExpr
  if this.headerVersion > 0:
    let bootHeaderSizeExpr = this.io.readU4le()
    this.bootHeaderSize = bootHeaderSizeExpr
  if this.headerVersion > 1:
    let dtbExpr = AndroidImg_LoadLong.read(this.io, this.root, this)
    this.dtb = dtbExpr

proc base(this: AndroidImg_BodyV0V1V2): int = 

  ##[
  base loading address
  ]##
  if this.baseInstFlag:
    return this.baseInst
  let baseInstExpr = int(this.kernel.addr - 32768)
  this.baseInst = baseInstExpr
  this.baseInstFlag = true
  return this.baseInst

proc dtbImg(this: AndroidImg_BodyV0V1V2): seq[byte] = 
  if this.dtbImgInstFlag:
    return this.dtbImgInst
  if  ((this.headerVersion > 1) and (this.dtb.size > 0)) :
    let pos = this.io.pos()
    this.io.seek(int((((((((this.pageSize + this.kernel.size) + this.ramdisk.size) + this.second.size) + this.recoveryDtbo.size) + this.pageSize) - 1) div this.pageSize) * this.pageSize))
    let dtbImgInstExpr = this.io.readBytes(int(this.dtb.size))
    this.dtbImgInst = dtbImgInstExpr
    this.io.seek(pos)
  this.dtbImgInstFlag = true
  return this.dtbImgInst

proc dtbOffset(this: AndroidImg_BodyV0V1V2): int = 

  ##[
  dtb offset from base
  ]##
  if this.dtbOffsetInstFlag:
    return this.dtbOffsetInst
  if this.headerVersion > 1:
    let dtbOffsetInstExpr = int((if this.dtb.addr > 0: this.dtb.addr - this.base else: 0))
    this.dtbOffsetInst = dtbOffsetInstExpr
  this.dtbOffsetInstFlag = true
  return this.dtbOffsetInst

proc kernelImg(this: AndroidImg_BodyV0V1V2): seq[byte] = 
  if this.kernelImgInstFlag:
    return this.kernelImgInst
  let pos = this.io.pos()
  this.io.seek(int(this.pageSize))
  let kernelImgInstExpr = this.io.readBytes(int(this.kernel.size))
  this.kernelImgInst = kernelImgInstExpr
  this.io.seek(pos)
  this.kernelImgInstFlag = true
  return this.kernelImgInst

proc kernelOffset(this: AndroidImg_BodyV0V1V2): int = 

  ##[
  kernel offset from base
  ]##
  if this.kernelOffsetInstFlag:
    return this.kernelOffsetInst
  let kernelOffsetInstExpr = int(this.kernel.addr - this.base)
  this.kernelOffsetInst = kernelOffsetInstExpr
  this.kernelOffsetInstFlag = true
  return this.kernelOffsetInst

proc ramdiskImg(this: AndroidImg_BodyV0V1V2): seq[byte] = 
  if this.ramdiskImgInstFlag:
    return this.ramdiskImgInst
  if this.ramdisk.size > 0:
    let pos = this.io.pos()
    this.io.seek(int(((((this.pageSize + this.kernel.size) + this.pageSize) - 1) div this.pageSize) * this.pageSize))
    let ramdiskImgInstExpr = this.io.readBytes(int(this.ramdisk.size))
    this.ramdiskImgInst = ramdiskImgInstExpr
    this.io.seek(pos)
  this.ramdiskImgInstFlag = true
  return this.ramdiskImgInst

proc ramdiskOffset(this: AndroidImg_BodyV0V1V2): int = 

  ##[
  ramdisk offset from base
  ]##
  if this.ramdiskOffsetInstFlag:
    return this.ramdiskOffsetInst
  let ramdiskOffsetInstExpr = int((if this.ramdisk.addr > 0: this.ramdisk.addr - this.base else: 0))
  this.ramdiskOffsetInst = ramdiskOffsetInstExpr
  this.ramdiskOffsetInstFlag = true
  return this.ramdiskOffsetInst

proc recoveryDtboImg(this: AndroidImg_BodyV0V1V2): seq[byte] = 
  if this.recoveryDtboImgInstFlag:
    return this.recoveryDtboImgInst
  if  ((this.headerVersion > 0) and (this.recoveryDtbo.size > 0)) :
    let pos = this.io.pos()
    this.io.seek(int(this.recoveryDtbo.offset))
    let recoveryDtboImgInstExpr = this.io.readBytes(int(this.recoveryDtbo.size))
    this.recoveryDtboImgInst = recoveryDtboImgInstExpr
    this.io.seek(pos)
  this.recoveryDtboImgInstFlag = true
  return this.recoveryDtboImgInst

proc secondImg(this: AndroidImg_BodyV0V1V2): seq[byte] = 
  if this.secondImgInstFlag:
    return this.secondImgInst
  if this.second.size > 0:
    let pos = this.io.pos()
    this.io.seek(int((((((this.pageSize + this.kernel.size) + this.ramdisk.size) + this.pageSize) - 1) div this.pageSize) * this.pageSize))
    let secondImgInstExpr = this.io.readBytes(int(this.second.size))
    this.secondImgInst = secondImgInstExpr
    this.io.seek(pos)
  this.secondImgInstFlag = true
  return this.secondImgInst

proc secondOffset(this: AndroidImg_BodyV0V1V2): int = 

  ##[
  2nd bootloader offset from base
  ]##
  if this.secondOffsetInstFlag:
    return this.secondOffsetInst
  let secondOffsetInstExpr = int((if this.second.addr > 0: this.second.addr - this.base else: 0))
  this.secondOffsetInst = secondOffsetInstExpr
  this.secondOffsetInstFlag = true
  return this.secondOffsetInst

proc tagsOffset(this: AndroidImg_BodyV0V1V2): int = 

  ##[
  tags offset from base
  ]##
  if this.tagsOffsetInstFlag:
    return this.tagsOffsetInst
  let tagsOffsetInstExpr = int(this.tagsLoad - this.base)
  this.tagsOffsetInst = tagsOffsetInstExpr
  this.tagsOffsetInstFlag = true
  return this.tagsOffsetInst

proc fromFile*(_: typedesc[AndroidImg_BodyV0V1V2], filename: string): AndroidImg_BodyV0V1V2 =
  AndroidImg_BodyV0V1V2.read(newKaitaiFileStream(filename), nil, nil)


##[
@see <a href="https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#218">Git tag "android-17.0.0_r2"</a>
@see <a href="https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#324">Git tag "android-17.0.0_r2"</a>
]##
proc read*(_: typedesc[AndroidImg_BodyV3V4], io: KaitaiStream, root: KaitaiStruct, parent: AndroidImg): AndroidImg_BodyV3V4 =
  template this: untyped = result
  this = new(AndroidImg_BodyV3V4)
  let root = if root == nil: cast[AndroidImg](this) else: cast[AndroidImg](root)
  this.io = io
  this.root = root
  this.parent = parent

  let rawHeaderExpr = this.io.readBytes(int(4096 - 8))
  this.rawHeader = rawHeaderExpr
  let rawHeaderIo = newKaitaiStream(rawHeaderExpr)
  let headerExpr = AndroidImg_HeaderV3V4.read(rawHeaderIo, this.root, this)
  this.header = headerExpr
  let kernelImgExpr = this.io.readBytes(int(this.header.lenKernel))
  this.kernelImg = kernelImgExpr
  let kernelPaddingExpr = this.io.readBytes(int((4096 - this.header.lenKernel %%% 4096) %%% 4096))
  this.kernelPadding = kernelPaddingExpr
  let ramdiskImgExpr = this.io.readBytes(int(this.header.lenRamdisk))
  this.ramdiskImg = ramdiskImgExpr
  let ramdiskPaddingExpr = this.io.readBytes(int((4096 - this.header.lenRamdisk %%% 4096) %%% 4096))
  this.ramdiskPadding = ramdiskPaddingExpr

  ##[
  Boot signature declared in the header.

In GKI boot images signed with the
[deprecated `--gki_signing_*` options](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#552)
of `mkbootimg.py`, the boot signature is an AVB vbmeta image that
[certifies](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#597)
the header, the kernel and the ramdisk.

The header is written and certified before the signature exists, so
`mkbootimg.py` declares a
[fixed size of 4096 bytes](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#138)
and [fills the rest of the signature with zeros](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#609).

`mkbootimg.py` from Android 12 declares these 4096 bytes in
[every version 4 image](https://android.googlesource.com/platform/system/tools/mkbootimg/+/865de6aa00d3e8523e832747921fb86f387e1954/mkbootimg.py#129)
and [writes only zeros](https://android.googlesource.com/platform/system/tools/mkbootimg/+/865de6aa00d3e8523e832747921fb86f387e1954/mkbootimg.py#580)
if no signing key is given, e.g. in TWRP recovery images. Since
Android 13, `mkbootimg.py`
[declares no boot signature](https://android.googlesource.com/platform/system/tools/mkbootimg/+/6cb944b82c819b691bc21d8228e155f1db07a446/mkbootimg.py#136)
in unsigned images.

  ]##
  if this.header.headerVersion > 3:
    let bootSignatureExpr = this.io.readBytes(int(this.header.lenSignature))
    this.bootSignature = bootSignatureExpr
  if this.header.headerVersion > 3:
    let bootSignaturePaddingExpr = this.io.readBytes(int((4096 - this.header.lenSignature %%% 4096) %%% 4096))
    this.bootSignaturePadding = bootSignaturePaddingExpr

proc fromFile*(_: typedesc[AndroidImg_BodyV3V4], filename: string): AndroidImg_BodyV3V4 =
  AndroidImg_BodyV3V4.read(newKaitaiFileStream(filename), nil, nil)


##[
@see <a href="https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#263">Git tag "android-17.0.0_r2"</a>
@see <a href="https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#413">Git tag "android-17.0.0_r2"</a>
]##
proc read*(_: typedesc[AndroidImg_HeaderV3V4], io: KaitaiStream, root: KaitaiStruct, parent: AndroidImg_BodyV3V4): AndroidImg_HeaderV3V4 =
  template this: untyped = result
  this = new(AndroidImg_HeaderV3V4)
  let root = if root == nil: cast[AndroidImg](this) else: cast[AndroidImg](root)
  this.io = io
  this.root = root
  this.parent = parent

  let lenKernelExpr = this.io.readU4le()
  this.lenKernel = lenKernelExpr
  let lenRamdiskExpr = this.io.readU4le()
  this.lenRamdisk = lenRamdiskExpr

  ##[
  OS version and security patch level, as in versions 0 to 2.

GKI boot images from Android 13 on set `os_version` to zero, as
[documented](https://source.android.com/docs/core/architecture/kernel/gki-android13-5_10-release-builds#boot-image-os-version-spl)
for GKI releases. Device builds store the OS version and the security
patch level in AVB properties instead.

  ]##
  let osVersionExpr = AndroidImg_OsVersion.read(this.io, this.root, this)
  this.osVersion = osVersionExpr
  let lenHeaderExpr = this.io.readU4le()
  this.lenHeader = lenHeaderExpr
  let reservedExpr = this.io.readBytes(int(16))
  this.reserved = reservedExpr
  let headerVersionExpr = this.io.readU4le()
  this.headerVersion = headerVersionExpr
  let cmdlineExpr = encode(this.io.readBytes(int(1536)).bytesTerminate(0, false), "ASCII")
  this.cmdline = cmdlineExpr
  if this.headerVersion > 3:
    let lenSignatureExpr = this.io.readU4le()
    this.lenSignature = lenSignatureExpr

proc fromFile*(_: typedesc[AndroidImg_HeaderV3V4], filename: string): AndroidImg_HeaderV3V4 =
  AndroidImg_HeaderV3V4.read(newKaitaiFileStream(filename), nil, nil)

proc read*(_: typedesc[AndroidImg_Load], io: KaitaiStream, root: KaitaiStruct, parent: AndroidImg_BodyV0V1V2): AndroidImg_Load =
  template this: untyped = result
  this = new(AndroidImg_Load)
  let root = if root == nil: cast[AndroidImg](this) else: cast[AndroidImg](root)
  this.io = io
  this.root = root
  this.parent = parent

  let sizeExpr = this.io.readU4le()
  this.size = sizeExpr
  let addrExpr = this.io.readU4le()
  this.addr = addrExpr

proc fromFile*(_: typedesc[AndroidImg_Load], filename: string): AndroidImg_Load =
  AndroidImg_Load.read(newKaitaiFileStream(filename), nil, nil)

proc read*(_: typedesc[AndroidImg_LoadLong], io: KaitaiStream, root: KaitaiStruct, parent: AndroidImg_BodyV0V1V2): AndroidImg_LoadLong =
  template this: untyped = result
  this = new(AndroidImg_LoadLong)
  let root = if root == nil: cast[AndroidImg](this) else: cast[AndroidImg](root)
  this.io = io
  this.root = root
  this.parent = parent

  let sizeExpr = this.io.readU4le()
  this.size = sizeExpr
  let addrExpr = this.io.readU8le()
  this.addr = addrExpr

proc fromFile*(_: typedesc[AndroidImg_LoadLong], filename: string): AndroidImg_LoadLong =
  AndroidImg_LoadLong.read(newKaitaiFileStream(filename), nil, nil)

proc read*(_: typedesc[AndroidImg_OsVersion], io: KaitaiStream, root: KaitaiStruct, parent: KaitaiStruct): AndroidImg_OsVersion =
  template this: untyped = result
  this = new(AndroidImg_OsVersion)
  let root = if root == nil: cast[AndroidImg](this) else: cast[AndroidImg](root)
  this.io = io
  this.root = root
  this.parent = parent

  let versionExpr = this.io.readU4le()
  this.version = versionExpr

proc major(this: AndroidImg_OsVersion): int = 
  if this.majorInstFlag:
    return this.majorInst
  let majorInstExpr = int(this.version shr 25 and 127)
  this.majorInst = majorInstExpr
  this.majorInstFlag = true
  return this.majorInst

proc minor(this: AndroidImg_OsVersion): int = 
  if this.minorInstFlag:
    return this.minorInst
  let minorInstExpr = int(this.version shr 18 and 127)
  this.minorInst = minorInstExpr
  this.minorInstFlag = true
  return this.minorInst

proc month(this: AndroidImg_OsVersion): int = 
  if this.monthInstFlag:
    return this.monthInst
  let monthInstExpr = int(this.version and 15)
  this.monthInst = monthInstExpr
  this.monthInstFlag = true
  return this.monthInst

proc patch(this: AndroidImg_OsVersion): int = 
  if this.patchInstFlag:
    return this.patchInst
  let patchInstExpr = int(this.version shr 11 and 127)
  this.patchInst = patchInstExpr
  this.patchInstFlag = true
  return this.patchInst

proc year(this: AndroidImg_OsVersion): int = 
  if this.yearInstFlag:
    return this.yearInst
  let yearInstExpr = int((this.version shr 4 and 127) + 2000)
  this.yearInst = yearInstExpr
  this.yearInstFlag = true
  return this.yearInst

proc fromFile*(_: typedesc[AndroidImg_OsVersion], filename: string): AndroidImg_OsVersion =
  AndroidImg_OsVersion.read(newKaitaiFileStream(filename), nil, nil)

proc read*(_: typedesc[AndroidImg_SizeOffset], io: KaitaiStream, root: KaitaiStruct, parent: AndroidImg_BodyV0V1V2): AndroidImg_SizeOffset =
  template this: untyped = result
  this = new(AndroidImg_SizeOffset)
  let root = if root == nil: cast[AndroidImg](this) else: cast[AndroidImg](root)
  this.io = io
  this.root = root
  this.parent = parent

  let sizeExpr = this.io.readU4le()
  this.size = sizeExpr
  let offsetExpr = this.io.readU8le()
  this.offset = offsetExpr

proc fromFile*(_: typedesc[AndroidImg_SizeOffset], filename: string): AndroidImg_SizeOffset =
  AndroidImg_SizeOffset.read(newKaitaiFileStream(filename), nil, nil)

