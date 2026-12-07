// This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

(function (root, factory) {
  if (typeof define === 'function' && define.amd) {
    define(['exports', 'kaitai-struct/KaitaiStream'], factory);
  } else if (typeof exports === 'object' && exports !== null && typeof exports.nodeType !== 'number') {
    factory(exports, require('kaitai-struct/KaitaiStream'));
  } else {
    factory(root.Dfu || (root.Dfu = {}), root.KaitaiStream);
  }
})(typeof self !== 'undefined' ? self : this, function (Dfu_, KaitaiStream) {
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
 * @see {@link https://www.usb.org/sites/default/files/DFU_1.1.pdf#page=40|USB DFU 1.1, Appendix B "DFU File Suffix"}
 * @see {@link https://rc.fdr.hu/UM0391.pdf|UM0391 "DfuSe File Format Specification" (ST, Rev 1)}
 * @see {@link https://github.com/Gadgetoid/DfuSE/blob/a9b412c03dded63663e0d1db3d2f8fbf1c7bf9d7/Sources/STDFUFiles/DFUFILE.CPP|ST's DfuSe reader and writer (DfuSe Demo V3.0.6, mirrored by Gadgetoid)}
 * @see {@link https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_file.c|dfu-util's DFU file reader (Git tag "v0.11")}
 */

var Dfu = (function() {
  function Dfu(_io, _parent, _root) {
    this._io = _io;
    this._parent = _parent;
    this._root = _root || this;

    this._read();
  }
  Dfu.prototype._read = function() {
    if (this.isDfuse) {
      this.dfuse = new Dfuse(this._io, this, this._root);
    }
    if (!(this.isDfuse)) {
      this.firmware = this._io.readBytes(this._io.size - this.lenSuffixAtEnd);
    }
    this.suffix = new Suffix(this._io, this, this._root, this.isDfuse);
  }

  /**
   * The DfuSe prefix (`DFUPREFIX` in UM0391 and ST's code) and the
   * targets.
   */

  var Dfuse = Dfu.Dfuse = (function() {
    function Dfuse(_io, _parent, _root) {
      this._io = _io;
      this._parent = _parent;
      this._root = _root;

      this._read();
    }
    Dfuse.prototype._read = function() {
      this.magic = this._io.readBytes(5);
      if (!((KaitaiStream.byteArrayCompare(this.magic, new Uint8Array([68, 102, 117, 83, 101])) == 0))) {
        throw new KaitaiStream.ValidationNotEqualError(new Uint8Array([68, 102, 117, 83, 101]), this.magic, this._io, "/types/dfuse/seq/0");
      }
      this.version = this._io.readU1();
      if (!(this.version == 1)) {
        throw new KaitaiStream.ValidationNotEqualError(1, this.version, this._io, "/types/dfuse/seq/1");
      }
      this.lenFile = this._io.readU4le();
      this.numTargets = this._io.readU1();
      this.targets = [];
      for (var i = 0; i < this.numTargets; i++) {
        this.targets.push(new Target(this._io, this, this._root));
      }
      this._unnamed5 = this._io.readBytes(0);
      var _ = this._unnamed5;
      if (!( ((this.lenFile == this._io.pos) || (this.lenFile == this._io.pos + 16)) )) {
        throw new KaitaiStream.ValidationExprError(this._unnamed5, this._io, "/types/dfuse/seq/5");
      }
    }

    /**
     * Length of the file, either with or without the 16-byte suffix
     * (writers differ).
     */

    return Dfuse;
  })();

  var Element = Dfu.Element = (function() {
    function Element(_io, _parent, _root) {
      this._io = _io;
      this._parent = _parent;
      this._root = _root;

      this._read();
    }
    Element.prototype._read = function() {
      this.address = this._io.readU4le();
      this.lenData = this._io.readU4le();
      this.data = this._io.readBytes(this.lenData);
    }

    /**
     * Address on the device where `data` is written.
     */

    return Element;
  })();

  var Suffix = Dfu.Suffix = (function() {
    function Suffix(_io, _parent, _root, isDfuse) {
      this._io = _io;
      this._parent = _parent;
      this._root = _root;
      this.isDfuse = isDfuse;

      this._read();
    }
    Suffix.prototype._read = function() {
      if (!(this.isDfuse)) {
        this.extra = this._io.readBytes(this._parent.lenSuffixAtEnd - 16);
      }
      this.firmwareVersion = this._io.readU2le();
      this.productId = this._io.readU2le();
      this.vendorId = this._io.readU2le();
      this.dfuVersion = this._io.readU2le();
      if (!(this.dfuVersion == (this.isDfuse ? 282 : 256))) {
        throw new KaitaiStream.ValidationNotEqualError((this.isDfuse ? 282 : 256), this.dfuVersion, this._io, "/types/suffix/seq/4");
      }
      this.magic = this._io.readBytes(3);
      if (!((KaitaiStream.byteArrayCompare(this.magic, new Uint8Array([85, 70, 68])) == 0))) {
        throw new KaitaiStream.ValidationNotEqualError(new Uint8Array([85, 70, 68]), this.magic, this._io, "/types/suffix/seq/5");
      }
      this.lenSuffix = this._io.readU1();
      if (!(this.lenSuffix == (this.isDfuse ? 16 : this._parent.lenSuffixAtEnd))) {
        throw new KaitaiStream.ValidationNotEqualError((this.isDfuse ? 16 : this._parent.lenSuffixAtEnd), this.lenSuffix, this._io, "/types/suffix/seq/6");
      }
      this.crc32 = this._io.readU4le();
    }

    /**
     * Fields that vendors or later revisions of DFU add before the
     * standard fields of the suffix, as
     * [DFU 1.1](https://www.usb.org/sites/default/files/DFU_1.1.pdf#page=40)
     * allows. fwupd's test file
     * [`metadata.dfu`](https://github.com/fwupd/fwupd-test-firmware/blob/e4ed048a3d5bbd1f1df08702052277959cca7e80/ci-tests/plugins/dfu/tests/metadata.dfu)
     * has 13 bytes here.
     */

    /**
     * Version of the firmware as a BCD number, or 0xFFFF if none is
     * given.
     */

    /**
     * USB product ID of the device to be updated, or 0xFFFF for any
     * product of the vendor.
     */

    /**
     * USB vendor ID of the device to be updated, or 0xFFFF for any
     * device. Vendor and product IDs are listed at
     * <http://www.linux-usb.org/usb.ids>.
     */

    /**
     * Version of the DFU specification: 0x0100 in plain DFU files and
     * 0x011A in DfuSe files. dfu-util
     * [calls 0x011A](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfuse.c#l758)
     * "DfuSe file version 1.1a".
     */

    /**
     * Length of the suffix, from `extra` (if any) to `crc32`.
     */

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

    return Suffix;
  })();

  /**
   * The target prefix (`TARGETPREFIX` in ST's code) and the elements.
   * UM0391 calls this a DFU image.
   */

  var Target = Dfu.Target = (function() {
    function Target(_io, _parent, _root) {
      this._io = _io;
      this._parent = _parent;
      this._root = _root;

      this._read();
    }
    Target.prototype._read = function() {
      this.magic = this._io.readBytes(6);
      if (!((KaitaiStream.byteArrayCompare(this.magic, new Uint8Array([84, 97, 114, 103, 101, 116])) == 0))) {
        throw new KaitaiStream.ValidationNotEqualError(new Uint8Array([84, 97, 114, 103, 101, 116]), this.magic, this._io, "/types/target/seq/0");
      }
      this.altSetting = this._io.readU1();
      this.hasNameRaw = this._io.readU4le();
      if (!( ((this.hasNameRaw == 0) || (this.hasNameRaw == 1)) )) {
        throw new KaitaiStream.ValidationNotAnyOfError(this.hasNameRaw, this._io, "/types/target/seq/2");
      }
      if (this.hasName) {
        this.name = KaitaiStream.bytesToStr(KaitaiStream.bytesTerminate(this._io.readBytes(255), 0, false), "ASCII");
      }
      if (!(this.hasName)) {
        this.unusedName = this._io.readBytes(255);
      }
      this.lenElements = this._io.readU4le();
      this.numElements = this._io.readU4le();
      if (this.ofsElements < 0) {
        this._unnamed7 = this._io.readBytes(0);
      }
      this.elements = [];
      for (var i = 0; i < this.numElements; i++) {
        this.elements.push(new Element(this._io, this, this._root));
      }
      this._unnamed9 = this._io.readBytes(0);
      var _ = this._unnamed9;
      if (!(this._io.pos - this.ofsElements == this.lenElements)) {
        throw new KaitaiStream.ValidationExprError(this._unnamed9, this._io, "/types/target/seq/9");
      }
    }
    Object.defineProperty(Target.prototype, 'hasName', {
      get: function() {
        if (this._m_hasName !== undefined)
          return this._m_hasName;
        this._m_hasName = this.hasNameRaw != 0;
        return this._m_hasName;
      }
    });
    Object.defineProperty(Target.prototype, 'ofsElements', {
      get: function() {
        if (this._m_ofsElements !== undefined)
          return this._m_ofsElements;
        this._m_ofsElements = this._io.pos;
        return this._m_ofsElements;
      }
    });

    /**
     * Alternate setting of the device's DFU interface to use when writing
     * the target.
     */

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

    /**
     * The name field of a target without a name. Readers ignore it.
     */

    /**
     * Length of `elements` in bytes.
     */

    return Target;
  })();
  Object.defineProperty(Dfu.prototype, 'bytesLookahead', {
    get: function() {
      if (this._m_bytesLookahead !== undefined)
        return this._m_bytesLookahead;
      var _pos = this._io.pos;
      this._io.seek(0);
      this._m_bytesLookahead = this._io.readBytes(5);
      this._io.seek(_pos);
      return this._m_bytesLookahead;
    }
  });
  Object.defineProperty(Dfu.prototype, 'isDfuse', {
    get: function() {
      if (this._m_isDfuse !== undefined)
        return this._m_isDfuse;
      this._m_isDfuse = (KaitaiStream.byteArrayCompare(this.bytesLookahead, new Uint8Array([68, 102, 117, 83, 101])) == 0);
      return this._m_isDfuse;
    }
  });

  /**
   * `<suffix>.len_suffix`, read from the end of a plain DFU file to find
   * where the firmware ends.
   */
  Object.defineProperty(Dfu.prototype, 'lenSuffixAtEnd', {
    get: function() {
      if (this._m_lenSuffixAtEnd !== undefined)
        return this._m_lenSuffixAtEnd;
      if (!(this.isDfuse)) {
        var _pos = this._io.pos;
        this._io.seek(this._io.size - 5);
        this._m_lenSuffixAtEnd = this._io.readU1();
        if (!(this._m_lenSuffixAtEnd >= 16)) {
          throw new KaitaiStream.ValidationLessThanError(16, this._m_lenSuffixAtEnd, this._io, "/instances/len_suffix_at_end");
        }
        if (!(this._m_lenSuffixAtEnd <= this._io.size)) {
          throw new KaitaiStream.ValidationGreaterThanError(this._io.size, this._m_lenSuffixAtEnd, this._io, "/instances/len_suffix_at_end");
        }
        this._io.seek(_pos);
      }
      return this._m_lenSuffixAtEnd;
    }
  });

  /**
   * The firmware. dfu-util
   * [sends](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_load.c#l113)
   * everything before the suffix to the device. Some devices expect a
   * prefix of their own at the start of the firmware, e.g. TI Stellaris
   * and NXP LPC microcontrollers. dfu-util's `dfu-prefix` tool
   * [can add either of these prefixes](https://sourceforge.net/p/dfu-util/dfu-util/ci/5134687894520780a999c473b7e63565cadf4aac/tree/src/dfu_file.c#l381).
   * This Kaitai Struct implementation leaves such a prefix in `firmware`.
   */

  return Dfu;
})();
Dfu_.Dfu = Dfu;
});
