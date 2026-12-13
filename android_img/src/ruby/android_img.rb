# This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

require 'kaitai/struct/struct'

unless Gem::Version.new(Kaitai::Struct::VERSION) >= Gem::Version.new('0.11')
  raise "Incompatible Kaitai Struct Ruby API: 0.11 or later is required, but you have #{Kaitai::Struct::VERSION}"
end


##
# An **Android boot image** contains the kernel and the ramdisk that the
# bootloader of an Android device loads, together with a header that describes
# them. Recovery images have the same format, and so do
# [`init_boot` images](https://source.android.com/docs/core/architecture/partitions/generic-boot),
# which devices launching with Android 13 or later use for the ramdisk.
# 
# Header versions 0 to 2 have a configurable page size and optional parts, such
# as a second-stage bootloader or a device tree blob. Versions 3 and 4 use
# 4096-byte pages and drop these optional parts. The device tree blob moved to a
# separate vendor boot image, which this Kaitai Struct implementation doesn't
# parse. Version 4 can declare a boot signature in the header.
# 
# Some images use a variant of the version 0 header. In place of the header
# version, this variant contains the size (`dt_size`) of a device tree image,
# which is stored after the other parts. Qualcomm's LK bootloader reads this
# variant if built without the `OSVERSION_IN_BOOTIMAGE` build option, and
# tools such as `mkbootimg.py` of LineageOS 22.2 (with `--dt`) write it.
# 
# Each part is padded to a whole page. Parsing stops after the padding of the
# last part that the header declares, so the image can be carved out of a
# partition dump. Data appended after the image isn't read, for example:
# 
# * the 16 KiB boot signature that Generic Kernel Image (GKI) certification
#   [appends](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/gki/certify_bootimg.py#79)
#   without declaring it in the header
# * the footer that Android Verified Boot (AVB) adds at the end of the
#   partition
# @see https://source.android.com/docs/core/architecture/bootloader/boot-image-header Source
# @see https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h Git tag "android-17.0.0_r2"
class AndroidImg < Kaitai::Struct::Struct
  def initialize(_io, _parent = nil, _root = nil)
    super(_io, _parent, _root || self)
    _read
  end

  def _read
    @magic = @_io.read_bytes(8)
    raise Kaitai::Struct::ValidationNotEqualError.new([65, 78, 68, 82, 79, 73, 68, 33].pack('C*'), @magic, @_io, "/seq/0") if not @magic == [65, 78, 68, 82, 79, 73, 68, 33].pack('C*')
    case  ((header_version < 3) || (header_version > 8)) 
    when true
      @body = BodyV0V1V2.new(@_io, self, @_root)
    else
      @body = BodyV3V4.new(@_io, self, @_root)
    end
    self
  end
  class BodyV0V1V2 < Kaitai::Struct::Struct
    def initialize(_io, _parent = nil, _root = nil)
      super(_io, _parent, _root)
      _read
    end

    def _read
      @len_kernel = @_io.read_u4le
      @kernel_addr = @_io.read_u4le
      @len_ramdisk = @_io.read_u4le
      @ramdisk_addr = @_io.read_u4le
      @len_second = @_io.read_u4le
      @second_addr = @_io.read_u4le
      @tags_addr = @_io.read_u4le
      @page_size = @_io.read_u4le
      raise Kaitai::Struct::ValidationNotAnyOfError.new(@page_size, @_io, "/types/body_v0_v1_v2/seq/7") if not  ((@page_size == 2048) || (@page_size == 4096) || (@page_size == 8192) || (@page_size == 16384) || (@page_size == 32768) || (@page_size == 65536) || (@page_size == 131072)) 
      @header_version = @_io.read_u4le
      @os_version = OsVersion.new(@_io, self, @_root)
      @name = (Kaitai::Struct::Stream::bytes_terminate(@_io.read_bytes(16), 0, false)).force_encoding("ASCII").encode('UTF-8')
      @cmdline = (Kaitai::Struct::Stream::bytes_terminate(@_io.read_bytes(512), 0, false)).force_encoding("ASCII").encode('UTF-8')
      @id = @_io.read_bytes(32)
      @extra_cmdline = Kaitai::Struct::Stream::bytes_terminate(@_io.read_bytes(1024), 0, false)
      if  ((header_version == 1) || (header_version == 2)) 
        @len_recovery_dtbo = @_io.read_u4le
      end
      if  ((header_version == 1) || (header_version == 2)) 
        @ofs_recovery_dtbo = @_io.read_u8le
      end
      if  ((header_version == 1) || (header_version == 2)) 
        @len_header = @_io.read_u4le
      end
      if header_version == 2
        @len_dtb = @_io.read_u4le
      end
      if header_version == 2
        @dtb_addr = @_io.read_u8le
      end
      @header_padding = @_io.read_bytes(page_size - _io.pos)
      @kernel_img = PaddedPart.new(@_io, self, @_root, len_kernel, page_size)
      @ramdisk_img = PaddedPart.new(@_io, self, @_root, len_ramdisk, page_size)
      @second_img = PaddedPart.new(@_io, self, @_root, len_second, page_size)
      if header_version > 8
        @dt_img = PaddedPart.new(@_io, self, @_root, header_version, page_size)
      end
      if  (( ((header_version == 1) || (header_version == 2)) ) && (len_recovery_dtbo != 0)) 
        @recovery_dtbo_offset_check = @_io.read_bytes(0)
        _ = @recovery_dtbo_offset_check
        raise Kaitai::Struct::ValidationExprError.new(@recovery_dtbo_offset_check, @_io, "/types/body_v0_v1_v2/seq/24") if not _io.pos == ofs_recovery_dtbo
      end
      if  ((header_version == 1) || (header_version == 2)) 
        @recovery_dtbo_img = PaddedPart.new(@_io, self, @_root, len_recovery_dtbo, page_size)
      end
      if header_version == 2
        @dtb_img = PaddedPart.new(@_io, self, @_root, len_dtb, page_size)
      end
      self
    end
    attr_reader :len_kernel
    attr_reader :kernel_addr
    attr_reader :len_ramdisk
    attr_reader :ramdisk_addr
    attr_reader :len_second
    attr_reader :second_addr
    attr_reader :tags_addr

    ##
    # The header and each part start at a multiple of the page size, as
    # the [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#69)
    # says ("all entities are page_size aligned in flash").
    attr_reader :page_size

    ##
    # Header version (0, 1 or 2). In the variant with a device tree image
    # (`dt_img`), this field contains the size of that image (`dt_size`)
    # instead. This Kaitai Struct implementation takes values above 8 as
    # such a size.
    attr_reader :header_version

    ##
    # OS version (`major`.`minor`.`patch`) and security patch level
    # (`year`-`month`), packed into 32 bits as the
    # [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#99)
    # describes.
    # 
    # `os_version` is zero if `mkbootimg.py` is given neither an OS
    # version nor a patch level (both
    # [default to 0](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#528)).
    attr_reader :os_version
    attr_reader :name
    attr_reader :cmdline

    ##
    # AOSP's `mkbootimg.py`
    # [stores a SHA-1 hash](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#229)
    # of all parts and their sizes in this field. The hash is padded with
    # zeros to 32 bytes.
    # 
    # Other tools may store something else. The
    # [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#121)
    # lists "timestamp / checksum / sha1 / etc", and osm0sis's `mkbootimg`
    # can store a
    # [SHA-256 hash](https://github.com/osm0sis/mkbootimg/blob/2375c167cbcb10d1ea2c357b7f0a90625462f9be/mkbootimg.c#L150)
    # instead.
    attr_reader :id

    ##
    # Continuation of `cmdline`. Only the bytes before the first null byte
    # are kept, or all 1024 bytes if there is none.
    # 
    # It's read as bytes and not as text because some images have
    # non-ASCII bytes in this field. For example, TWRP images for the
    # recovery partition of the Barnes & Noble Nook Tablet, such as
    # [`twrp-3.0.0-0-acclaim.img`](https://dl.twrp.me/acclaim/twrp-3.0.0-0-acclaim.img.html)
    # ([archived image](https://web.archive.org/web/20261210185130/https://dl.twrp.me/acclaim/twrp-3.0.0-0-acclaim.img)),
    # have 1024 `FF` bytes in this field. The field was
    # [added in 2013](https://android.googlesource.com/platform/system/core/+/d35ce3563b4d86702cec4c8f7031fb8a1c55cac2%5E%21/);
    # before that, these bytes were part of the padding after the header.
    attr_reader :extra_cmdline
    attr_reader :len_recovery_dtbo
    attr_reader :ofs_recovery_dtbo
    attr_reader :len_header
    attr_reader :len_dtb
    attr_reader :dtb_addr
    attr_reader :header_padding
    attr_reader :kernel_img
    attr_reader :ramdisk_img
    attr_reader :second_img

    ##
    # Device tree image, e.g. a Qualcomm
    # [`QCDT`](https://git.codelinaro.org/clo/la/kernel/lk/-/blob/2fc1e3d6a9a4b89faabbd763e4a662965789f951/platform/msm_shared/include/dev_tree.h#L37)
    # or a Samsung [`DTBH`](https://github.com/LineageOS/android_hardware_samsung/blob/66790eac14548304f400261bdd4fa9659b141a9c/dtbhtool/dtbimg.c#L285)
    # table. For example, the TWRP image
    # [`twrp-3.0.0-0-hima.img`](https://dl.twrp.me/hima/twrp-3.0.0-0-hima.img.html)
    # ([archived image](https://web.archive.org/web/20261211152406/https://dl.twrp.me/hima/twrp-3.0.0-0-hima.img))
    # for the HTC One M9 has a `QCDT` table.
    # 
    # Images with this field use a variant of the version 0 header, which
    # has the size of the device tree image (`dt_size`) in place of
    # `header_version`. Qualcomm's LK bootloader
    # [declares `dt_size`](https://git.codelinaro.org/clo/la/kernel/lk/-/blob/2fc1e3d6a9a4b89faabbd763e4a662965789f951/app/aboot/bootimg.h#L60-66)
    # when built without `OSVERSION_IN_BOOTIMAGE`, and it
    # [reads the device tree image right after the second stage](https://git.codelinaro.org/clo/la/kernel/lk/-/blob/2fc1e3d6a9a4b89faabbd763e4a662965789f951/app/aboot/aboot.c#L2038).
    # [`mkbootimg.py --dt`](https://github.com/LineageOS/android_system_tools_mkbootimg/blob/68697756a3ad6a2f123534b21ad55b9d4a97f0b5/mkbootimg.py#L222)
    # of LineageOS 22.2 and osm0sis's
    # [`mkbootimg --dt`](https://github.com/osm0sis/mkbootimg/blob/2375c167cbcb10d1ea2c357b7f0a90625462f9be/mkbootimg.c#L446)
    # write this variant.
    attr_reader :dt_img
    attr_reader :recovery_dtbo_offset_check

    ##
    # Recovery DTBO or ACPIO image: a device tree or ACPI overlay image.
    # Recovery images of non-A/B devices need it, as the
    # [comment in `bootimg.h`](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#157)
    # says. When such a device boots into recovery, the bootloader
    # [can load this overlay](https://source.android.com/docs/core/architecture/bootloader/recovery-images).
    attr_reader :recovery_dtbo_img
    attr_reader :dtb_img
  end

  ##
  # @see https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#218 Git tag "android-17.0.0_r2"
  # @see https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#324 Git tag "android-17.0.0_r2"
  class BodyV3V4 < Kaitai::Struct::Struct
    def initialize(_io, _parent = nil, _root = nil)
      super(_io, _parent, _root)
      _read
    end

    def _read
      _io_header = @_io.substream(4096 - 8)
      @header = HeaderV3V4.new(_io_header, self, @_root)
      @kernel_img = PaddedPart.new(@_io, self, @_root, header.len_kernel, 4096)
      @ramdisk_img = PaddedPart.new(@_io, self, @_root, header.len_ramdisk, 4096)
      if header.header_version > 3
        @boot_signature = PaddedPart.new(@_io, self, @_root, header.len_signature, 4096)
      end
      self
    end
    attr_reader :header
    attr_reader :kernel_img
    attr_reader :ramdisk_img

    ##
    # Boot signature declared in the header.
    # 
    # In GKI boot images signed with the
    # [deprecated `--gki_signing_*` options](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#552)
    # of `mkbootimg.py`, the boot signature is an AVB vbmeta image that
    # [certifies](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#597)
    # the header, the kernel and the ramdisk.
    # 
    # The header is written and certified before the signature exists, so
    # `mkbootimg.py` declares a
    # [fixed size of 4096 bytes](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#138)
    # and [fills the rest of the signature with zeros](https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/mkbootimg.py#609).
    # 
    # `mkbootimg.py` from Android 12 declares these 4096 bytes in
    # [every version 4 image](https://android.googlesource.com/platform/system/tools/mkbootimg/+/865de6aa00d3e8523e832747921fb86f387e1954/mkbootimg.py#129)
    # and [writes only zeros](https://android.googlesource.com/platform/system/tools/mkbootimg/+/865de6aa00d3e8523e832747921fb86f387e1954/mkbootimg.py#580)
    # if no signing key is given, e.g. in TWRP recovery images. Since
    # Android 13, `mkbootimg.py`
    # [declares no boot signature](https://android.googlesource.com/platform/system/tools/mkbootimg/+/6cb944b82c819b691bc21d8228e155f1db07a446/mkbootimg.py#136)
    # in unsigned images.
    attr_reader :boot_signature
    attr_reader :_raw_header
  end

  ##
  # @see https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#263 Git tag "android-17.0.0_r2"
  # @see https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#413 Git tag "android-17.0.0_r2"
  class HeaderV3V4 < Kaitai::Struct::Struct
    def initialize(_io, _parent = nil, _root = nil)
      super(_io, _parent, _root)
      _read
    end

    def _read
      @len_kernel = @_io.read_u4le
      @len_ramdisk = @_io.read_u4le
      @os_version = OsVersion.new(@_io, self, @_root)
      @len_header = @_io.read_u4le
      @reserved = @_io.read_bytes(16)
      @header_version = @_io.read_u4le
      @cmdline = (Kaitai::Struct::Stream::bytes_terminate(@_io.read_bytes(1536), 0, false)).force_encoding("ASCII").encode('UTF-8')
      if header_version > 3
        @len_signature = @_io.read_u4le
      end
      self
    end
    attr_reader :len_kernel
    attr_reader :len_ramdisk

    ##
    # OS version and security patch level, as in versions 0 to 2.
    # 
    # GKI boot images from Android 13 on set `os_version` to zero, as
    # [documented](https://source.android.com/docs/core/architecture/kernel/gki-android13-5_10-release-builds#boot-image-os-version-spl)
    # for GKI releases. Device builds store the OS version and the security
    # patch level in AVB properties instead.
    attr_reader :os_version
    attr_reader :len_header
    attr_reader :reserved
    attr_reader :header_version
    attr_reader :cmdline
    attr_reader :len_signature
  end
  class OsVersion < Kaitai::Struct::Struct
    def initialize(_io, _parent = nil, _root = nil)
      super(_io, _parent, _root)
      _read
    end

    def _read
      @version = @_io.read_u4le
      self
    end
    def major
      return @major unless @major.nil?
      @major = version >> 25 & 127
      @major
    end
    def minor
      return @minor unless @minor.nil?
      @minor = version >> 18 & 127
      @minor
    end
    def month
      return @month unless @month.nil?
      @month = version & 15
      @month
    end
    def patch
      return @patch unless @patch.nil?
      @patch = version >> 11 & 127
      @patch
    end
    def year
      return @year unless @year.nil?
      @year = (version >> 4 & 127) + 2000
      @year
    end
    attr_reader :version
  end
  class PaddedPart < Kaitai::Struct::Struct
    def initialize(_io, _parent = nil, _root = nil, len_data, page_size)
      super(_io, _parent, _root)
      @len_data = len_data
      @page_size = page_size
      _read
    end

    def _read
      @data = @_io.read_bytes(len_data)
      @padding = @_io.read_bytes((page_size - len_data % page_size) % page_size)
      self
    end
    attr_reader :data
    attr_reader :padding
    attr_reader :len_data
    attr_reader :page_size
  end
  def header_version
    return @header_version unless @header_version.nil?
    _pos = @_io.pos
    @_io.seek(40)
    @header_version = @_io.read_u4le
    _ = @header_version
    raise Kaitai::Struct::ValidationExprError.new(@header_version, @_io, "/instances/header_version") if not  ((_ <= 4) || (_ > 8)) 
    @_io.seek(_pos)
    @header_version
  end
  attr_reader :magic
  attr_reader :body
end
