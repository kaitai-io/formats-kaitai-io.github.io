# This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

use strict;
use warnings;
use IO::KaitaiStruct 0.011_000;
use Encode;

########################################################################
package NixNar;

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

    $self->{magic} = NixNar::PaddedStr->new($self->{_io}, $self, $self->{_root});
    {
        my $_it = $self->{magic};
    }
    $self->{root_node} = NixNar::Node->new($self->{_io}, $self, $self->{_root});
}

sub magic {
    my ($self) = @_;
    return $self->{magic};
}

sub root_node {
    my ($self) = @_;
    return $self->{root_node};
}

########################################################################
package NixNar::Node;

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

    $self->{_unnamed0} = $self->{_io}->read_bytes(0);
    {
        my $_it = $self->{_unnamed0};
    }
    $self->{open_paren} = NixNar::PaddedStr->new($self->{_io}, $self, $self->{_root});
    {
        my $_it = $self->{open_paren};
    }
    $self->{type_key} = NixNar::PaddedStr->new($self->{_io}, $self, $self->{_root});
    {
        my $_it = $self->{type_key};
    }
    $self->{type_val} = NixNar::PaddedStr->new($self->{_io}, $self, $self->{_root});
    {
        my $_it = $self->{type_val};
    }
    my $_on = $self->type_val()->body();
    if ($_on eq "directory") {
        $self->{body} = NixNar::TypeDirectory->new($self->{_io}, $self, $self->{_root});
    }
    elsif ($_on eq "regular") {
        $self->{body} = NixNar::TypeRegular->new($self->{_io}, $self, $self->{_root});
    }
    elsif ($_on eq "symlink") {
        $self->{body} = NixNar::TypeSymlink->new($self->{_io}, $self, $self->{_root});
    }
    if ($self->type_val()->body() ne "directory") {
        $self->{close_paren} = NixNar::PaddedStr->new($self->{_io}, $self, $self->{_root});
        {
            my $_it = $self->{close_paren};
        }
    }
}

sub _unnamed0 {
    my ($self) = @_;
    return $self->{_unnamed0};
}

sub open_paren {
    my ($self) = @_;
    return $self->{open_paren};
}

sub type_key {
    my ($self) = @_;
    return $self->{type_key};
}

sub type_val {
    my ($self) = @_;
    return $self->{type_val};
}

sub body {
    my ($self) = @_;
    return $self->{body};
}

sub close_paren {
    my ($self) = @_;
    return $self->{close_paren};
}

sub depth {
    my ($self) = @_;
    return $self->{depth};
}

########################################################################
package NixNar::PaddedBytes;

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

    $self->{len_body} = $self->{_io}->read_u8le();
    $self->{body} = $self->{_io}->read_bytes($self->len_body());
    $self->{padding} = $self->{_io}->read_bytes((8 - $self->len_body() % 8) % 8);
    {
        my $_it = $self->{padding};
    }
}

sub len_body {
    my ($self) = @_;
    return $self->{len_body};
}

sub body {
    my ($self) = @_;
    return $self->{body};
}

sub padding {
    my ($self) = @_;
    return $self->{padding};
}

########################################################################
package NixNar::PaddedStr;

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

    $self->{len_body} = $self->{_io}->read_u8le();
    $self->{body} = Encode::decode("ASCII", $self->{_io}->read_bytes($self->len_body()));
    $self->{padding} = $self->{_io}->read_bytes((8 - $self->len_body() % 8) % 8);
    {
        my $_it = $self->{padding};
    }
}

sub len_body {
    my ($self) = @_;
    return $self->{len_body};
}

sub body {
    my ($self) = @_;
    return $self->{body};
}

sub padding {
    my ($self) = @_;
    return $self->{padding};
}

########################################################################
package NixNar::TypeDirectory;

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

    $self->{entries} = [];
    {
        my $_it;
        do {
            $_it = NixNar::TypeDirectory::DirEntry->new($self->{_io}, $self, $self->{_root});
            push @{$self->{entries}}, $_it;
            {
                my $_it = @{$self->{entries}}[$i];
            }
        } until ($_it->is_terminator());
    }
}

sub entries {
    my ($self) = @_;
    return $self->{entries};
}

########################################################################
package NixNar::TypeDirectory::DirEntry;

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

    $self->{kind} = NixNar::PaddedStr->new($self->{_io}, $self, $self->{_root});
    {
        my $_it = $self->{kind};
    }
    if (!($self->is_terminator())) {
        $self->{body} = NixNar::TypeDirectory::DirEntryBody->new($self->{_io}, $self, $self->{_root});
    }
}

