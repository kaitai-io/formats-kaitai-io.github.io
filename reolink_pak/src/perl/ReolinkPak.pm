# This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

use strict;
use warnings;
use IO::KaitaiStruct 0.011_000;
use Encode;

########################################################################
package ReolinkPak;

our @ISA = 'IO::KaitaiStruct::Struct';

sub from_file {
    my ($class, $filename) = @_;
    my $fd;

    open($fd, '<', $filename) or return undef;
    binmode($fd);
    return new($class, IO::KaitaiStruct::Stream->new($fd));
}

sub new {
    my ($class, $_io, $_parent, $_root) = @_;
    my $self = IO::KaitaiStruct::Struct->new($_io);

    bless $self, $class;
    $self->{_parent} = $_parent;
    $self->{_root} = $_root || $self;

    $self->_read();

    return $self;
}

sub _read {
    my ($self) = @_;

    $self->{magic} = $self->{_io}->read_bytes(4);
    my $_on = $self->is_64();
    if ($_on == 1) {
        $self->{header} = ReolinkPak::Header64->new($self->{_io}, $self, $self->{_root});
    }
    else {
        $self->{header} = ReolinkPak::Header32->new($self->{_io}, $self, $self->{_root});
    }
    $self->{sections} = [];
    my $n_sections = $self->num_sections();
    for (my $i = 0; $i < $n_sections; $i++) {
        push @{$self->{sections}}, ReolinkPak::Section->new($self->{_io}, $self, $self->{_root});
    }
    $self->{partitions} = [];
    my $n_partitions = $self->num_sections();
    for (my $i = 0; $i < $n_partitions; $i++) {
        push @{$self->{partitions}}, ReolinkPak::Partition->new($self->{_io}, $self, $self->{_root});
    }
    if ($self->is_64()) {
        $self->{padding} = $self->{_io}->read_bytes($self->ofs_section_data() - $self->_io()->pos());
    }
}

sub header_crc32 {
    my ($self) = @_;
    return $self->{header_crc32} if ($self->{header_crc32});
    my $_pos = $self->{_io}->pos();
    $self->{_io}->seek(4);
    $self->{header_crc32} = $self->{_io}->read_u4le();
    $self->{_io}->seek($_pos);
    return $self->{header_crc32};
}

sub is_64 {
    my ($self) = @_;
    return $self->{is_64} if ($self->{is_64});
    $self->{is_64} = $self->header_crc32() == 0;
    return $self->{is_64};
}

sub is_offline_fw {
    my ($self) = @_;
    return $self->{is_offline_fw} if ($self->{is_offline_fw});
    $self->{is_offline_fw} = $self->magic() eq pack('C*', (35, 89, 114, 50));
    return $self->{is_offline_fw};
}

sub len_file {
    my ($self) = @_;
    return $self->{len_file} if ($self->{len_file});
    $self->{len_file} = @{$self->sections()}[-1]->ofs_end();
    return $self->{len_file};
}

sub num_sections {
    my ($self) = @_;
    return $self->{num_sections} if ($self->{num_sections});
    $self->{num_sections} = int(($self->ofs_first_section() - $self->ofs_sections()) / (($self->is_64() ? 72 : 64) + 76));
    return $self->{num_sections};
}

sub ofs_first_section {
    my ($self) = @_;
    return $self->{ofs_first_section} if ($self->{ofs_first_section});
    my $_pos = $self->{_io}->pos();
    $self->{_io}->seek(($self->ofs_sections() + 32) + 24);
    my $_on = $self->is_64();
    if ($_on == 1) {
        $self->{ofs_first_section} = $self->{_io}->read_u8le();
    }
    else {
        $self->{ofs_first_section} = $self->{_io}->read_u4le();
    }
    $self->{_io}->seek($_pos);
    return $self->{ofs_first_section};
}

