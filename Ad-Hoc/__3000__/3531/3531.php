<?php

    [$x1, $y1, $x2, $y2, $k] = array_map("intval", explode(" ", trim(fgets(STDIN))));

    $dist = abs($x2 - $x1) + abs($y2 - $y1);

    if ($dist <= $k)
    {
        echo "SIM\n";
    }
    else 
    {
        echo "NAO\n";
    }