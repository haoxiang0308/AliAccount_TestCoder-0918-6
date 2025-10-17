<?php

class Car {
    private $isRunning = false;
    private $make;
    private $model;

    public function __construct($make = 'Unknown', $model = 'Unknown') {
        $this->make = $make;
        $this->model = $model;
    }

    public function start() {
        if (!$this->isRunning) {
            $this->isRunning = true;
            echo "The {$this->make} {$this->model} is starting...\n";
            echo "Engine running!\n";
        } else {
            echo "The car is already running.\n";
        }
    }

    public function stop() {
        if ($this->isRunning) {
            $this->isRunning = false;
            echo "The {$this->make} {$this->model} has stopped.\n";
        } else {
            echo "The car is already off.\n";
        }
    }

    public function getStatus() {
        return $this->isRunning ? 'running' : 'stopped';
    }
}

// Example usage:
// $myCar = new Car('Toyota', 'Camry');
// $myCar->start();