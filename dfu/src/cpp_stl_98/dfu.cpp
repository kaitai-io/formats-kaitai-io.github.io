// This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

#include "dfu.h"
#include "kaitai/exceptions.h"

dfu_t::dfu_t(kaitai::kstream* p__io, kaitai::kstruct* p__parent, dfu_t* p__root) : kaitai::kstruct(p__io) {
    m__parent = p__parent;
    m__root = p__root ? p__root : this;
    m_dfuse = 0;
    m_suffix = 0;
    f_bytes_lookahead = false;
    f_is_dfuse = false;
    f_len_suffix_at_end = false;

    try {
        _read();
    } catch(...) {
        _clean_up();
        throw;
    }
}

void dfu_t::_read() {
    n_dfuse = true;
    if (is_dfuse()) {
        n_dfuse = false;
        m_dfuse = new dfuse_t(m__io, this, m__root);
    }
    n_firmware = true;
    if (!(is_dfuse())) {
        n_firmware = false;
        m_firmware = m__io->read_bytes(_io()->size() - len_suffix_at_end());
    }
    m_suffix = new suffix_t(is_dfuse(), m__io, this, m__root);
}

dfu_t::~dfu_t() {
    _clean_up();
}

void dfu_t::_clean_up() {
    if (!n_dfuse) {
        if (m_dfuse) {
            delete m_dfuse; m_dfuse = 0;
        }
    }
    if (!n_firmware) {
    }
    if (m_suffix) {
        delete m_suffix; m_suffix = 0;
    }
    if (f_bytes_lookahead) {
    }
    if (f_len_suffix_at_end && !n_len_suffix_at_end) {
    }
}

dfu_t::dfuse_t::dfuse_t(kaitai::kstream* p__io, dfu_t* p__parent, dfu_t* p__root) : kaitai::kstruct(p__io) {
    m__parent = p__parent;
    m__root = p__root;
    m_targets = 0;

    try {
        _read();
    } catch(...) {
        _clean_up();
        throw;
    }
}

void dfu_t::dfuse_t::_read() {
    m_magic = m__io->read_bytes(5);
    if (!(m_magic == std::string("\x44\x66\x75\x53\x65", 5))) {
        throw kaitai::validation_not_equal_error<std::string>(std::string("\x44\x66\x75\x53\x65", 5), m_magic, m__io, std::string("/types/dfuse/seq/0"));
    }
    m_version = m__io->read_u1();
    if (!(m_version == 1)) {
        throw kaitai::validation_not_equal_error<uint8_t>(1, m_version, m__io, std::string("/types/dfuse/seq/1"));
    }
    m_len_file = m__io->read_u4le();
    m_num_targets = m__io->read_u1();
    m_targets = new std::vector<target_t*>();
    const int l_targets = num_targets();
    for (int i = 0; i < l_targets; i++) {
        m_targets->push_back(new target_t(m__io, this, m__root));
    }
    m__unnamed5 = m__io->read_bytes(0);
    {
        std::string _ = m__unnamed5;
        if (!( ((len_file() == _io()->pos()) || (len_file() == _io()->pos() + 16)) )) {
            throw kaitai::validation_expr_error<std::string>(m__unnamed5, m__io, std::string("/types/dfuse/seq/5"));
        }
    }
}

dfu_t::dfuse_t::~dfuse_t() {
    _clean_up();
}

void dfu_t::dfuse_t::_clean_up() {
    if (m_targets) {
        for (std::vector<target_t*>::iterator it = m_targets->begin(); it != m_targets->end(); ++it) {
            delete *it;
        }
        delete m_targets; m_targets = 0;
    }
}

dfu_t::element_t::element_t(kaitai::kstream* p__io, dfu_t::target_t* p__parent, dfu_t* p__root) : kaitai::kstruct(p__io) {
    m__parent = p__parent;
    m__root = p__root;

    try {
        _read();
    } catch(...) {
        _clean_up();
        throw;
    }
}

void dfu_t::element_t::_read() {
    m_address = m__io->read_u4le();
    m_len_data = m__io->read_u4le();
    m_data = m__io->read_bytes(len_data());
}

dfu_t::element_t::~element_t() {
    _clean_up();
}

void dfu_t::element_t::_clean_up() {
}

dfu_t::suffix_t::suffix_t(bool p_is_dfuse, kaitai::kstream* p__io, dfu_t* p__parent, dfu_t* p__root) : kaitai::kstruct(p__io) {
    m__parent = p__parent;
    m__root = p__root;
    m_is_dfuse = p_is_dfuse;

    try {
        _read();
    } catch(...) {
        _clean_up();
        throw;
    }
}

void dfu_t::suffix_t::_read() {
    n_extra = true;
    if (!(is_dfuse())) {
        n_extra = false;
        m_extra = m__io->read_bytes(_parent()->len_suffix_at_end() - 16);
    }
    m_firmware_version = m__io->read_u2le();
    m_product_id = m__io->read_u2le();
    m_vendor_id = m__io->read_u2le();
    m_dfu_version = m__io->read_u2le();
    if (!(m_dfu_version == ((is_dfuse()) ? (282) : (256)))) {
        throw kaitai::validation_not_equal_error<uint16_t>(((is_dfuse()) ? (282) : (256)), m_dfu_version, m__io, std::string("/types/suffix/seq/4"));
    }
    m_magic = m__io->read_bytes(3);
    if (!(m_magic == std::string("\x55\x46\x44", 3))) {
        throw kaitai::validation_not_equal_error<std::string>(std::string("\x55\x46\x44", 3), m_magic, m__io, std::string("/types/suffix/seq/5"));
    }
    m_len_suffix = m__io->read_u1();
    if (!(m_len_suffix == ((is_dfuse()) ? (16) : (_parent()->len_suffix_at_end())))) {
        throw kaitai::validation_not_equal_error<uint8_t>(((is_dfuse()) ? (16) : (_parent()->len_suffix_at_end())), m_len_suffix, m__io, std::string("/types/suffix/seq/6"));
    }
    m_crc32 = m__io->read_u4le();
}

