#[starknet::contract]
mod PasswordZK {
    use core::pedersen::PedersenTrait;
    use core::hash::HashStateTrait;

    #[storage]
    struct Storage {}

    // ===============================
    // PURE ZK LOGIC (TESTABLE)
    // ===============================
    pub(crate) fn verify_logic(password: felt252, hash_pub: felt252) -> bool {
        let mut state = PedersenTrait::new(0);

        // DOMAIN SEPARATOR: "PASSWORD"
        let _ = state.update(0x50415353574f5244);

        // SECRET VALUE
        let _ = state.update(password);

        let computed_hash = state.finalize();
        computed_hash == hash_pub
    }

    // ===============================
    // STARKNET ENTRYPOINT
    // ===============================
    #[external(v0)]
    fn verify(
        self: @ContractState,
        password: felt252,
        hash_pub: felt252
    ) -> bool {
        verify_logic(password, hash_pub)
    }
}

#[cfg(test)]
mod tests {
    use super::PasswordZK;
    use core::pedersen::PedersenTrait;
    use core::hash::HashStateTrait;

    // Helper function: hash password
    fn hash_password(password: felt252) -> felt252 {
        let mut state = PedersenTrait::new(0);
        let _ = state.update(0x50415353574f5244); // "PASSWORD"
        let _ = state.update(password);
        state.finalize()
    }

    #[test]
    fn test_valid_password() {
        let password = 123;
        let hash = hash_password(password);

        let result = PasswordZK::verify_logic(password, hash);
        assert(result == true, 'valid password should pass');
    }

    #[test]
    fn test_invalid_password() {
        let real_password = 123;
        let wrong_password = 999;

        let hash = hash_password(real_password);

        let result = PasswordZK::verify_logic(wrong_password, hash);
        assert(result == false, 'invalid password should fail');
    }
}