sub ofs_section_data {
    my ($self) = @_;
    return $self->{ofs_section_data} if ($self->{ofs_section_data});
    $self->{ofs_section_data} = ($self->ofs_sections() + ($self->is_64() ? (72 + 76) * $self->num_sections() + 4 * ($self->num_sections() % 2) : (64 + 76) * $self->num_sections()));
    return $self->{ofs_section_data};
}

sub ofs_sections {
    my ($self) = @_;
    return $self->{ofs_sections} if ($self->{ofs_sections});
    $self->{ofs_sections} = 4 + ($self->is_64() ? 20 : 8);
    return $self->{ofs_sections};
}

sub magic {
    my ($self) = @_;
    return $self->{magic};
}

sub header {
    my ($self) = @_;
    return $self->{header};
}

sub sections {
    my ($self) = @_;
    return $self->{sections};
}

sub partitions {
    my ($self) = @_;
    return $self->{partitions};
}

sub padding {
    my ($self) = @_;
    return $self->{padding};
}

########################################################################
package ReolinkPak::Header32;

our @ISA = 'IO::KaitaiStruct::Struct';

sub from_file {
    my ($class, $filename) = @_;
    my $fd;

    open($fd, '<', $filename) or return undef;
    binmode($fd);
    return new($class, IO::KaitaiStruct::Stream->new($fd));
}

sub new {
    my ($class, $_io, $_parent, $_root) = @_;
    my $self = IO::KaitaiStruct::Struct->new($_io);

    bless $self, $class;
    $self->{_parent} = $_parent;
    $self->{_root} = $_root;

    $self->_read();

    return $self;
}

sub _read {
    my ($self) = @_;

    $self->{crc32} = $self->{_io}->read_u4le();
    $self->{type} = $self->{_io}->read_u1();
    $self->{board_type} = $self->{_io}->read_u1();
    $self->{reserved} = $self->{_io}->read_bytes(2);
}

sub crc32 {
    my ($self) = @_;
    return $self->{crc32};
}

sub type {
    my ($self) = @_;
    return $self->{type};
}

sub board_type {
    my ($self) = @_;
    return $self->{board_type};
}

sub reserved {
    my ($self) = @_;
    return $self->{reserved};
}

########################################################################
package ReolinkPak::Header64;

our @ISA = 'IO::KaitaiStruct::Struct';

sub from_file {
    my ($class, $filename) = @_;
    my $fd;

    open($fd, '<', $filename) or return undef;
    binmode($fd);
    return new($class, IO::KaitaiStruct::Stream->new($fd));
}

sub new {
    my ($class, $_io, $_parent, $_root) = @_;
    my $self = IO::KaitaiStruct::Struct->new($_io);

    bless $self, $class;
    $self->{_parent} = $_parent;
    $self->{_root} = $_root;

    $self->_read();

    return $self;
}

sub _read {
    my ($self) = @_;

    $self->{magic_high} = $self->{_io}->read_bytes(4);
    $self->{crc32} = $self->{_io}->read_u4le();
    $self->{crc32_high} = $self->{_io}->read_bytes(4);
    $self->{type} = $self->{_io}->read_u1();
    $self->{board_type} = $self->{_io}->read_u1();
    $self->{reserved} = $self->{_io}->read_bytes(6);
}

sub magic_high {
    my ($self) = @_;
    return $self->{magic_high};
}

sub crc32 {
    my ($self) = @_;
    return $self->{crc32};
}

sub crc32_high {
    my ($self) = @_;
    return $self->{crc32_high};
}

sub type {
    my ($self) = @_;
    return $self->{type};
}

sub board_type {
    my ($self) = @_;
    return $self->{board_type};
}

sub reserved {
    my ($self) = @_;
    return $self->{reserved};
}

########################################################################
package ReolinkPak::Partition;

our @ISA = 'IO::KaitaiStruct::Struct';

sub from_file {
    my ($class, $filename) = @_;
    my $fd;

    open($fd, '<', $filename) or return undef;
    binmode($fd);
    return new($class, IO::KaitaiStruct::Stream->new($fd));
}

