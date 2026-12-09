// This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

(function (root, factory) {
  if (typeof define === 'function' && define.amd) {
    define(['exports', 'kaitai-struct/KaitaiStream'], factory);
  } else if (typeof exports === 'object' && exports !== null && typeof exports.nodeType !== 'number') {
    factory(exports, require('kaitai-struct/KaitaiStream'));
  } else {
    factory(root.AndroidImg || (root.AndroidImg = {}), root.KaitaiStream);
  }
})(typeof self !== 'undefined' ? self : this, function (AndroidImg_, KaitaiStream) {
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
 * @see {@link https://source.android.com/docs/core/architecture/bootloader/boot-image-header|Source}
 * @see {@link https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h|Git tag "android-17.0.0_r2"}
 */

var AndroidImg = (function() {
  function AndroidImg(_io, _parent, _root) {
    this._io = _io;
    this._parent = _parent;
    this._root = _root || this;

    this._read();
  }
  AndroidImg.prototype._read = function() {
    this.magic = this._io.readBytes(8);
    if (!((KaitaiStream.byteArrayCompare(this.magic, new Uint8Array([65, 78, 68, 82, 79, 73, 68, 33])) == 0))) {
      throw new KaitaiStream.ValidationNotEqualError(new Uint8Array([65, 78, 68, 82, 79, 73, 68, 33]), this.magic, this._io, "/seq/0");
    }
    switch (this.headerVersion < 3) {
    case true:
      this.body = new BodyV0V1V2(this._io, this, this._root);
      break;
    default:
      this.body = new BodyV3V4(this._io, this, this._root);
      break;
    }
  }

  var BodyV0V1V2 = AndroidImg.BodyV0V1V2 = (function() {
    function BodyV0V1V2(_io, _parent, _root) {
      this._io = _io;
      this._parent = _parent;
      this._root = _root;

      this._read();
    }
    BodyV0V1V2.prototype._read = function() {
      this.kernel = new Load(this._io, this, this._root);
      this.ramdisk = new Load(this._io, this, this._root);
      this.second = new Load(this._io, this, this._root);
      this.tagsLoad = this._io.readU4le();
      this.pageSize = this._io.readU4le();
      this.headerVersion = this._io.readU4le();
      this.osVersion = new OsVersion(this._io, this, this._root);
      this.name = KaitaiStream.bytesToStr(KaitaiStream.bytesTerminate(this._io.readBytes(16), 0, false), "ASCII");
      this.cmdline = KaitaiStream.bytesToStr(KaitaiStream.bytesTerminate(this._io.readBytes(512), 0, false), "ASCII");
      this.sha = this._io.readBytes(32);
      this.extraCmdline = KaitaiStream.bytesToStr(KaitaiStream.bytesTerminate(this._io.readBytes(1024), 0, false), "ASCII");
      if (this.headerVersion > 0) {
        this.recoveryDtbo = new SizeOffset(this._io, this, this._root);
      }
      if (this.headerVersion > 0) {
        this.bootHeaderSize = this._io.readU4le();
      }
      if (this.headerVersion > 1) {
        this.dtb = new LoadLong(this._io, this, this._root);
      }
    }

    /**
     * base loading address
     */
    Object.defineProperty(BodyV0V1V2.prototype, 'base', {
      get: function() {
        if (this._m_base !== undefined)
          return this._m_base;
        this._m_base = this.kernel.addr - 32768;
        return this._m_base;
      }
    });
    Object.defineProperty(BodyV0V1V2.prototype, 'dtbImg', {
      get: function() {
        if (this._m_dtbImg !== undefined)
          return this._m_dtbImg;
        if ( ((this.headerVersion > 1) && (this.dtb.size > 0)) ) {
          var _pos = this._io.pos;
          this._io.seek(Math.floor(((((((this.pageSize + this.kernel.size) + this.ramdisk.size) + this.second.size) + this.recoveryDtbo.size) + this.pageSize) - 1) / this.pageSize) * this.pageSize);
          this._m_dtbImg = this._io.readBytes(this.dtb.size);
          this._io.seek(_pos);
        }
        return this._m_dtbImg;
      }
    });

    /**
     * dtb offset from base
     */
    Object.defineProperty(BodyV0V1V2.prototype, 'dtbOffset', {
      get: function() {
        if (this._m_dtbOffset !== undefined)
          return this._m_dtbOffset;
        if (this.headerVersion > 1) {
          this._m_dtbOffset = (this.dtb.addr > 0 ? this.dtb.addr - this.base : 0);
        }
        return this._m_dtbOffset;
      }
    });
    Object.defineProperty(BodyV0V1V2.prototype, 'kernelImg', {
      get: function() {
        if (this._m_kernelImg !== undefined)
          return this._m_kernelImg;
        var _pos = this._io.pos;
        this._io.seek(this.pageSize);
        this._m_kernelImg = this._io.readBytes(this.kernel.size);
        this._io.seek(_pos);
        return this._m_kernelImg;
      }
    });

    /**
     * kernel offset from base
     */
    Object.defineProperty(BodyV0V1V2.prototype, 'kernelOffset', {
      get: function() {
        if (this._m_kernelOffset !== undefined)
          return this._m_kernelOffset;
        this._m_kernelOffset = this.kernel.addr - this.base;
        return this._m_kernelOffset;
      }
    });
    Object.defineProperty(BodyV0V1V2.prototype, 'ramdiskImg', {
      get: function() {
        if (this._m_ramdiskImg !== undefined)
          return this._m_ramdiskImg;
        if (this.ramdisk.size > 0) {
          var _pos = this._io.pos;
          this._io.seek(Math.floor((((this.pageSize + this.kernel.size) + this.pageSize) - 1) / this.pageSize) * this.pageSize);
          this._m_ramdiskImg = this._io.readBytes(this.ramdisk.size);
          this._io.seek(_pos);
        }
        return this._m_ramdiskImg;
      }
    });

    /**
     * ramdisk offset from base
     */
    Object.defineProperty(BodyV0V1V2.prototype, 'ramdiskOffset', {
      get: function() {
        if (this._m_ramdiskOffset !== undefined)
          return this._m_ramdiskOffset;
        this._m_ramdiskOffset = (this.ramdisk.addr > 0 ? this.ramdisk.addr - this.base : 0);
        return this._m_ramdiskOffset;
      }
    });
    Object.defineProperty(BodyV0V1V2.prototype, 'recoveryDtboImg', {
      get: function() {
        if (this._m_recoveryDtboImg !== undefined)
          return this._m_recoveryDtboImg;
        if ( ((this.headerVersion > 0) && (this.recoveryDtbo.size > 0)) ) {
          var _pos = this._io.pos;
          this._io.seek(this.recoveryDtbo.offset);
          this._m_recoveryDtboImg = this._io.readBytes(this.recoveryDtbo.size);
          this._io.seek(_pos);
        }
        return this._m_recoveryDtboImg;
      }
    });
    Object.defineProperty(BodyV0V1V2.prototype, 'secondImg', {
      get: function() {
        if (this._m_secondImg !== undefined)
          return this._m_secondImg;
        if (this.second.size > 0) {
          var _pos = this._io.pos;
          this._io.seek(Math.floor(((((this.pageSize + this.kernel.size) + this.ramdisk.size) + this.pageSize) - 1) / this.pageSize) * this.pageSize);
          this._m_secondImg = this._io.readBytes(this.second.size);
          this._io.seek(_pos);
        }
        return this._m_secondImg;
      }
    });

    /**
     * 2nd bootloader offset from base
     */
    Object.defineProperty(BodyV0V1V2.prototype, 'secondOffset', {
      get: function() {
        if (this._m_secondOffset !== undefined)
          return this._m_secondOffset;
        this._m_secondOffset = (this.second.addr > 0 ? this.second.addr - this.base : 0);
        return this._m_secondOffset;
      }
    });

    /**
     * tags offset from base
     */
    Object.defineProperty(BodyV0V1V2.prototype, 'tagsOffset', {
      get: function() {
        if (this._m_tagsOffset !== undefined)
          return this._m_tagsOffset;
        this._m_tagsOffset = this.tagsLoad - this.base;
        return this._m_tagsOffset;
      }
    });

    return BodyV0V1V2;
  })();

  /**
   * @see {@link https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#218|Git tag "android-17.0.0_r2"}
   * @see {@link https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#324|Git tag "android-17.0.0_r2"}
   */

  var BodyV3V4 = AndroidImg.BodyV3V4 = (function() {
    function BodyV3V4(_io, _parent, _root) {
      this._io = _io;
      this._parent = _parent;
      this._root = _root;

      this._read();
    }
    BodyV3V4.prototype._read = function() {
      this._raw_header = this._io.readBytes(4096 - 8);
      var _io__raw_header = new KaitaiStream(this._raw_header);
      this.header = new HeaderV3V4(_io__raw_header, this, this._root);
      this.kernelImg = this._io.readBytes(this.header.lenKernel);
      this.kernelPadding = this._io.readBytes(KaitaiStream.mod(4096 - KaitaiStream.mod(this.header.lenKernel, 4096), 4096));
      this.ramdiskImg = this._io.readBytes(this.header.lenRamdisk);
      this.ramdiskPadding = this._io.readBytes(KaitaiStream.mod(4096 - KaitaiStream.mod(this.header.lenRamdisk, 4096), 4096));
      if (this.header.headerVersion > 3) {
        this.bootSignature = this._io.readBytes(this.header.lenSignature);
      }
      if (this.header.headerVersion > 3) {
        this.bootSignaturePadding = this._io.readBytes(KaitaiStream.mod(4096 - KaitaiStream.mod(this.header.lenSignature, 4096), 4096));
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

    return BodyV3V4;
  })();

  /**
   * @see {@link https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#263|Git tag "android-17.0.0_r2"}
   * @see {@link https://android.googlesource.com/platform/system/tools/mkbootimg/+/9347fe9841edf51f8386c55a9ef9b6af457c2b9f/include/bootimg/bootimg.h#413|Git tag "android-17.0.0_r2"}
   */

  var HeaderV3V4 = AndroidImg.HeaderV3V4 = (function() {
    function HeaderV3V4(_io, _parent, _root) {
      this._io = _io;
      this._parent = _parent;
      this._root = _root;

      this._read();
    }
    HeaderV3V4.prototype._read = function() {
      this.lenKernel = this._io.readU4le();
      this.lenRamdisk = this._io.readU4le();
      this.osVersion = new OsVersion(this._io, this, this._root);
      this.lenHeader = this._io.readU4le();
      this.reserved = this._io.readBytes(16);
      this.headerVersion = this._io.readU4le();
      this.cmdline = KaitaiStream.bytesToStr(KaitaiStream.bytesTerminate(this._io.readBytes(1536), 0, false), "ASCII");
      if (this.headerVersion > 3) {
        this.lenSignature = this._io.readU4le();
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

    return HeaderV3V4;
  })();

  var Load = AndroidImg.Load = (function() {
    function Load(_io, _parent, _root) {
      this._io = _io;
      this._parent = _parent;
      this._root = _root;

      this._read();
    }
    Load.prototype._read = function() {
      this.size = this._io.readU4le();
      this.addr = this._io.readU4le();
    }

    return Load;
  })();

  var LoadLong = AndroidImg.LoadLong = (function() {
    function LoadLong(_io, _parent, _root) {
      this._io = _io;
      this._parent = _parent;
      this._root = _root;

      this._read();
    }
    LoadLong.prototype._read = function() {
      this.size = this._io.readU4le();
      this.addr = this._io.readU8le();
    }

    return LoadLong;
  })();

  var OsVersion = AndroidImg.OsVersion = (function() {
    function OsVersion(_io, _parent, _root) {
      this._io = _io;
      this._parent = _parent;
      this._root = _root;

      this._read();
    }
    OsVersion.prototype._read = function() {
      this.version = this._io.readU4le();
    }
    Object.defineProperty(OsVersion.prototype, 'major', {
      get: function() {
        if (this._m_major !== undefined)
          return this._m_major;
        this._m_major = this.version >>> 25 & 127;
        return this._m_major;
      }
    });
    Object.defineProperty(OsVersion.prototype, 'minor', {
      get: function() {
        if (this._m_minor !== undefined)
          return this._m_minor;
        this._m_minor = this.version >>> 18 & 127;
        return this._m_minor;
      }
    });
    Object.defineProperty(OsVersion.prototype, 'month', {
      get: function() {
        if (this._m_month !== undefined)
          return this._m_month;
        this._m_month = this.version & 15;
        return this._m_month;
      }
    });
    Object.defineProperty(OsVersion.prototype, 'patch', {
      get: function() {
        if (this._m_patch !== undefined)
          return this._m_patch;
        this._m_patch = this.version >>> 11 & 127;
        return this._m_patch;
      }
    });
    Object.defineProperty(OsVersion.prototype, 'year', {
      get: function() {
        if (this._m_year !== undefined)
          return this._m_year;
        this._m_year = (this.version >>> 4 & 127) + 2000;
        return this._m_year;
      }
    });

    return OsVersion;
  })();

  var SizeOffset = AndroidImg.SizeOffset = (function() {
    function SizeOffset(_io, _parent, _root) {
      this._io = _io;
      this._parent = _parent;
      this._root = _root;

      this._read();
    }
    SizeOffset.prototype._read = function() {
      this.size = this._io.readU4le();
      this.offset = this._io.readU8le();
    }

    return SizeOffset;
  })();
  Object.defineProperty(AndroidImg.prototype, 'headerVersion', {
    get: function() {
      if (this._m_headerVersion !== undefined)
        return this._m_headerVersion;
      var _pos = this._io.pos;
      this._io.seek(40);
      this._m_headerVersion = this._io.readU4le();
      if (!(this._m_headerVersion <= 4)) {
        throw new KaitaiStream.ValidationGreaterThanError(4, this._m_headerVersion, this._io, "/instances/header_version");
      }
      this._io.seek(_pos);
      return this._m_headerVersion;
    }
  });

  return AndroidImg;
})();
AndroidImg_.AndroidImg = AndroidImg;
});
