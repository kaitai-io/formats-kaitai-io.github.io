// This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

#include "reolink_pak.h"
#include "kaitai/exceptions.h"

reolink_pak_t::reolink_pak_t(kaitai::kstream* p__io, kaitai::kstruct* p__parent, reolink_pak_t* p__root) : kaitai::kstruct(p__io) {
    m__parent = p__parent;
    m__root = p__root ? p__root : this;
    m_sections = 0;
    m_partitions = 0;
    f_header_crc32 = false;
    f_is_64 = false;
    f_is_offline_fw = false;
    f_len_file = false;
    f_num_sections = false;
    f_ofs_first_section = false;
    f_ofs_section_data = false;
    f_ofs_sections = false;

    try {
        _read();
    } catch(...) {
        _clean_up();
        throw;
    }
}

void reolink_pak_t::_read() {
    m_magic = m__io->read_bytes(4);
    if (!( ((m_magic == std::string("\x13\x59\x72\x32", 4)) || (m_magic == std::string("\x23\x59\x72\x32", 4))) )) {
        throw kaitai::validation_not_any_of_error<std::string>(m_magic, m__io, std::string("/seq/0"));
    }
    {
        bool on = is_64();
        if (on == true) {
            m_header = new header64_t(m__io, this, m__root);
        }
        else {
            m_header = new header32_t(m__io, this, m__root);
        }
    }
    m_sections = new std::vector<section_t*>();
    const int l_sections = num_sections();
    for (int i = 0; i < l_sections; i++) {
        m_sections->push_back(new section_t(((i != 0) ? (sections()->at(i - 1)->ofs_end()) : (ofs_section_data())), m__io, this, m__root));
    }
    m_partitions = new std::vector<partition_t*>();
    const int l_partitions = num_sections();
    for (int i = 0; i < l_partitions; i++) {
        m_partitions->push_back(new partition_t(sections()->at(i)->name(), sections()->at(i)->len_section(), m__io, this, m__root));
    }
    n_padding = true;
    if (is_64()) {
        n_padding = false;
        m_padding = m__io->read_bytes(ofs_section_data() - _io()->pos());
    }
}

reolink_pak_t::~reolink_pak_t() {
    _clean_up();
}

void reolink_pak_t::_clean_up() {
    if (m_header) {
        delete m_header; m_header = 0;
    }
    if (m_sections) {
        for (std::vector<section_t*>::iterator it = m_sections->begin(); it != m_sections->end(); ++it) {
            delete *it;
        }
        delete m_sections; m_sections = 0;
    }
    if (m_partitions) {
        for (std::vector<partition_t*>::iterator it = m_partitions->begin(); it != m_partitions->end(); ++it) {
            delete *it;
        }
        delete m_partitions; m_partitions = 0;
    }
    if (!n_padding) {
    }
    if (f_header_crc32) {
    }
    if (f_ofs_first_section) {
    }
}

reolink_pak_t::header32_t::header32_t(kaitai::kstream* p__io, reolink_pak_t* p__parent, reolink_pak_t* p__root) : kaitai::kstruct(p__io) {
    m__parent = p__parent;
    m__root = p__root;

    try {
        _read();
    } catch(...) {
        _clean_up();
        throw;
    }
}

void reolink_pak_t::header32_t::_read() {
    m_crc32 = m__io->read_u4le();
    m_type = m__io->read_u1();
    m_board_type = m__io->read_u1();
    m_reserved = m__io->read_bytes(2);
}

reolink_pak_t::header32_t::~header32_t() {
    _clean_up();
}

void reolink_pak_t::header32_t::_clean_up() {
}

reolink_pak_t::header64_t::header64_t(kaitai::kstream* p__io, reolink_pak_t* p__parent, reolink_pak_t* p__root) : kaitai::kstruct(p__io) {
    m__parent = p__parent;
    m__root = p__root;

    try {
        _read();
    } catch(...) {
        _clean_up();
        throw;
    }
}

