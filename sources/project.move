module MyModule::DecentralizedLending {
    use aptos_framework::signer;
    use aptos_framework::coin;
    use aptos_framework::aptos_coin::AptosCoin;

    /// Struct representing a lending pool with negotiable interest
    struct LoanPool has key, store {
        total_liquidity: u64,
        interest_rate: u64, // interest rate decided by negotiation agent
    }

    /// Function to create a new lending pool
    public fun create_pool(owner: &signer, interest_rate: u64) {
        let pool = LoanPool {
            total_liquidity: 0,
            interest_rate,
        };
        move_to(owner, pool);
    }

    /// Function to lend tokens and negotiate interest
    public fun lend_with_negotiation(
        lender: &signer,
        pool_owner: address,
        amount: u64,
        proposed_rate: u64
    ) acquires LoanPool {
        let pool = borrow_global_mut<LoanPool>(pool_owner);

        // Simple negotiation logic (accept lower interest)
        if (proposed_rate < pool.interest_rate) {
            pool.interest_rate = proposed_rate;
        };

        let funds = coin::withdraw<AptosCoin>(lender, amount);
        coin::deposit<AptosCoin>(pool_owner, funds);

        pool.total_liquidity = pool.total_liquidity + amount;
    }
}