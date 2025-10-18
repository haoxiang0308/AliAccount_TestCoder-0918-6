<?php

class Car {
    private $isRunning = false;
    
    public function start() {
        if (!$this->isRunning) {
            $this->isRunning = true;
            echo "Car is starting...\n";
        } else {
            echo "Car is already running.\n";
        }
    }
    
    public function stop() {
        if ($this->isRunning) {
            $this->isRunning = false;
            echo "Car has stopped.\n";
        } else {
            echo "Car is already stopped.\n";
        }
    }
    
    public function isRunning() {
        return $this->isRunning;
    }
}