void reolink_pak_t::header64_t::_read() {
    m_magic_high = m__io->read_bytes(4);
    if (!(m_magic_high == std::string("\x00\x00\x00\x00", 4))) {
        throw kaitai::validation_not_equal_error<std::string>(std::string("\x00\x00\x00\x00", 4), m_magic_high, m__io, std::string("/types/header64/seq/0"));
    }
    m_crc32 = m__io->read_u4le();
    m_crc32_high = m__io->read_bytes(4);
    if (!(m_crc32_high == std::string("\x00\x00\x00\x00", 4))) {
        throw kaitai::validation_not_equal_error<std::string>(std::string("\x00\x00\x00\x00", 4), m_crc32_high, m__io, std::string("/types/header64/seq/2"));
    }
    m_type = m__io->read_u1();
    m_board_type = m__io->read_u1();
    m_reserved = m__io->read_bytes(6);
}

reolink_pak_t::header64_t::~header64_t() {
    _clean_up();
}

void reolink_pak_t::header64_t::_clean_up() {
}

reolink_pak_t::partition_t::partition_t(std::string p_section_name, uint64_t p_len_section, kaitai::kstream* p__io, reolink_pak_t* p__parent, reolink_pak_t* p__root) : kaitai::kstruct(p__io) {
    m__parent = p__parent;
    m__root = p__root;
    m_section_name = p_section_name;
    m_len_section = p_len_section;

    try {
        _read();
    } catch(...) {
        _clean_up();
        throw;
    }
}

void reolink_pak_t::partition_t::_read() {
    m_name = kaitai::kstream::bytes_to_str(kaitai::kstream::bytes_terminate(m__io->read_bytes(32), 0, false), "ASCII");
    {
        std::string _ = m_name;
        if (!( ((len_section() == 0) || (_ == section_name())) )) {
            throw kaitai::validation_expr_error<std::string>(m_name, m__io, std::string("/types/partition/seq/0"));
        }
    }
    m_ofs_partition = m__io->read_u4le();
    m_mtd = kaitai::kstream::bytes_to_str(kaitai::kstream::bytes_terminate(m__io->read_bytes(32), 0, false), "ASCII");
    m_start_address = m__io->read_u4le();
    m_len_partition = m__io->read_u4le();
}

reolink_pak_t::partition_t::~partition_t() {
    _clean_up();
}

void reolink_pak_t::partition_t::_clean_up() {
}

reolink_pak_t::section_t::section_t(uint64_t p_prev_ofs_end, kaitai::kstream* p__io, reolink_pak_t* p__parent, reolink_pak_t* p__root) : kaitai::kstruct(p__io) {
    m__parent = p__parent;
    m__root = p__root;
    m_prev_ofs_end = p_prev_ofs_end;
    f_ofs_end = false;
    f_section = false;

    try {
        _read();
    } catch(...) {
        _clean_up();
        throw;
    }
}

void reolink_pak_t::section_t::_read() {
    m_name = kaitai::kstream::bytes_to_str(kaitai::kstream::bytes_terminate(m__io->read_bytes(32), 0, false), "ASCII");
    m_version = kaitai::kstream::bytes_to_str(kaitai::kstream::bytes_terminate(m__io->read_bytes(24), 0, false), "ASCII");
    {
        bool on = _root()->is_64();
        if (on == true) {
            m_ofs_section = m__io->read_u8le();
        }
        else {
            m_ofs_section = m__io->read_u4le();
        }
    }
    if (!( ((m_ofs_section == prev_ofs_end()) || (m_ofs_section == 0)) )) {
        throw kaitai::validation_not_any_of_error<uint64_t>(m_ofs_section, m__io, std::string("/types/section/seq/2"));
    }
    {
        bool on = _root()->is_64();
        if (on == true) {
            m_len_section = m__io->read_u8le();
        }
        else {
            m_len_section = m__io->read_u4le();
        }
    }
    {
        uint64_t _ = m_len_section;
        if (!( ((_ == 0) || (ofs_section() != 0)) )) {
            throw kaitai::validation_expr_error<uint64_t>(m_len_section, m__io, std::string("/types/section/seq/3"));
        }
    }
}

