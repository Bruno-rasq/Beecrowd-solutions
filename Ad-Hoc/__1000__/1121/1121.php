<?php

    $DELTA = [0 => [-1, 0], 1 => [0, 1], 2 => [1, 0], 3 => [0, -1]];

    while (true) {

        [$HEIGTH, $WIDTH, $COMMANDS] = array_map("intval", preg_split('/\s+/', trim(fgets(STDIN))));

        if($HEIGTH == 0 && $WIDTH == 0 && $COMMANDS == 0) break;
        
        $grid = [];
        $robot_face = 0;
        $robot_x = 0;
        $robot_y = 0;
    
        for($i = 0; $i < $HEIGTH; $i++){
            $row = str_split(trim(fgets(STDIN)));
            array_push($grid, $row);
            
            for($j = 0; $j < $WIDTH; $j++){
                if($row[$j] == "N" || $row[$j] == "L" || $row[$j] == "S" || $row[$j] == "O"){
                    $robot_x = $i;
                    $robot_y = $j;
    
                    if($row[$j] == "N") $robot_face = 0;
                    if($row[$j] == "L") $robot_face = 1;
                    if($row[$j] == "S") $robot_face = 2;
                    if($row[$j] == "O") $robot_face = 3;
                }
            }
        }
    
        $ans = 0;
        $COMMAND = trim(fgets(STDIN));
        
        for($i = 0; $i < $COMMANDS; $i++){
            $cmd = $COMMAND[$i];
            
            if($cmd == "D") $robot_face = ($robot_face + 1) % 4;
            
            if($cmd == "E") $robot_face = ($robot_face - 1 + 4) % 4;
            
            if($cmd == "F") {
                $nx = $robot_x + $DELTA[$robot_face][0];
                $ny = $robot_y + $DELTA[$robot_face][1];
    
                if($nx >= 0 && $nx < $HEIGTH && $ny >= 0 && $ny < $WIDTH){
                    if($grid[$nx][$ny] != "#"){
                        if($grid[$nx][$ny] == "*") {
                            $ans += 1;
                            $grid[$nx][$ny] = ".";
                        }
    
                        $robot_x = $nx;
                        $robot_y = $ny;
                    }
                }
            }
        }
    
        echo $ans . "\n";
    }
    