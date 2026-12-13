// This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

#include "android_img.h"
#include "kaitai/exceptions.h"

android_img_t::android_img_t(kaitai::kstream* p__io, kaitai::kstruct* p__parent, android_img_t* p__root) : kaitai::kstruct(p__io) {
    m__parent = p__parent;
    m__root = p__root ? p__root : this;
    f_header_version = false;

    try {
        _read();
    } catch(...) {
        _clean_up();
        throw;
    }
}

void android_img_t::_read() {
    m_magic = m__io->read_bytes(8);
    if (!(m_magic == std::string("\x41\x4E\x44\x52\x4F\x49\x44\x21", 8))) {
        throw kaitai::validation_not_equal_error<std::string>(std::string("\x41\x4E\x44\x52\x4F\x49\x44\x21", 8), m_magic, m__io, std::string("/seq/0"));
    }
    {
        bool on =  ((header_version() < 3) || (header_version() > 8)) ;
        if (on == true) {
            m_body = new body_v0_v1_v2_t(m__io, this, m__root);
        }
        else {
            m_body = new body_v3_v4_t(m__io, this, m__root);
        }
    }
}

android_img_t::~android_img_t() {
    _clean_up();
}

void android_img_t::_clean_up() {
    if (m_body) {
        delete m_body; m_body = 0;
    }
    if (f_header_version) {
    }
}

android_img_t::body_v0_v1_v2_t::body_v0_v1_v2_t(kaitai::kstream* p__io, android_img_t* p__parent, android_img_t* p__root) : kaitai::kstruct(p__io) {
    m__parent = p__parent;
    m__root = p__root;
    m_os_version = 0;
    m_kernel_img = 0;
    m_ramdisk_img = 0;
    m_second_img = 0;
    m_dt_img = 0;
    m_recovery_dtbo_img = 0;
    m_dtb_img = 0;

    try {
        _read();
    } catch(...) {
        _clean_up();
        throw;
    }
}

void android_img_t::body_v0_v1_v2_t::_read() {
    m_len_kernel = m__io->read_u4le();
    m_kernel_addr = m__io->read_u4le();
    m_len_ramdisk = m__io->read_u4le();
    m_ramdisk_addr = m__io->read_u4le();
    m_len_second = m__io->read_u4le();
    m_second_addr = m__io->read_u4le();
    m_tags_addr = m__io->read_u4le();
    m_page_size = m__io->read_u4le();
    if (!( ((m_page_size == 2048) || (m_page_size == 4096) || (m_page_size == 8192) || (m_page_size == 16384) || (m_page_size == 32768) || (m_page_size == 65536) || (m_page_size == 131072)) )) {
        throw kaitai::validation_not_any_of_error<uint32_t>(m_page_size, m__io, std::string("/types/body_v0_v1_v2/seq/7"));
    }
    m_header_version = m__io->read_u4le();
    m_os_version = new os_version_t(m__io, this, m__root);
    m_name = kaitai::kstream::bytes_to_str(kaitai::kstream::bytes_terminate(m__io->read_bytes(16), 0, false), "ASCII");
    m_cmdline = kaitai::kstream::bytes_to_str(kaitai::kstream::bytes_terminate(m__io->read_bytes(512), 0, false), "ASCII");
    m_id = m__io->read_bytes(32);
    m_extra_cmdline = kaitai::kstream::bytes_terminate(m__io->read_bytes(1024), 0, false);
    n_len_recovery_dtbo = true;
    if ( ((header_version() == 1) || (header_version() == 2)) ) {
        n_len_recovery_dtbo = false;
        m_len_recovery_dtbo = m__io->read_u4le();
    }
    n_ofs_recovery_dtbo = true;
    if ( ((header_version() == 1) || (header_version() == 2)) ) {
        n_ofs_recovery_dtbo = false;
        m_ofs_recovery_dtbo = m__io->read_u8le();
    }
    n_len_header = true;
    if ( ((header_version() == 1) || (header_version() == 2)) ) {
        n_len_header = false;
        m_len_header = m__io->read_u4le();
    }
    n_len_dtb = true;
    if (header_version() == 2) {
        n_len_dtb = false;
        m_len_dtb = m__io->read_u4le();
    }
    n_dtb_addr = true;
    if (header_version() == 2) {
        n_dtb_addr = false;
        m_dtb_addr = m__io->read_u8le();
    }
    m_header_padding = m__io->read_bytes(page_size() - _io()->pos());
    m_kernel_img = new padded_part_t(len_kernel(), page_size(), m__io, this, m__root);
    m_ramdisk_img = new padded_part_t(len_ramdisk(), page_size(), m__io, this, m__root);
    m_second_img = new padded_part_t(len_second(), page_size(), m__io, this, m__root);
    n_dt_img = true;
    if (header_version() > 8) {
        n_dt_img = false;
        m_dt_img = new padded_part_t(header_version(), page_size(), m__io, this, m__root);
    }
    n_recovery_dtbo_offset_check = true;
    if ( (( ((header_version() == 1) || (header_version() == 2)) ) && (len_recovery_dtbo() != 0)) ) {
        n_recovery_dtbo_offset_check = false;
        m_recovery_dtbo_offset_check = m__io->read_bytes(0);
        {
            std::string _ = m_recovery_dtbo_offset_check;
            if (!(_io()->pos() == ofs_recovery_dtbo())) {
                throw kaitai::validation_expr_error<std::string>(m_recovery_dtbo_offset_check, m__io, std::string("/types/body_v0_v1_v2/seq/24"));
            }
        }
    }
    n_recovery_dtbo_img = true;
    if ( ((header_version() == 1) || (header_version() == 2)) ) {
        n_recovery_dtbo_img = false;
        m_recovery_dtbo_img = new padded_part_t(len_recovery_dtbo(), page_size(), m__io, this, m__root);
    }
    n_dtb_img = true;
    if (header_version() == 2) {
        n_dtb_img = false;
        m_dtb_img = new padded_part_t(len_dtb(), page_size(), m__io, this, m__root);
    }
}