reolink_pak_t::section_t::~section_t() {
    _clean_up();
}

void reolink_pak_t::section_t::_clean_up() {
    if (f_section) {
    }
}

uint64_t reolink_pak_t::section_t::ofs_end() {
    if (f_ofs_end)
        return m_ofs_end;
    f_ofs_end = true;
    m_ofs_end = ((len_section() != 0) ? (static_cast<uint64_t>(ofs_section() + len_section())) : (prev_ofs_end()));
    return m_ofs_end;
}

std::string reolink_pak_t::section_t::section() {
    if (f_section)
        return m_section;
    f_section = true;
    kaitai::kstream *io = _root()->_io();
    std::streampos _pos = io->pos();
    io->seek(ofs_section());
    m_section = io->read_bytes(len_section());
    io->seek(_pos);
    return m_section;
}

uint32_t reolink_pak_t::header_crc32() {
    if (f_header_crc32)
        return m_header_crc32;
    f_header_crc32 = true;
    std::streampos _pos = m__io->pos();
    m__io->seek(4);
    m_header_crc32 = m__io->read_u4le();
    m__io->seek(_pos);
    return m_header_crc32;
}

bool reolink_pak_t::is_64() {
    if (f_is_64)
        return m_is_64;
    f_is_64 = true;
    m_is_64 = header_crc32() == 0;
    return m_is_64;
}

bool reolink_pak_t::is_offline_fw() {
    if (f_is_offline_fw)
        return m_is_offline_fw;
    f_is_offline_fw = true;
    m_is_offline_fw = magic() == std::string("\x23\x59\x72\x32", 4);
    return m_is_offline_fw;
}

uint64_t reolink_pak_t::len_file() {
    if (f_len_file)
        return m_len_file;
    f_len_file = true;
    m_len_file = sections()->back()->ofs_end();
    return m_len_file;
}

uint64_t reolink_pak_t::num_sections() {
    if (f_num_sections)
        return m_num_sections;
    f_num_sections = true;
    m_num_sections = static_cast<uint64_t>((ofs_first_section() - ofs_sections()) / (((is_64()) ? (72) : (64)) + 76));
    return m_num_sections;
}

uint64_t reolink_pak_t::ofs_first_section() {
    if (f_ofs_first_section)
        return m_ofs_first_section;
    f_ofs_first_section = true;
    std::streampos _pos = m__io->pos();
    m__io->seek((ofs_sections() + 32) + 24);
    {
        bool on = is_64();
        if (on == true) {
            m_ofs_first_section = m__io->read_u8le();
        }
        else {
            m_ofs_first_section = m__io->read_u4le();
        }
    }
    if (!(m_ofs_first_section >= (ofs_sections() + ((is_64()) ? (72) : (64))) + 76)) {
        throw kaitai::validation_less_than_error<uint64_t>((ofs_sections() + ((is_64()) ? (72) : (64))) + 76, m_ofs_first_section, m__io, std::string("/instances/ofs_first_section"));
    }
    m__io->seek(_pos);
    return m_ofs_first_section;
}

uint64_t reolink_pak_t::ofs_section_data() {
    if (f_ofs_section_data)
        return m_ofs_section_data;
    f_ofs_section_data = true;
    m_ofs_section_data = static_cast<uint64_t>(ofs_sections() + ((is_64()) ? ((72 + 76) * num_sections() + 4 * kaitai::kstream::mod(num_sections(), 2)) : ((64 + 76) * num_sections())));
    return m_ofs_section_data;
}

int32_t reolink_pak_t::ofs_sections() {
    if (f_ofs_sections)
        return m_ofs_sections;
    f_ofs_sections = true;
    m_ofs_sections = 4 + ((is_64()) ? (20) : (8));
    return m_ofs_sections;
}