dfu_t::suffix_t::~suffix_t() {
    _clean_up();
}

void dfu_t::suffix_t::_clean_up() {
    if (!n_extra) {
    }
}

dfu_t::target_t::target_t(kaitai::kstream* p__io, dfu_t::dfuse_t* p__parent, dfu_t* p__root) : kaitai::kstruct(p__io) {
    m__parent = p__parent;
    m__root = p__root;
    m_elements = 0;
    f_has_name = false;
    f_ofs_elements = false;

    try {
        _read();
    } catch(...) {
        _clean_up();
        throw;
    }
}

void dfu_t::target_t::_read() {
    m_magic = m__io->read_bytes(6);
    if (!(m_magic == std::string("\x54\x61\x72\x67\x65\x74", 6))) {
        throw kaitai::validation_not_equal_error<std::string>(std::string("\x54\x61\x72\x67\x65\x74", 6), m_magic, m__io, std::string("/types/target/seq/0"));
    }
    m_alt_setting = m__io->read_u1();
    m_has_name_raw = m__io->read_u4le();
    if (!( ((m_has_name_raw == 0) || (m_has_name_raw == 1)) )) {
        throw kaitai::validation_not_any_of_error<uint32_t>(m_has_name_raw, m__io, std::string("/types/target/seq/2"));
    }
    n_name = true;
    if (has_name()) {
        n_name = false;
        m_name = kaitai::kstream::bytes_to_str(kaitai::kstream::bytes_terminate(m__io->read_bytes(255), 0, false), "ASCII");
    }
    n_unused_name = true;
    if (!(has_name())) {
        n_unused_name = false;
        m_unused_name = m__io->read_bytes(255);
    }
    m_len_elements = m__io->read_u4le();
    m_num_elements = m__io->read_u4le();
    n__unnamed7 = true;
    if (ofs_elements() < 0) {
        n__unnamed7 = false;
        m__unnamed7 = m__io->read_bytes(0);
    }
    m_elements = new std::vector<element_t*>();
    const int l_elements = num_elements();
    for (int i = 0; i < l_elements; i++) {
        m_elements->push_back(new element_t(m__io, this, m__root));
    }
    m__unnamed9 = m__io->read_bytes(0);
    {
        std::string _ = m__unnamed9;
        if (!(_io()->pos() - ofs_elements() == len_elements())) {
            throw kaitai::validation_expr_error<std::string>(m__unnamed9, m__io, std::string("/types/target/seq/9"));
        }
    }
}

dfu_t::target_t::~target_t() {
    _clean_up();
}

void dfu_t::target_t::_clean_up() {
    if (!n_name) {
    }
    if (!n_unused_name) {
    }
    if (!n__unnamed7) {
    }
    if (m_elements) {
        for (std::vector<element_t*>::iterator it = m_elements->begin(); it != m_elements->end(); ++it) {
            delete *it;
        }
        delete m_elements; m_elements = 0;
    }
}

bool dfu_t::target_t::has_name() {
    if (f_has_name)
        return m_has_name;
    f_has_name = true;
    m_has_name = has_name_raw() != 0;
    return m_has_name;
}

int32_t dfu_t::target_t::ofs_elements() {
    if (f_ofs_elements)
        return m_ofs_elements;
    f_ofs_elements = true;
    m_ofs_elements = _io()->pos();
    return m_ofs_elements;
}

std::string dfu_t::bytes_lookahead() {
    if (f_bytes_lookahead)
        return m_bytes_lookahead;
    f_bytes_lookahead = true;
    std::streampos _pos = m__io->pos();
    m__io->seek(0);
    m_bytes_lookahead = m__io->read_bytes(5);
    m__io->seek(_pos);
    return m_bytes_lookahead;
}

bool dfu_t::is_dfuse() {
    if (f_is_dfuse)
        return m_is_dfuse;
    f_is_dfuse = true;
    m_is_dfuse = bytes_lookahead() == std::string("\x44\x66\x75\x53\x65", 5);
    return m_is_dfuse;
}

uint8_t dfu_t::len_suffix_at_end() {
    if (f_len_suffix_at_end)
        return m_len_suffix_at_end;
    f_len_suffix_at_end = true;
    n_len_suffix_at_end = true;
    if (!(is_dfuse())) {
        n_len_suffix_at_end = false;
        std::streampos _pos = m__io->pos();
        m__io->seek(_io()->size() - 5);
        m_len_suffix_at_end = m__io->read_u1();
        if (!(m_len_suffix_at_end >= 16)) {
            throw kaitai::validation_less_than_error<uint8_t>(16, m_len_suffix_at_end, m__io, std::string("/instances/len_suffix_at_end"));
        }
        if (!(m_len_suffix_at_end <= _io()->size())) {
            throw kaitai::validation_greater_than_error<uint8_t>(_io()->size(), m_len_suffix_at_end, m__io, std::string("/instances/len_suffix_at_end"));
        }
        m__io->seek(_pos);
    }
    return m_len_suffix_at_end;
}