sub is_terminator {
    my ($self) = @_;
    return $self->{is_terminator} if ($self->{is_terminator});
    $self->{is_terminator} = $self->kind()->body() eq ")";
    return $self->{is_terminator};
}

sub kind {
    my ($self) = @_;
    return $self->{kind};
}

sub body {
    my ($self) = @_;
    return $self->{body};
}

########################################################################
package NixNar::TypeDirectory::DirEntryBody;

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

    $self->{open_paren} = NixNar::PaddedStr->new($self->{_io}, $self, $self->{_root});
    {
        my $_it = $self->{open_paren};
    }
    $self->{name_key} = NixNar::PaddedStr->new($self->{_io}, $self, $self->{_root});
    {
        my $_it = $self->{name_key};
    }
    $self->{name} = NixNar::PaddedBytes->new($self->{_io}, $self, $self->{_root});
    {
        my $_it = $self->{name};
    }
    $self->{node_key} = NixNar::PaddedStr->new($self->{_io}, $self, $self->{_root});
    {
        my $_it = $self->{node_key};
    }
    $self->{node} = NixNar::Node->new($self->{_io}, $self, $self->{_root});
    $self->{close_paren} = NixNar::PaddedStr->new($self->{_io}, $self, $self->{_root});
    {
        my $_it = $self->{close_paren};
    }
}

sub open_paren {
    my ($self) = @_;
    return $self->{open_paren};
}

sub name_key {
    my ($self) = @_;
    return $self->{name_key};
}

sub name {
    my ($self) = @_;
    return $self->{name};
}

sub node_key {
    my ($self) = @_;
    return $self->{node_key};
}

sub node {
    my ($self) = @_;
    return $self->{node};
}

sub close_paren {
    my ($self) = @_;
    return $self->{close_paren};
}

########################################################################
package NixNar::TypeRegular;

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

    $self->{first_key} = NixNar::PaddedStr->new($self->{_io}, $self, $self->{_root});
    {
        my $_it = $self->{first_key};
    }
    if ($self->is_executable()) {
        $self->{executable_val} = NixNar::PaddedStr->new($self->{_io}, $self, $self->{_root});
        {
            my $_it = $self->{executable_val};
        }
    }
    if ($self->is_executable()) {
        $self->{contents_key} = NixNar::PaddedStr->new($self->{_io}, $self, $self->{_root});
        {
            my $_it = $self->{contents_key};
        }
    }
    $self->{file_data} = NixNar::TypeRegular::FileContent->new($self->{_io}, $self, $self->{_root});
}

sub is_executable {
    my ($self) = @_;
    return $self->{is_executable} if ($self->{is_executable});
    $self->{is_executable} = $self->first_key()->body() eq "executable";
    return $self->{is_executable};
}

sub first_key {
    my ($self) = @_;
    return $self->{first_key};
}

sub executable_val {
    my ($self) = @_;
    return $self->{executable_val};
}

sub contents_key {
    my ($self) = @_;
    return $self->{contents_key};
}

sub file_data {
    my ($self) = @_;
    return $self->{file_data};
}

########################################################################
package NixNar::TypeRegular::FileContent;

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

    $self->{len_contents} = $self->{_io}->read_u8le();
    if ($self->nar_offset() < 0) {
        $self->{_unnamed1} = $self->{_io}->read_bytes(0);
    }
    $self->{contents} = $self->{_io}->read_bytes($self->len_contents());
    $self->{padding} = $self->{_io}->read_bytes((8 - $self->len_contents() % 8) % 8);
    {
        my $_it = $self->{padding};
    }
}

sub nar_offset {
    my ($self) = @_;
    return $self->{nar_offset} if ($self->{nar_offset});
    $self->{nar_offset} = $self->_io()->pos();
    return $self->{nar_offset};
}

sub len_contents {
    my ($self) = @_;
    return $self->{len_contents};
}

sub _unnamed1 {
    my ($self) = @_;
    return $self->{_unnamed1};
}

sub contents {
    my ($self) = @_;
    return $self->{contents};
}

sub padding {
    my ($self) = @_;
    return $self->{padding};
}

########################################################################
package NixNar::TypeSymlink;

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

    $self->{target_key} = NixNar::PaddedStr->new($self->{_io}, $self, $self->{_root});
    {
        my $_it = $self->{target_key};
    }
    $self->{target_val} = NixNar::PaddedBytes->new($self->{_io}, $self, $self->{_root});
    {
        my $_it = $self->{target_val};
    }
}

sub target_key {
    my ($self) = @_;
    return $self->{target_key};
}

sub target_val {
    my ($self) = @_;
    return $self->{target_val};
}

1;