android_img_t::body_v0_v1_v2_t::~body_v0_v1_v2_t() {
    _clean_up();
}

void android_img_t::body_v0_v1_v2_t::_clean_up() {
    if (m_os_version) {
        delete m_os_version; m_os_version = 0;
    }
    if (!n_len_recovery_dtbo) {
    }
    if (!n_ofs_recovery_dtbo) {
    }
    if (!n_len_header) {
    }
    if (!n_len_dtb) {
    }
    if (!n_dtb_addr) {
    }
    if (m_kernel_img) {
        delete m_kernel_img; m_kernel_img = 0;
    }
    if (m_ramdisk_img) {
        delete m_ramdisk_img; m_ramdisk_img = 0;
    }
    if (m_second_img) {
        delete m_second_img; m_second_img = 0;
    }
    if (!n_dt_img) {
        if (m_dt_img) {
            delete m_dt_img; m_dt_img = 0;
        }
    }
    if (!n_recovery_dtbo_offset_check) {
    }
    if (!n_recovery_dtbo_img) {
        if (m_recovery_dtbo_img) {
            delete m_recovery_dtbo_img; m_recovery_dtbo_img = 0;
        }
    }
    if (!n_dtb_img) {
        if (m_dtb_img) {
            delete m_dtb_img; m_dtb_img = 0;
        }
    }
}

android_img_t::body_v3_v4_t::body_v3_v4_t(kaitai::kstream* p__io, android_img_t* p__parent, android_img_t* p__root) : kaitai::kstruct(p__io) {
    m__parent = p__parent;
    m__root = p__root;
    m_header = 0;
    m__io__raw_header = 0;
    m_kernel_img = 0;
    m_ramdisk_img = 0;
    m_boot_signature = 0;

    try {
        _read();
    } catch(...) {
        _clean_up();
        throw;
    }
}

void android_img_t::body_v3_v4_t::_read() {
    m__raw_header = m__io->read_bytes(4096 - 8);
    m__io__raw_header = new kaitai::kstream(m__raw_header);
    m_header = new header_v3_v4_t(m__io__raw_header, this, m__root);
    m_kernel_img = new padded_part_t(header()->len_kernel(), 4096, m__io, this, m__root);
    m_ramdisk_img = new padded_part_t(header()->len_ramdisk(), 4096, m__io, this, m__root);
    n_boot_signature = true;
    if (header()->header_version() > 3) {
        n_boot_signature = false;
        m_boot_signature = new padded_part_t(header()->len_signature(), 4096, m__io, this, m__root);
    }
}

android_img_t::body_v3_v4_t::~body_v3_v4_t() {
    _clean_up();
}

void android_img_t::body_v3_v4_t::_clean_up() {
    if (m__io__raw_header) {
        delete m__io__raw_header; m__io__raw_header = 0;
    }
    if (m_header) {
        delete m_header; m_header = 0;
    }
    if (m_kernel_img) {
        delete m_kernel_img; m_kernel_img = 0;
    }
    if (m_ramdisk_img) {
        delete m_ramdisk_img; m_ramdisk_img = 0;
    }
    if (!n_boot_signature) {
        if (m_boot_signature) {
            delete m_boot_signature; m_boot_signature = 0;
        }
    }
}

