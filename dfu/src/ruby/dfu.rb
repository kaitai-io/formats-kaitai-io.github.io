# This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

require 'kaitai/struct/struct'

unless Gem::Version.new(Kaitai::Struct::VERSION) >= Gem::Version.new('0.11')
  raise "Incompatible Kaitai Struct Ruby API: 0.11 or later is required, but you have #{Kaitai::Struct::VERSION}"
end


##
# A **DFU (Device Firmware Upgrade) file** contains firmware for a USB
# device that supports DFU, the USB device class for firmware updates.
# Host tools such as [dfu-util](https://dfu-util.sourceforge.net/)
# and [fwupd](https://github.com/fwupd/fwupd)
# check the file and write the firmware to the device. STM32
# microcontrollers, System76 Launch keyboards and the Flipper Zero are
# among the devices updated this way.
# 
# This Kaitai Struct implementation parses two DFU formats, both with the
# `.dfu` extension:
# 
# * A **plain DFU file** is the firmware followed by the DFU suffix. The
#   suffix contains the USB vendor ID and product ID of the device to be
#   updated and ends with a CRC.
# * **DfuSe** is an extension of DFU by STMicroelectronics (ST). A DfuSe file
#   starts with a prefix that begins with `DfuSe`. Then come the targets,
#   which ST's specification UM0391
#   [calls images](https://rc.fdr.hu/UM0391.pdf#page=5).
#   Each target contains elements, and each element is a block of data with
#   its address on the device. The file ends with the same DFU suffix as a
#   plain DFU file.
# 
# A file that starts with `DfuSe` is parsed as a DfuSe file, and any other
# file as a plain DFU file. This implementation reads a DfuSe file from the
# start and stops right after the suffix, so a DfuSe file can also be parsed
# at the start of a larger stream, e.g. when carving the DfuSe file out of a
# larger file. In contrast, a plain DFU file has no length field at its
# start, so this implementation reads the suffix from the end of the stream.
# Therefore, a plain DFU file **must end where the stream ends**.
# 
# For plain DFU files, this implementation checks the `UFD` signature and
# that `len_suffix` is at least 16 and at most the file size, as dfu-util
# does. There are two differences from dfu-util:
# 
# * The CRC isn't checked.
# * `dfu_version` must be 0x0100, as DFU 1.1 specifies. dfu-util accepts
#   any value.
# 
# For DfuSe files, this Kaitai Struct implementation checks what ST's own
# reader (the `STDFUFiles` library of ST's DfuSe Demo) checks, with these
# differences:
# 
# * The CRC isn't checked.
# * ST's reader takes the suffix from the last 16 bytes of the file, while
#   this Kaitai Struct implementation reads the suffix right after the last
#   target. ST's reader therefore rejects a file with extra bytes after the
#   suffix, but this implementation ignores such bytes. Extra bytes between
#   the last target and the suffix are the opposite case: ST's reader
#   doesn't notice them, but this implementation rejects them.
# * `len_file`, `len_elements` and `has_name_raw` are checked, although ST's
#   reader doesn't check them.
# * Target names are decoded as ASCII, so in some Kaitai Struct target
#   languages (e.g. Python), a name with a byte above 0x7F would fail to
#   parse.
# 
# UM0391 says that the fields of the
# [prefix](https://rc.fdr.hu/UM0391.pdf#page=4)
# and of the
# [targets and elements](https://rc.fdr.hu/UM0391.pdf#page=6)
# are big-endian. However, ST's own code, dfu-util, fwupd and all files
# examined use little-endian, and so does this Kaitai Struct implementation.
# 
# Test files:
# 
# * <https://github.com/STMicroelectronics/STM32CubeF0/blob/693b250128d3505fe0ecf00c6271e2fa1d38f74f/Projects/STM32F072B-Discovery/Applications/USB_Device/DFU_Standalone/Binary/STM32F072B-Discovery_SysTick_0x08007000.dfu> -
#   a DfuSe file from ST's examples for the STM32F072B-Discovery board.
# * <https://micropython.org/download/ESPRUINO_PICO/> - DfuSe files with
#   MicroPython for the Espruino Pico board. The download pages of many
#   other STM32 boards have such files too.
# * <https://github.com/particle-iot/device-os/releases/download/spark_11/core-firmware.dfu> -
#   a plain DFU file with the firmware for Particle's Core board.
# * <https://github.com/fwupd/fwupd-test-firmware/tree/e4ed048a3d5bbd1f1df08702052277959cca7e80/ci-tests/plugins/dfu/tests> -
#   fwupd's plain DFU test files.
# @see https://www.usb.org/sites/default/files/DFU_1.1.pdf#page=40 USB DFU 1.1, Appendix B "DFU File Suffix"
# @see https://rc.fdr.hu/UM0391.pdf UM0391 "DfuSe File Format Specification" (ST, Rev 1)
# @see https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/STDFUFiles/DFUFILE.CPP ST's DfuSe reader and writer (DfuSe Demo V3.0.6, mirrored by Gadgetoid)
# @see https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_file.c dfu-util's DFU file reader (Git tag "v0.11")
class Dfu < Kaitai::Struct::Struct
  def initialize(_io, _parent = nil, _root = nil)
    super(_io, _parent, _root || self)
    _read
  end

  def _read
    if is_dfuse
      @dfuse = Dfuse.new(@_io, self, @_root)
    end
    if !(is_dfuse)
      @firmware = @_io.read_bytes(_io.size - len_suffix_at_end)
    end
    @suffix = Suffix.new(@_io, self, @_root, is_dfuse)
    self
  end

  ##
  # The DfuSe prefix (`DFUPREFIX` in UM0391 and ST's code) and the
  # targets.
  class Dfuse < Kaitai::Struct::Struct
    def initialize(_io, _parent = nil, _root = nil)
      super(_io, _parent, _root)
      _read
    end

    def _read
      @magic = @_io.read_bytes(5)
      raise Kaitai::Struct::ValidationNotEqualError.new([68, 102, 117, 83, 101].pack('C*'), @magic, @_io, "/types/dfuse/seq/0") if not @magic == [68, 102, 117, 83, 101].pack('C*')
      @version = @_io.read_u1
      raise Kaitai::Struct::ValidationNotEqualError.new(1, @version, @_io, "/types/dfuse/seq/1") if not @version == 1
      @len_file = @_io.read_u4le
      @num_targets = @_io.read_u1
      @targets = []
      (num_targets).times { |i|
        @targets << Target.new(@_io, self, @_root)
      }
      @_unnamed5 = @_io.read_bytes(0)
      _ = @_unnamed5
      raise Kaitai::Struct::ValidationExprError.new(@_unnamed5, @_io, "/types/dfuse/seq/5") if not  ((len_file == _io.pos) || (len_file == _io.pos + 16)) 
      self
    end
    attr_reader :magic
    attr_reader :version

    ##
    # Length of the file, either with or without the 16-byte suffix
    # (writers differ).
    attr_reader :len_file
    attr_reader :num_targets
    attr_reader :targets
    attr_reader :_unnamed5
  end
  class Element < Kaitai::Struct::Struct
    def initialize(_io, _parent = nil, _root = nil)
      super(_io, _parent, _root)
      _read
    end

    def _read
      @address = @_io.read_u4le
      @len_data = @_io.read_u4le
      @data = @_io.read_bytes(len_data)
      self
    end

    ##
    # Address on the device where `data` is written.
    attr_reader :address
    attr_reader :len_data
    attr_reader :data
  end
  class Suffix < Kaitai::Struct::Struct
    def initialize(_io, _parent = nil, _root = nil, is_dfuse)
      super(_io, _parent, _root)
      @is_dfuse = is_dfuse
      _read
    end

    def _read
      if !(is_dfuse)
        @extra = @_io.read_bytes(_parent.len_suffix_at_end - 16)
      end
      @firmware_version = @_io.read_u2le
      @product_id = @_io.read_u2le
      @vendor_id = @_io.read_u2le
      @dfu_version = @_io.read_u2le
      raise Kaitai::Struct::ValidationNotEqualError.new((is_dfuse ? 282 : 256), @dfu_version, @_io, "/types/suffix/seq/4") if not @dfu_version == (is_dfuse ? 282 : 256)
      @magic = @_io.read_bytes(3)
      raise Kaitai::Struct::ValidationNotEqualError.new([85, 70, 68].pack('C*'), @magic, @_io, "/types/suffix/seq/5") if not @magic == [85, 70, 68].pack('C*')
      @len_suffix = @_io.read_u1
      raise Kaitai::Struct::ValidationNotEqualError.new((is_dfuse ? 16 : _parent.len_suffix_at_end), @len_suffix, @_io, "/types/suffix/seq/6") if not @len_suffix == (is_dfuse ? 16 : _parent.len_suffix_at_end)
      @crc32 = @_io.read_u4le
      self
    end

    ##
    # Fields that vendors or later revisions of DFU add before the
    # standard fields of the suffix, as
    # [DFU 1.1](https://www.usb.org/sites/default/files/DFU_1.1.pdf#page=40)
    # allows. fwupd's test file
    # [`metadata.dfu`](https://github.com/fwupd/fwupd-test-firmware/blob/e4ed048a3d5bbd1f1df08702052277959cca7e80/ci-tests/plugins/dfu/tests/metadata.dfu)
    # has 13 bytes here.
    attr_reader :extra

    ##
    # Version of the firmware as a BCD number, or 0xFFFF if none is
    # given.
    attr_reader :firmware_version

    ##
    # USB product ID of the device to be updated, or 0xFFFF for any
    # product of the vendor.
    attr_reader :product_id

    ##
    # USB vendor ID of the device to be updated, or 0xFFFF for any
    # device. Vendor and product IDs are listed at
    # <http://www.linux-usb.org/usb.ids>.
    attr_reader :vendor_id

    ##
    # Version of the DFU specification: 0x0100 in plain DFU files and
    # 0x011A in DfuSe files. dfu-util
    # [calls 0x011A](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfuse.c#l758)
    # "DfuSe file version 1.1a".
    attr_reader :dfu_version
    attr_reader :magic

    ##
    # Length of the suffix, from `extra` (if any) to `crc32`.
    attr_reader :len_suffix

    ##
    # CRC-32 of all bytes of the file before this field, without the
    # final XOR of the usual CRC-32. In Python, this is
    # `zlib.crc32(data) ^ 0xffffffff`, where `data` contains these bytes.
    # 
    # This Kaitai Struct implementation doesn't check the CRC.
    # [ST's reader](https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/STDFUFiles/DFUFILE.CPP#L152),
    # [dfu-util](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_file.c#l301)
    # and
    # [fwupd](https://github.com/fwupd/fwupd/blob/27be80ac78856aeb297d7ce7b0c6eead6682d6ec/libfwupdplugin/fu-dfu-firmware.c#L253-L264)
    # do.
    attr_reader :crc32
    attr_reader :is_dfuse
  end

  ##
  # The target prefix (`TARGETPREFIX` in ST's code) and the elements.
  # UM0391 calls this a DFU image.
  class Target < Kaitai::Struct::Struct
    def initialize(_io, _parent = nil, _root = nil)
      super(_io, _parent, _root)
      _read
    end

    def _read
      @magic = @_io.read_bytes(6)
      raise Kaitai::Struct::ValidationNotEqualError.new([84, 97, 114, 103, 101, 116].pack('C*'), @magic, @_io, "/types/target/seq/0") if not @magic == [84, 97, 114, 103, 101, 116].pack('C*')
      @alt_setting = @_io.read_u1
      @has_name_raw = @_io.read_u4le
      raise Kaitai::Struct::ValidationNotAnyOfError.new(@has_name_raw, @_io, "/types/target/seq/2") if not  ((@has_name_raw == 0) || (@has_name_raw == 1)) 
      if has_name
        @name = (Kaitai::Struct::Stream::bytes_terminate(@_io.read_bytes(255), 0, false)).force_encoding("ASCII").encode('UTF-8')
      end
      if !(has_name)
        @unused_name = @_io.read_bytes(255)
      end
      @len_elements = @_io.read_u4le
      @num_elements = @_io.read_u4le
      if ofs_elements < 0
        @_unnamed7 = @_io.read_bytes(0)
      end
      @elements = []
      (num_elements).times { |i|
        @elements << Element.new(@_io, self, @_root)
      }
      @_unnamed9 = @_io.read_bytes(0)
      _ = @_unnamed9
      raise Kaitai::Struct::ValidationExprError.new(@_unnamed9, @_io, "/types/target/seq/9") if not _io.pos - ofs_elements == len_elements
      self
    end
    def has_name
      return @has_name unless @has_name.nil?
      @has_name = has_name_raw != 0
      @has_name
    end
    def ofs_elements
      return @ofs_elements unless @ofs_elements.nil?
      @ofs_elements = _io.pos
      @ofs_elements
    end
    attr_reader :magic

    ##
    # Alternate setting of the device's DFU interface to use when writing
    # the target.
    attr_reader :alt_setting
    attr_reader :has_name_raw

    ##
    # Name of the target, e.g. `Flipper Zero F7` or `ST...`. The three
    # dots are part of the name: `ST...` is the default name in
    # [ST's DfuFileMgr](https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/DfuFileMgr/DfuFileMgrDlg.cpp#L53)
    # and in dfu-util v0.11's
    # [`dfuse-pack.py`](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/dfuse-pack.py#l17).
    # 
    # ST's tools write names in the Windows ANSI code page of the
    # writer's system
    # ([build settings](https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/DfuFileMgr/DfuFileMgr.vcxproj#L28-L51)).
    # This Kaitai Struct implementation decodes names as ASCII, which all
    # Windows ANSI code pages share. All names in the files examined are
    # ASCII. In some Kaitai Struct target languages (e.g. Python), a name
    # with a byte above 0x7F would fail to parse.
    # 
    # The name ends at the first null byte. ST's writer
    # [leaves](https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/STDFUFiles/DFUFILE.CPP#L239)
    # uninitialized bytes after it, which this implementation ignores.
    attr_reader :name

    ##
    # The name field of a target without a name. Readers ignore it.
    attr_reader :unused_name

    ##
    # Length of `elements` in bytes.
    attr_reader :len_elements
    attr_reader :num_elements
    attr_reader :_unnamed7
    attr_reader :elements
    attr_reader :_unnamed9
  end
  def bytes_lookahead
    return @bytes_lookahead unless @bytes_lookahead.nil?
    _pos = @_io.pos
    @_io.seek(0)
    @bytes_lookahead = @_io.read_bytes(5)
    @_io.seek(_pos)
    @bytes_lookahead
  end
  def is_dfuse
    return @is_dfuse unless @is_dfuse.nil?
    @is_dfuse = bytes_lookahead == [68, 102, 117, 83, 101].pack('C*')
    @is_dfuse
  end

  ##
  # `<suffix>.len_suffix`, read from the end of a plain DFU file to find
  # where the firmware ends.
  def len_suffix_at_end
    return @len_suffix_at_end unless @len_suffix_at_end.nil?
    if !(is_dfuse)
      _pos = @_io.pos
      @_io.seek(_io.size - 5)
      @len_suffix_at_end = @_io.read_u1
      raise Kaitai::Struct::ValidationLessThanError.new(16, @len_suffix_at_end, @_io, "/instances/len_suffix_at_end") if not @len_suffix_at_end >= 16
      raise Kaitai::Struct::ValidationGreaterThanError.new(_io.size, @len_suffix_at_end, @_io, "/instances/len_suffix_at_end") if not @len_suffix_at_end <= _io.size
      @_io.seek(_pos)
    end
    @len_suffix_at_end
  end
  attr_reader :dfuse

  ##
  # The firmware. dfu-util
  # [sends](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_load.c#l113)
  # everything before the suffix to the device. Some devices expect a
  # prefix of their own at the start of the firmware, e.g. TI Stellaris
  # and NXP LPC microcontrollers. dfu-util's `dfu-prefix` tool
  # [can add either of these prefixes](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_file.c#l381).
  # This Kaitai Struct implementation leaves such a prefix in `firmware`.
  attr_reader :firmware
  attr_reader :suffix
end
