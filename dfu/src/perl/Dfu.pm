# This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

use strict;
use warnings;
use IO::KaitaiStruct 0.011_000;
use Encode;

########################################################################
package Dfu;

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

    if ($self->is_dfuse()) {
        $self->{dfuse} = Dfu::Dfuse->new($self->{_io}, $self, $self->{_root});
    }
    if (!($self->is_dfuse())) {
        $self->{firmware} = $self->{_io}->read_bytes($self->_io()->size() - $self->len_suffix_at_end());
    }
    $self->{suffix} = Dfu::Suffix->new($self->{_io}, $self, $self->{_root});
}

sub bytes_lookahead {
    my ($self) = @_;
    return $self->{bytes_lookahead} if ($self->{bytes_lookahead});
    my $_pos = $self->{_io}->pos();
    $self->{_io}->seek(0);
    $self->{bytes_lookahead} = $self->{_io}->read_bytes(5);
    $self->{_io}->seek($_pos);
    return $self->{bytes_lookahead};
}

sub is_dfuse {
    my ($self) = @_;
    return $self->{is_dfuse} if ($self->{is_dfuse});
    $self->{is_dfuse} = $self->bytes_lookahead() eq pack('C*', (68, 102, 117, 83, 101));
    return $self->{is_dfuse};
}

sub len_suffix_at_end {
    my ($self) = @_;
    return $self->{len_suffix_at_end} if ($self->{len_suffix_at_end});
    if (!($self->is_dfuse())) {
        my $_pos = $self->{_io}->pos();
        $self->{_io}->seek($self->_io()->size() - 5);
        $self->{len_suffix_at_end} = $self->{_io}->read_u1();
        $self->{_io}->seek($_pos);
    }
    return $self->{len_suffix_at_end};
}

sub dfuse {
    my ($self) = @_;
    return $self->{dfuse};
}

sub firmware {
    my ($self) = @_;
    return $self->{firmware};
}

sub suffix {
    my ($self) = @_;
    return $self->{suffix};
}

########################################################################
package Dfu::Dfuse;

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

    $self->{magic} = $self->{_io}->read_bytes(5);
    $self->{version} = $self->{_io}->read_u1();
    $self->{len_file} = $self->{_io}->read_u4le();
    $self->{num_targets} = $self->{_io}->read_u1();
    $self->{targets} = [];
    my $n_targets = $self->num_targets();
    for (my $i = 0; $i < $n_targets; $i++) {
        push @{$self->{targets}}, Dfu::Target->new($self->{_io}, $self, $self->{_root});
    }
    $self->{_unnamed5} = $self->{_io}->read_bytes(0);
    {
        my $_it = $self->{_unnamed5};
    }
}

sub magic {
    my ($self) = @_;
    return $self->{magic};
}

sub version {
    my ($self) = @_;
    return $self->{version};
}

sub len_file {
    my ($self) = @_;
    return $self->{len_file};
}

sub num_targets {
    my ($self) = @_;
    return $self->{num_targets};
}

sub targets {
    my ($self) = @_;
    return $self->{targets};
}

sub _unnamed5 {
    my ($self) = @_;
    return $self->{_unnamed5};
}

########################################################################
package Dfu::Element;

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

    $self->{address} = $self->{_io}->read_u4le();
    $self->{len_data} = $self->{_io}->read_u4le();
    $self->{data} = $self->{_io}->read_bytes($self->len_data());
}

sub address {
    my ($self) = @_;
    return $self->{address};
}

sub len_data {
    my ($self) = @_;
    return $self->{len_data};
}

sub data {
    my ($self) = @_;
    return $self->{data};
}

########################################################################
package Dfu::Suffix;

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

    if (!($self->is_dfuse())) {
        $self->{extra} = $self->{_io}->read_bytes($self->_parent()->len_suffix_at_end() - 16);
    }
    $self->{firmware_version} = $self->{_io}->read_u2le();
    $self->{product_id} = $self->{_io}->read_u2le();
    $self->{vendor_id} = $self->{_io}->read_u2le();
    $self->{dfu_version} = $self->{_io}->read_u2le();
    $self->{magic} = $self->{_io}->read_bytes(3);
    $self->{len_suffix} = $self->{_io}->read_u1();
    $self->{crc32} = $self->{_io}->read_u4le();
}

sub extra {
    my ($self) = @_;
    return $self->{extra};
}

sub firmware_version {
    my ($self) = @_;
    return $self->{firmware_version};
}

sub product_id {
    my ($self) = @_;
    return $self->{product_id};
}

sub vendor_id {
    my ($self) = @_;
    return $self->{vendor_id};
}

sub dfu_version {
    my ($self) = @_;
    return $self->{dfu_version};
}

sub magic {
    my ($self) = @_;
    return $self->{magic};
}

sub len_suffix {
    my ($self) = @_;
    return $self->{len_suffix};
}

sub crc32 {
    my ($self) = @_;
    return $self->{crc32};
}

sub is_dfuse {
    my ($self) = @_;
    return $self->{is_dfuse};
}

########################################################################
package Dfu::Target;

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

    $self->{magic} = $self->{_io}->read_bytes(6);
    $self->{alt_setting} = $self->{_io}->read_u1();
    $self->{has_name_raw} = $self->{_io}->read_u4le();
    if ($self->has_name()) {
        $self->{name} = Encode::decode("ASCII", IO::KaitaiStruct::Stream::bytes_terminate($self->{_io}->read_bytes(255), 0, 0));
    }
    if (!($self->has_name())) {
        $self->{unused_name} = $self->{_io}->read_bytes(255);
    }
    $self->{len_elements} = $self->{_io}->read_u4le();
    $self->{num_elements} = $self->{_io}->read_u4le();
    if ($self->ofs_elements() < 0) {
        $self->{_unnamed7} = $self->{_io}->read_bytes(0);
    }
    $self->{elements} = [];
    my $n_elements = $self->num_elements();
    for (my $i = 0; $i < $n_elements; $i++) {
        push @{$self->{elements}}, Dfu::Element->new($self->{_io}, $self, $self->{_root});
    }
    $self->{_unnamed9} = $self->{_io}->read_bytes(0);
    {
        my $_it = $self->{_unnamed9};
    }
}

sub has_name {
    my ($self) = @_;
    return $self->{has_name} if ($self->{has_name});
    $self->{has_name} = $self->has_name_raw() != 0;
    return $self->{has_name};
}

sub ofs_elements {
    my ($self) = @_;
    return $self->{ofs_elements} if ($self->{ofs_elements});
    $self->{ofs_elements} = $self->_io()->pos();
    return $self->{ofs_elements};
}

sub magic {
    my ($self) = @_;
    return $self->{magic};
}

sub alt_setting {
    my ($self) = @_;
    return $self->{alt_setting};
}

sub has_name_raw {
    my ($self) = @_;
    return $self->{has_name_raw};
}

sub name {
    my ($self) = @_;
    return $self->{name};
}

sub unused_name {
    my ($self) = @_;
    return $self->{unused_name};
}

sub len_elements {
    my ($self) = @_;
    return $self->{len_elements};
}

sub num_elements {
    my ($self) = @_;
    return $self->{num_elements};
}

sub _unnamed7 {
    my ($self) = @_;
    return $self->{_unnamed7};
}

sub elements {
    my ($self) = @_;
    return $self->{elements};
}

sub _unnamed9 {
    my ($self) = @_;
    return $self->{_unnamed9};
}

1;
