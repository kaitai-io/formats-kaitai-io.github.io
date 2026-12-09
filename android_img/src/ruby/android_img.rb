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
# For versions 3 and 4, parsing ends where the parts declared in the header end,
# so the image can be carved out of a partition dump. Data appended after
# these parts isn't read, for example:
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
    case header_version < 3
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
      @kernel = Load.new(@_io, self, @_root)
      @ramdisk = Load.new(@_io, self, @_root)
      @second = Load.new(@_io, self, @_root)
      @tags_load = @_io.read_u4le
      @page_size = @_io.read_u4le
      @header_version = @_io.read_u4le
      @os_version = OsVersion.new(@_io, self, @_root)
      @name = (Kaitai::Struct::Stream::bytes_terminate(@_io.read_bytes(16), 0, false)).force_encoding("ASCII").encode('UTF-8')
      @cmdline = (Kaitai::Struct::Stream::bytes_terminate(@_io.read_bytes(512), 0, false)).force_encoding("ASCII").encode('UTF-8')
      @sha = @_io.read_bytes(32)
      @extra_cmdline = (Kaitai::Struct::Stream::bytes_terminate(@_io.read_bytes(1024), 0, false)).force_encoding("ASCII").encode('UTF-8')
      if header_version > 0
        @recovery_dtbo = SizeOffset.new(@_io, self, @_root)
      end
      if header_version > 0
        @boot_header_size = @_io.read_u4le
      end
      if header_version > 1
        @dtb = LoadLong.new(@_io, self, @_root)
      end
      self
    end

    ##
    # base loading address
    def base
      return @base unless @base.nil?
      @base = kernel.addr - 32768
      @base
    end
    def dtb_img
      return @dtb_img unless @dtb_img.nil?
      if  ((header_version > 1) && (dtb.size > 0)) 
        _pos = @_io.pos
        @_io.seek((((((((page_size + kernel.size) + ramdisk.size) + second.size) + recovery_dtbo.size) + page_size) - 1) / page_size) * page_size)
        @dtb_img = @_io.read_bytes(dtb.size)
        @_io.seek(_pos)
      end
      @dtb_img
    end

    ##
    # dtb offset from base
    def dtb_offset
      return @dtb_offset unless @dtb_offset.nil?
      if header_version > 1
        @dtb_offset = (dtb.addr > 0 ? dtb.addr - base : 0)
      end
      @dtb_offset
    end
    def kernel_img
      return @kernel_img unless @kernel_img.nil?
      _pos = @_io.pos
      @_io.seek(page_size)
      @kernel_img = @_io.read_bytes(kernel.size)
      @_io.seek(_pos)
      @kernel_img
    end

    ##
    # kernel offset from base
    def kernel_offset
      return @kernel_offset unless @kernel_offset.nil?
      @kernel_offset = kernel.addr - base
      @kernel_offset
    end
    def ramdisk_img
      return @ramdisk_img unless @ramdisk_img.nil?
      if ramdisk.size > 0
        _pos = @_io.pos
        @_io.seek(((((page_size + kernel.size) + page_size) - 1) / page_size) * page_size)
        @ramdisk_img = @_io.read_bytes(ramdisk.size)
        @_io.seek(_pos)
      end
      @ramdisk_img
    end

    ##
    # ramdisk offset from base
    def ramdisk_offset
      return @ramdisk_offset unless @ramdisk_offset.nil?
      @ramdisk_offset = (ramdisk.addr > 0 ? ramdisk.addr - base : 0)
      @ramdisk_offset
    end
    def recovery_dtbo_img
      return @recovery_dtbo_img unless @recovery_dtbo_img.nil?
      if  ((header_version > 0) && (recovery_dtbo.size > 0)) 
        _pos = @_io.pos
        @_io.seek(recovery_dtbo.offset)
        @recovery_dtbo_img = @_io.read_bytes(recovery_dtbo.size)
        @_io.seek(_pos)
      end
      @recovery_dtbo_img
    end
    def second_img
      return @second_img unless @second_img.nil?
      if second.size > 0
        _pos = @_io.pos
        @_io.seek((((((page_size + kernel.size) + ramdisk.size) + page_size) - 1) / page_size) * page_size)
        @second_img = @_io.read_bytes(second.size)
        @_io.seek(_pos)
      end
      @second_img
    end

    ##
    # 2nd bootloader offset from base
    def second_offset
      return @second_offset unless @second_offset.nil?
      @second_offset = (second.addr > 0 ? second.addr - base : 0)
      @second_offset
    end

    ##
    # tags offset from base
    def tags_offset
      return @tags_offset unless @tags_offset.nil?
      @tags_offset = tags_load - base
      @tags_offset
    end
    attr_reader :kernel
    attr_reader :ramdisk
    attr_reader :second
    attr_reader :tags_load
    attr_reader :page_size
    attr_reader :header_version
    attr_reader :os_version
    attr_reader :name
    attr_reader :cmdline
    attr_reader :sha
    attr_reader :extra_cmdline
    attr_reader :recovery_dtbo
    attr_reader :boot_header_size
    attr_reader :dtb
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
      @kernel_img = @_io.read_bytes(header.len_kernel)
      @kernel_padding = @_io.read_bytes((4096 - header.len_kernel % 4096) % 4096)
      @ramdisk_img = @_io.read_bytes(header.len_ramdisk)
      @ramdisk_padding = @_io.read_bytes((4096 - header.len_ramdisk % 4096) % 4096)
      if header.header_version > 3
        @boot_signature = @_io.read_bytes(header.len_signature)
      end
      if header.header_version > 3
        @boot_signature_padding = @_io.read_bytes((4096 - header.len_signature % 4096) % 4096)
      end
      self
    end
    attr_reader :header
    attr_reader :kernel_img
    attr_reader :kernel_padding
    attr_reader :ramdisk_img
    attr_reader :ramdisk_padding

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
    attr_reader :boot_signature_padding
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
  class Load < Kaitai::Struct::Struct
    def initialize(_io, _parent = nil, _root = nil)
      super(_io, _parent, _root)
      _read
    end

    def _read
      @size = @_io.read_u4le
      @addr = @_io.read_u4le
      self
    end
    attr_reader :size
    attr_reader :addr
  end
  class LoadLong < Kaitai::Struct::Struct
    def initialize(_io, _parent = nil, _root = nil)
      super(_io, _parent, _root)
      _read
    end

    def _read
      @size = @_io.read_u4le
      @addr = @_io.read_u8le
      self
    end
    attr_reader :size
    attr_reader :addr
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
  class SizeOffset < Kaitai::Struct::Struct
    def initialize(_io, _parent = nil, _root = nil)
      super(_io, _parent, _root)
      _read
    end

    def _read
      @size = @_io.read_u4le
      @offset = @_io.read_u8le
      self
    end
    attr_reader :size
    attr_reader :offset
  end
  def header_version
    return @header_version unless @header_version.nil?
    _pos = @_io.pos
    @_io.seek(40)
    @header_version = @_io.read_u4le
    raise Kaitai::Struct::ValidationGreaterThanError.new(4, @header_version, @_io, "/instances/header_version") if not @header_version <= 4
    @_io.seek(_pos)
    @header_version
  end
  attr_reader :magic
  attr_reader :body
end
