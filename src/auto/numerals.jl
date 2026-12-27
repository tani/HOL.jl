# Expose one constructor of a binary natural, without expanding it into a
# unary numeral. Produce bits = SUC predecessor on untagged digits. Borrow
# through each trailing zero using the recursion equation for doubling.
function borrow_digit(bits::Term, charge)::Union{Nothing, Theorem}
    charge()
    bits isa Application || return nothing
    if unary(bits, "BIT1")
        h = theorem("BIT1_DEF")(bits.arg)
        # Canonical zero has no leading BIT0. The defining equation for
        # doubling uses tagged zero, whereas the digit string ends in _0.
        bits.arg == Constant("_0") || return h
        tag = theorem("NUMERAL")(bits.arg)
        base, _ = destruct(theorem("BIT0_DEF"))
        zero = trans(congruence(refl(Constant("BIT0")), sym(tag)), trans(base, tag))
        return trans(h, congruence(refl(Constant("SUC")), zero))
    end
    unary(bits, "BIT0") || return nothing
    tail = borrow_digit(bits.arg, charge)
    isnothing(tail) && return nothing
    pred = conclusion(tail).arg.arg
    _, step = destruct(theorem("BIT0_DEF"))
    doubled = trans(congruence(refl(bits.fn), tail), step(pred))
    return trans(doubled, congruence(refl(Constant("SUC")), sym(theorem("BIT1_DEF")(pred))))
end

# Only introduce ground equations at literals in the problem or its recursive
# definitions. Bound the length of each predecessor chain independently of
# the value of the literal. Every equation is a theorem, not a Julia result.
function numeral_rules(inputs, rounds, charge)
    seen = Set{Term}()
    rules = Theorem[]
    for t in inputs
        todo = Term[t]
        while !isempty(todo)
            charge()
            u = pop!(todo)
            if unary(u, "NUMERAL") && isempty(free_variables(u))
                for _ in 1:rounds
                    u in seen && break
                    push!(seen, u)
                    digits = borrow_digit(u.arg, charge)
                    isnothing(digits) && break
                    tag = theorem("NUMERAL")
                    rhs = conclusion(digits).arg
                    h = trans(tag(u.arg), digits)
                    eq = trans(h, congruence(refl(rhs.fn), sym(tag(rhs.arg))))
                    push!(rules, eq)
                    u = conclusion(eq).arg.arg
                end
            elseif u isa Application
                push!(todo, u.fn, u.arg)
            elseif u isa Abstraction
                push!(todo, u.body)
            end
        end
    end
    return rules
end
