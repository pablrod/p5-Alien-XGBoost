package Alien::XGBoost;

use strict;
use warnings;
use base qw(Alien::Base);

our $VERSION = '0.051';

sub Inline {
  my ($class, $lang) = @_;
  return unless defined $lang && $lang =~ /^(?:C|CPP|C\+\+|Pdlpp)$/i;
  return {
    AUTO_INCLUDE => '#include <xgboost/c_api.h>',
    INC          => $class->cflags,
    LIBS         => $class->libs,
  };
}

1;

__END__

=head1 NAME

Alien::XGBoost - Find or build XGBoost C library for Perl

=head1 SYNOPSIS

    use Alien::XGBoost;

    my $cflags = Alien::XGBoost->cflags;
    my $libs   = Alien::XGBoost->libs;

    # With ExtUtils::MakeMaker:
    use ExtUtils::MakeMaker;
    WriteMakefile(
        NAME => 'My::Binding',
        INC  => Alien::XGBoost->cflags,
        LIBS => [ Alien::XGBoost->libs ],
    );

    # With Inline::C / Inline::CPP:
    use Inline with => 'Alien::XGBoost';

=head1 DESCRIPTION

C<Alien::XGBoost> discovers a system installation of C<xgboost> (via
C<pkg-config>, standard system paths, or Homebrew on macOS) and exposes
its compiler and linker flags through the standard L<Alien::Base>
interface.

=head1 INLINE SUPPORT

This module implements C<Inline> returning C<AUTO_INCLUDE>
(C<< #include <xgboost/c_api.h> >>), C<INC>, and C<LIBS> for use with
L<Inline::C>, L<Inline::CPP>, and L<Inline::Pdlpp>.

=head1 TUTORIAL

    perl -MAlien::XGBoost -e 'print "cflags: ", Alien::XGBoost->cflags, "\nlibs:   ", Alien::XGBoost->libs, "\n"'

=head1 AUTHORS

Pablo Rodriguez E<lt>pablo.rodriguez.gonzalez@gmail.comE<gt>

C.J. Collier E<lt>cjac@google.comE<gt>

=head1 COPYRIGHT AND LICENSE

Copyright (c) 2017 by Pablo Rodriguez.

Copyright (c) 2026 by Google LLC and contributors.

This is free software; you can redistribute it and/or modify it under
the same terms as the Perl 5 programming language system itself.

=cut
