function compare_adder()
    clc; clear; rng(42);

    N = 10000;
    A = randi([0, 65535], N, 1);
    B = randi([0, 65535], N, 1);

    exact_sum  = A + B;
    eta_sum    = zeros(N, 1);
    etamod_sum = zeros(N, 1);

    
    for k = 1:N
        [eta_sum(k), etamod_sum(k)] = ...
            simulate_adders(A(k), B(k));
    end

    
    err_eta    = abs(exact_sum - eta_sum);
    err_etamod = abs(exact_sum - etamod_sum);

    mae_eta    = mean(err_eta);
    mae_etamod = mean(err_etamod);

    mred_eta    = mean(err_eta ./ exact_sum);
    mred_etamod = mean(err_etamod ./ exact_sum);

    exact_eta = sum(err_eta == 0) / N * 100;
    exact_mod = sum(err_etamod == 0) / N * 100;

    fprintf('\n===== 5/11 ETA COMPARISON =====\n');
    fprintf('Metric                  | ETA       | ETAMOD\n');
    fprintf('---------------------------------------------\n');
    fprintf('Mean Absolute Error     | %-9.2f | %.2f\n', ...
        mae_eta, mae_etamod);
    fprintf('Mean Relative Error     | %-9.4f | %.4f\n', ...
        mred_eta, mred_etamod);
    fprintf('Max Absolute Error      | %-9d | %d\n', ...
        max(err_eta), max(err_etamod));
    fprintf('Exact Match Rate (%%)    | %-9.2f | %.2f\n', ...
        exact_eta, exact_mod);
    fprintf('=============================================\n');

   
    figure;
    plot(1:100, err_eta(1:100), '-o', ...
        'DisplayName', 'ETA Error');
    hold on;
    plot(1:100, err_etamod(1:100), '-s', ...
        'DisplayName', 'ETAMOD Error');

    xlabel('Sample Index');
    ylabel('Absolute Error');
    title('5 Accurate / 11 Approximate Bit Separation');
    legend('Location', 'best');
    grid on;
end


function [SUM_eta, SUM_etamod] = simulate_adders(A, B)

    ahigh = bitshift(A, -11);
    alow  = bitand(A, 2047);

    bhigh = bitshift(B, -11);
    blow  = bitand(B, 2047);

    % ================ ETA =================
    force_ones = false;
    slow_eta = zeros(1, 11);

    for i = 10:-1:0
        a_bit = bitget(alow, i + 1);
        b_bit = bitget(blow, i + 1);

        if force_ones
            slow_eta(i + 1) = 1;
        else
            slow_eta(i + 1) = bitor(a_bit, b_bit);

            if a_bit == 1 && b_bit == 1
                force_ones = true;
            end
        end
    end

    shigh_eta = ahigh + bhigh;

    SUM_eta = shigh_eta * 2048 + bits_to_val(slow_eta);


    % ============== ETAMOD =================
    carryacc = 0;
    found_11 = false;
    slow_etamod = zeros(1, 11);

    for i = 10:-1:0
        a_bit = bitget(alow, i + 1);
        b_bit = bitget(blow, i + 1);

        if found_11
            slow_etamod(i + 1) = 0;
        else
            if a_bit == 1 && b_bit == 1
                found_11 = true;
                slow_etamod(i + 1) = 0;

                if i == 10
                    carryacc = 1;
                else
                    slow_etamod(i + 2) = 1;
                end
            else
                slow_etamod(i + 1) = bitor(a_bit, b_bit);
            end
        end
    end

    shigh_etamod = ahigh + bhigh + carryacc;

    SUM_etamod = shigh_etamod * 2048 + ...
                 bits_to_val(slow_etamod);
end


function val = bits_to_val(bits)
    val = sum(bits .* (2.^(0:length(bits)-1)));
end