android_img_t::header_v3_v4_t::header_v3_v4_t(kaitai::kstream* p__io, android_img_t::body_v3_v4_t* p__parent, android_img_t* p__root) : kaitai::kstruct(p__io) {
    m__parent = p__parent;
    m__root = p__root;
    m_os_version = 0;

    try {
        _read();
    } catch(...) {
        _clean_up();
        throw;
    }
}

void android_img_t::header_v3_v4_t::_read() {
    m_len_kernel = m__io->read_u4le();
    m_len_ramdisk = m__io->read_u4le();
    m_os_version = new os_version_t(m__io, this, m__root);
    m_len_header = m__io->read_u4le();
    m_reserved = m__io->read_bytes(16);
    m_header_version = m__io->read_u4le();
    m_cmdline = kaitai::kstream::bytes_to_str(kaitai::kstream::bytes_terminate(m__io->read_bytes(1536), 0, false), "ASCII");
    n_len_signature = true;
    if (header_version() > 3) {
        n_len_signature = false;
        m_len_signature = m__io->read_u4le();
    }
}

android_img_t::header_v3_v4_t::~header_v3_v4_t() {
    _clean_up();
}

void android_img_t::header_v3_v4_t::_clean_up() {
    if (m_os_version) {
        delete m_os_version; m_os_version = 0;
    }
    if (!n_len_signature) {
    }
}

android_img_t::os_version_t::os_version_t(kaitai::kstream* p__io, kaitai::kstruct* p__parent, android_img_t* p__root) : kaitai::kstruct(p__io) {
    m__parent = p__parent;
    m__root = p__root;
    f_major = false;
    f_minor = false;
    f_month = false;
    f_patch = false;
    f_year = false;

    try {
        _read();
    } catch(...) {
        _clean_up();
        throw;
    }
}

void android_img_t::os_version_t::_read() {
    m_version = m__io->read_u4le();
}

android_img_t::os_version_t::~os_version_t() {
    _clean_up();
}

void android_img_t::os_version_t::_clean_up() {
}

int32_t android_img_t::os_version_t::major() {
    if (f_major)
        return m_major;
    f_major = true;
    m_major = version() >> 25 & 127;
    return m_major;
}

int32_t android_img_t::os_version_t::minor() {
    if (f_minor)
        return m_minor;
    f_minor = true;
    m_minor = version() >> 18 & 127;
    return m_minor;
}

int32_t android_img_t::os_version_t::month() {
    if (f_month)
        return m_month;
    f_month = true;
    m_month = version() & 15;
    return m_month;
}

int32_t android_img_t::os_version_t::patch() {
    if (f_patch)
        return m_patch;
    f_patch = true;
    m_patch = version() >> 11 & 127;
    return m_patch;
}

int32_t android_img_t::os_version_t::year() {
    if (f_year)
        return m_year;
    f_year = true;
    m_year = (version() >> 4 & 127) + 2000;
    return m_year;
}

android_img_t::padded_part_t::padded_part_t(uint32_t p_len_data, uint32_t p_page_size, kaitai::kstream* p__io, kaitai::kstruct* p__parent, android_img_t* p__root) : kaitai::kstruct(p__io) {
    m__parent = p__parent;
    m__root = p__root;
    m_len_data = p_len_data;
    m_page_size = p_page_size;

    try {
        _read();
    } catch(...) {
        _clean_up();
        throw;
    }
}

void android_img_t::padded_part_t::_read() {
    m_data = m__io->read_bytes(len_data());
    m_padding = m__io->read_bytes(kaitai::kstream::mod(page_size() - kaitai::kstream::mod(len_data(), page_size()), page_size()));
}

android_img_t::padded_part_t::~padded_part_t() {
    _clean_up();
}

void android_img_t::padded_part_t::_clean_up() {
}

uint32_t android_img_t::header_version() {
    if (f_header_version)
        return m_header_version;
    f_header_version = true;
    std::streampos _pos = m__io->pos();
    m__io->seek(40);
    m_header_version = m__io->read_u4le();
    {
        uint32_t _ = m_header_version;
        if (!( ((_ <= 4) || (_ > 8)) )) {
            throw kaitai::validation_expr_error<uint32_t>(m_header_version, m__io, std::string("/instances/header_version"));
        }
    }
    m__io->seek(_pos);
    return m_header_version;
}
