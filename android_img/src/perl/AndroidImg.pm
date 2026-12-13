# This is a generated file! Please edit source .ksy file and use kaitai-struct-compiler to rebuild

use strict;
use warnings;
use IO::KaitaiStruct 0.011_000;
use Encode;

########################################################################
package AndroidImg;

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

    $self->{magic} = $self->{_io}->read_bytes(8);
    my $_on =  (($self->header_version() < 3) || ($self->header_version() > 8)) ;
    if ($_on == 1) {
        $self->{body} = AndroidImg::BodyV0V1V2->new($self->{_io}, $self, $self->{_root});
    }
    else {
        $self->{body} = AndroidImg::BodyV3V4->new($self->{_io}, $self, $self->{_root});
    }
}

sub header_version {
    my ($self) = @_;
    return $self->{header_version} if ($self->{header_version});
    my $_pos = $self->{_io}->pos();
    $self->{_io}->seek(40);
    $self->{header_version} = $self->{_io}->read_u4le();
    {
        my $_it = $self->{header_version};
    }
    $self->{_io}->seek($_pos);
    return $self->{header_version};
}

sub magic {
    my ($self) = @_;
    return $self->{magic};
}

sub body {
    my ($self) = @_;
    return $self->{body};
}

########################################################################
package AndroidImg::BodyV0V1V2;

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

    $self->{len_kernel} = $self->{_io}->read_u4le();
    $self->{kernel_addr} = $self->{_io}->read_u4le();
    $self->{len_ramdisk} = $self->{_io}->read_u4le();
    $self->{ramdisk_addr} = $self->{_io}->read_u4le();
    $self->{len_second} = $self->{_io}->read_u4le();
    $self->{second_addr} = $self->{_io}->read_u4le();
    $self->{tags_addr} = $self->{_io}->read_u4le();
    $self->{page_size} = $self->{_io}->read_u4le();
    $self->{header_version} = $self->{_io}->read_u4le();
    $self->{os_version} = AndroidImg::OsVersion->new($self->{_io}, $self, $self->{_root});
    $self->{name} = Encode::decode("ASCII", IO::KaitaiStruct::Stream::bytes_terminate($self->{_io}->read_bytes(16), 0, 0));
    $self->{cmdline} = Encode::decode("ASCII", IO::KaitaiStruct::Stream::bytes_terminate($self->{_io}->read_bytes(512), 0, 0));
    $self->{id} = $self->{_io}->read_bytes(32);
    $self->{extra_cmdline} = IO::KaitaiStruct::Stream::bytes_terminate($self->{_io}->read_bytes(1024), 0, 0);
    if ( (($self->header_version() == 1) || ($self->header_version() == 2)) ) {
        $self->{len_recovery_dtbo} = $self->{_io}->read_u4le();
    }
    if ( (($self->header_version() == 1) || ($self->header_version() == 2)) ) {
        $self->{ofs_recovery_dtbo} = $self->{_io}->read_u8le();
    }
    if ( (($self->header_version() == 1) || ($self->header_version() == 2)) ) {
        $self->{len_header} = $self->{_io}->read_u4le();
    }
    if ($self->header_version() == 2) {
        $self->{len_dtb} = $self->{_io}->read_u4le();
    }
    if ($self->header_version() == 2) {
        $self->{dtb_addr} = $self->{_io}->read_u8le();
    }
    $self->{header_padding} = $self->{_io}->read_bytes($self->page_size() - $self->_io()->pos());
    $self->{kernel_img} = AndroidImg::PaddedPart->new($self->{_io}, $self, $self->{_root});
    $self->{ramdisk_img} = AndroidImg::PaddedPart->new($self->{_io}, $self, $self->{_root});
    $self->{second_img} = AndroidImg::PaddedPart->new($self->{_io}, $self, $self->{_root});
    if ($self->header_version() > 8) {
        $self->{dt_img} = AndroidImg::PaddedPart->new($self->{_io}, $self, $self->{_root});
    }
    if ( (( (($self->header_version() == 1) || ($self->header_version() == 2)) ) && ($self->len_recovery_dtbo() != 0)) ) {
        $self->{recovery_dtbo_offset_check} = $self->{_io}->read_bytes(0);
        {
            my $_it = $self->{recovery_dtbo_offset_check};
        }
    }
    if ( (($self->header_version() == 1) || ($self->header_version() == 2)) ) {
        $self->{recovery_dtbo_img} = AndroidImg::PaddedPart->new($self->{_io}, $self, $self->{_root});
    }
    if ($self->header_version() == 2) {
        $self->{dtb_img} = AndroidImg::PaddedPart->new($self->{_io}, $self, $self->{_root});
    }
}

sub len_kernel {
    my ($self) = @_;
    return $self->{len_kernel};
}

sub kernel_addr {
    my ($self) = @_;
    return $self->{kernel_addr};
}

sub len_ramdisk {
    my ($self) = @_;
    return $self->{len_ramdisk};
}

sub ramdisk_addr {
    my ($self) = @_;
    return $self->{ramdisk_addr};
}

sub len_second {
    my ($self) = @_;
    return $self->{len_second};
}

sub second_addr {
    my ($self) = @_;
    return $self->{second_addr};
}

sub tags_addr {
    my ($self) = @_;
    return $self->{tags_addr};
}

sub page_size {
    my ($self) = @_;
    return $self->{page_size};
}

sub header_version {
    my ($self) = @_;
    return $self->{header_version};
}

sub os_version {
    my ($self) = @_;
    return $self->{os_version};
}

sub name {
    my ($self) = @_;
    return $self->{name};
}

sub cmdline {
    my ($self) = @_;
    return $self->{cmdline};
}

