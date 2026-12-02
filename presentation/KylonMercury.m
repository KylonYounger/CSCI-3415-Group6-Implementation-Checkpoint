:- module mercury_data_types_or_binding.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, float, char, string, list.

% Enumration type
:- type stop_light
    --->    green
    ;       yellow
    ;       red.

main(!IO) :-

    % PRIMITIVE Data types (infered) (Immutable)
    % Signed integer
    IntVal = 42,
    Sum = IntVal + 8,

    _deci = -123,
    Hexa = 0x2A,
    _binary = 0b0010,

    % Float number
    FloatVal = 3.14,
    Scaled = FloatVal * 2.0,

    % Single character
    CharVal = 'M',

    io.write_string("Sum: ", !IO),
    io.write_line(Sum, !IO),

    io.write_string("Scaled: ", !IO),
    io.write_line(Scaled, !IO),

    io.write_string("Char: ", !IO),
    io.write_line(CharVal, !IO),

    % Booleans go by semidet goals versus boolean expressions
    % Mercury is built on C which never defines list/arrays as primitive

    % String
    StringVal = "Mercury",
    % String operation ++
    StringTog = StringVal ++ " Data types",

    io.write_string("String: ", !IO),
    io.write_line(StringTog, !IO).

    % Enumorator (binds enum light(green to light1, yellow to light2, red to light3))
        Light1 = green,
        Light2 = yellow,
        Light3 = red.

    io.write_string("Stop light 1: ", !IO),
    io.write_line(Light1, !IO),

    io.write_string("Stop light 2: ", !IO),
    io.write_line(Light2, !IO),

    io.write_string("Stop light 3: ", !IO),
    io.write_line(Light3, !IO).