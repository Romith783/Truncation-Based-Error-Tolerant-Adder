clc;
clear;
close all;

N = 16;
numTests = 10000;

ACC_values = 2:14;
MAA = 95; 

rng(1);

A = randi([0, 2^N-1], numTests, 1);
B = randi([0, 2^N-1], numTests, 1);

exactSum = A + B;

MAE = zeros(length(ACC_values), 1);
MaxError = zeros(length(ACC_values), 1);
Acceptance = zeros(length(ACC_values), 1);

for p = 1:length(ACC_values)

    ACC = ACC_values(p);
    INC = N - ACC;

    etaSum = zeros(numTests, 1);

    for t = 1:numTests

        a = A(t);
        b = B(t);

        upperA = floor(a / 2^INC);
        upperB = floor(b / 2^INC);

        lowerA = mod(a, 2^INC);
        lowerB = mod(b, 2^INC);

        upperSum = upperA + upperB;
        lowerSum = 0;

        for bit = INC-1:-1:0
            abit = bitget(lowerA, bit+1);
            bbit = bitget(lowerB, bit+1);

            if abit == 1 && bbit == 1
                lowerSum = bitor(lowerSum, 2^(bit+1)-1);
                break;
            else
                sumBit = xor(abit, bbit);
                lowerSum = bitor(lowerSum, double(sumBit) * 2^bit);
            end
        end

        etaSum(t) = upperSum * 2^INC + lowerSum;

    end

   
    err = abs(exactSum - etaSum);
    MAE(p) = mean(err);
    MaxError(p) = max(err);

    
    accuracy = 100 * ones(numTests, 1);
    nz = exactSum > 0;
    accuracy(nz) = (1 - err(nz) ./ exactSum(nz)) * 100;
    Acceptance(p) = mean(accuracy >= MAA) * 100;

end

figure;
plot(ACC_values, MAE, '-o', 'LineWidth', 1.5);
xlabel('Number of Accurate Bits');
ylabel('Mean Absolute Error');
title('ETA Partition vs Mean Absolute Error');
grid on;

figure;
plot(ACC_values, MaxError, '-o', 'LineWidth', 1.5);
xlabel('Number of Accurate Bits');
ylabel('Maximum Absolute Error');
title('ETA Partition vs Maximum Absolute Error');
grid on;

figure;
plot(ACC_values, Acceptance, '-o', 'LineWidth', 1.5);
xlabel('Number of Accurate Bits');
ylabel('Acceptance Probability (%)');
title('ETA Partition vs Acceptance Probability');
grid on;

% Build and export results table
INC_values = N - ACC_values;
Results = table(ACC_values', INC_values', MAE, MaxError, Acceptance, ...
    'VariableNames', {'ACC_Bits', 'INC_Bits', 'MAE', 'MaxError', 'Acceptance_Percent'});

disp(Results);
disp('Partition sweep completed.');