sub id {
    my ($self) = @_;
    return $self->{id};
}

sub extra_cmdline {
    my ($self) = @_;
    return $self->{extra_cmdline};
}

sub len_recovery_dtbo {
    my ($self) = @_;
    return $self->{len_recovery_dtbo};
}

sub ofs_recovery_dtbo {
    my ($self) = @_;
    return $self->{ofs_recovery_dtbo};
}

sub len_header {
    my ($self) = @_;
    return $self->{len_header};
}

sub len_dtb {
    my ($self) = @_;
    return $self->{len_dtb};
}

sub dtb_addr {
    my ($self) = @_;
    return $self->{dtb_addr};
}

sub header_padding {
    my ($self) = @_;
    return $self->{header_padding};
}

sub kernel_img {
    my ($self) = @_;
    return $self->{kernel_img};
}

sub ramdisk_img {
    my ($self) = @_;
    return $self->{ramdisk_img};
}

sub second_img {
    my ($self) = @_;
    return $self->{second_img};
}

sub dt_img {
    my ($self) = @_;
    return $self->{dt_img};
}

sub recovery_dtbo_offset_check {
    my ($self) = @_;
    return $self->{recovery_dtbo_offset_check};
}

sub recovery_dtbo_img {
    my ($self) = @_;
    return $self->{recovery_dtbo_img};
}

sub dtb_img {
    my ($self) = @_;
    return $self->{dtb_img};
}

########################################################################
package AndroidImg::BodyV3V4;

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

    $self->{_raw_header} = $self->{_io}->read_bytes(4096 - 8);
    my $io__raw_header = IO::KaitaiStruct::Stream->new($self->{_raw_header});
    $self->{header} = AndroidImg::HeaderV3V4->new($io__raw_header, $self, $self->{_root});
    $self->{kernel_img} = AndroidImg::PaddedPart->new($self->{_io}, $self, $self->{_root});
    $self->{ramdisk_img} = AndroidImg::PaddedPart->new($self->{_io}, $self, $self->{_root});
    if ($self->header()->header_version() > 3) {
        $self->{boot_signature} = AndroidImg::PaddedPart->new($self->{_io}, $self, $self->{_root});
    }
}

sub header {
    my ($self) = @_;
    return $self->{header};
}

sub kernel_img {
    my ($self) = @_;
    return $self->{kernel_img};
}

sub ramdisk_img {
    my ($self) = @_;
    return $self->{ramdisk_img};
}

sub boot_signature {
    my ($self) = @_;
    return $self->{boot_signature};
}

sub _raw_header {
    my ($self) = @_;
    return $self->{_raw_header};
}

########################################################################
package AndroidImg::HeaderV3V4;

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

    $self->{len_kernel} = $self->{_io}->read_u4le();
    $self->{len_ramdisk} = $self->{_io}->read_u4le();
    $self->{os_version} = AndroidImg::OsVersion->new($self->{_io}, $self, $self->{_root});
    $self->{len_header} = $self->{_io}->read_u4le();
    $self->{reserved} = $self->{_io}->read_bytes(16);
    $self->{header_version} = $self->{_io}->read_u4le();
    $self->{cmdline} = Encode::decode("ASCII", IO::KaitaiStruct::Stream::bytes_terminate($self->{_io}->read_bytes(1536), 0, 0));
    if ($self->header_version() > 3) {
        $self->{len_signature} = $self->{_io}->read_u4le();
    }
}

sub len_kernel {
    my ($self) = @_;
    return $self->{len_kernel};
}

sub len_ramdisk {
    my ($self) = @_;
    return $self->{len_ramdisk};
}

sub os_version {
    my ($self) = @_;
    return $self->{os_version};
}

sub len_header {
    my ($self) = @_;
    return $self->{len_header};
}

sub reserved {
    my ($self) = @_;
    return $self->{reserved};
}

sub header_version {
    my ($self) = @_;
    return $self->{header_version};
}

sub cmdline {
    my ($self) = @_;
    return $self->{cmdline};
}

sub len_signature {
    my ($self) = @_;
    return $self->{len_signature};
}

########################################################################
package AndroidImg::OsVersion;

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

    $self->{version} = $self->{_io}->read_u4le();
}

sub major {
    my ($self) = @_;
    return $self->{major} if ($self->{major});
    $self->{major} = $self->version() >> 25 & 127;
    return $self->{major};
}

sub minor {
    my ($self) = @_;
    return $self->{minor} if ($self->{minor});
    $self->{minor} = $self->version() >> 18 & 127;
    return $self->{minor};
}

sub month {
    my ($self) = @_;
    return $self->{month} if ($self->{month});
    $self->{month} = $self->version() & 15;
    return $self->{month};
}

sub patch {
    my ($self) = @_;
    return $self->{patch} if ($self->{patch});
    $self->{patch} = $self->version() >> 11 & 127;
    return $self->{patch};
}

sub year {
    my ($self) = @_;
    return $self->{year} if ($self->{year});
    $self->{year} = ($self->version() >> 4 & 127) + 2000;
    return $self->{year};
}

sub version {
    my ($self) = @_;
    return $self->{version};
}

########################################################################
package AndroidImg::PaddedPart;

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

    $self->{data} = $self->{_io}->read_bytes($self->len_data());
    $self->{padding} = $self->{_io}->read_bytes(($self->page_size() - $self->len_data() % $self->page_size()) % $self->page_size());
}

sub data {
    my ($self) = @_;
    return $self->{data};
}

sub padding {
    my ($self) = @_;
    return $self->{padding};
}

sub len_data {
    my ($self) = @_;
    return $self->{len_data};
}

sub page_size {
    my ($self) = @_;
    return $self->{page_size};
}

1;