sub new {
    my ($class, $_io, $_parent, $_root) = @_;
    my $self = IO::KaitaiStruct::Struct->new($_io);

    bless $self, $class;
    $self->{_parent} = $_parent;
    $self->{_root} = $_root;

    $self->_read();

    return $self;
}

sub _read {
    my ($self) = @_;

    $self->{name} = Encode::decode("ASCII", IO::KaitaiStruct::Stream::bytes_terminate($self->{_io}->read_bytes(32), 0, 0));
    {
        my $_it = $self->{name};
    }
    $self->{ofs_partition} = $self->{_io}->read_u4le();
    $self->{mtd} = Encode::decode("ASCII", IO::KaitaiStruct::Stream::bytes_terminate($self->{_io}->read_bytes(32), 0, 0));
    $self->{start_address} = $self->{_io}->read_u4le();
    $self->{len_partition} = $self->{_io}->read_u4le();
}

sub name {
    my ($self) = @_;
    return $self->{name};
}

sub ofs_partition {
    my ($self) = @_;
    return $self->{ofs_partition};
}

sub mtd {
    my ($self) = @_;
    return $self->{mtd};
}

sub start_address {
    my ($self) = @_;
    return $self->{start_address};
}

sub len_partition {
    my ($self) = @_;
    return $self->{len_partition};
}

sub section_name {
    my ($self) = @_;
    return $self->{section_name};
}

sub len_section {
    my ($self) = @_;
    return $self->{len_section};
}

########################################################################
package ReolinkPak::Section;

our @ISA = 'IO::KaitaiStruct::Struct';

sub from_file {
    my ($class, $filename) = @_;
    my $fd;

    open($fd, '<', $filename) or return undef;
    binmode($fd);
    return new($class, IO::KaitaiStruct::Stream->new($fd));
}

sub new {
    my ($class, $_io, $_parent, $_root) = @_;
    my $self = IO::KaitaiStruct::Struct->new($_io);

    bless $self, $class;
    $self->{_parent} = $_parent;
    $self->{_root} = $_root;

    $self->_read();

    return $self;
}

sub _read {
    my ($self) = @_;

    $self->{name} = Encode::decode("ASCII", IO::KaitaiStruct::Stream::bytes_terminate($self->{_io}->read_bytes(32), 0, 0));
    $self->{version} = Encode::decode("ASCII", IO::KaitaiStruct::Stream::bytes_terminate($self->{_io}->read_bytes(24), 0, 0));
    my $_on = $self->_root()->is_64();
    if ($_on == 1) {
        $self->{ofs_section} = $self->{_io}->read_u8le();
    }
    else {
        $self->{ofs_section} = $self->{_io}->read_u4le();
    }
    my $_on = $self->_root()->is_64();
    if ($_on == 1) {
        $self->{len_section} = $self->{_io}->read_u8le();
    }
    else {
        $self->{len_section} = $self->{_io}->read_u4le();
    }
    {
        my $_it = $self->{len_section};
    }
}

sub ofs_end {
    my ($self) = @_;
    return $self->{ofs_end} if ($self->{ofs_end});
    $self->{ofs_end} = ($self->len_section() != 0 ? ($self->ofs_section() + $self->len_section()) : $self->prev_ofs_end());
    return $self->{ofs_end};
}

sub section {
    my ($self) = @_;
    return $self->{section} if ($self->{section});
    my $io = $self->_root()->_io();
    my $_pos = $io->pos();
    $io->seek($self->ofs_section());
    $self->{section} = $io->read_bytes($self->len_section());
    $io->seek($_pos);
    return $self->{section};
}

sub name {
    my ($self) = @_;
    return $self->{name};
}

sub version {
    my ($self) = @_;
    return $self->{version};
}

sub ofs_section {
    my ($self) = @_;
    return $self->{ofs_section};
}

sub len_section {
    my ($self) = @_;
    return $self->{len_section};
}

sub prev_ofs_end {
    my ($self) = @_;
    return $self->{prev_ofs_end};
}

1;
