<?php

$targetHash = "5c4c3d6b1e6c7c0c5a5f9e3c6f4e3c0d";
$startTime = microtime(true);


$chars = "abcdefghijklmnopqrstuvwxyz0123456789";
$charsLength = strlen($chars);
$attempts = 0;
$found = false;

echo "\n";


for ($length = 1; $length <= 8; $length++) {
    echo "$length \n";
    
    $total = pow($charsLength, $length);
    
    for ($i = 0; $i < $total; $i++) {
        $attempts++;
        $currentGuess = "";
        $num = $i;
        
        for ($j = 0; $j < $length; $j++) {
            $currentGuess .= $chars[$num % $charsLength];
            $num = (int)($num / $charsLength);
        }

        if (md5($currentGuess) === $targetHash) {
            $found = true;
            $password = $currentGuess;
            break 2; 
        }

        if ($attempts % 5000000 == 0) {
            echo "pokus: " . ($attempts / 1000000) . " \n";
        }
    }
}

$endTime = microtime(true);
$duration = round($endTime - $startTime, 4);

echo "---------------------------\n";
if ($found) {
    echo "Heslo je: " . $password . "\n";
} else {
    echo "Útok nebyl úspěšný.\n";
}

echo "Počet pokusů: " . $attempts . "\n";
echo "Délka trvání útoku: " . $duration . " sekund\n";
?>