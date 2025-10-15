<?php

class Car {
    private $brand;
    private $model;
    private $isRunning = false;

    public function __construct($brand, $model) {
        $this->brand = $brand;
        $this->model = $model;
    }

    public function start() {
        if (!$this->isRunning) {
            $this->isRunning = true;
            echo "{$this->brand} {$this->model} 启动了！\n";
        } else {
            echo "{$this->brand} {$this->model} 已经在运行中！\n";
        }
    }

    public function stop() {
        if ($this->isRunning) {
            $this->isRunning = false;
            echo "{$this->brand} {$this->model} 停止了！\n";
        } else {
            echo "{$this->brand} {$this->model} 已经停止！\n";
        }
    }

    public function getBrand() {
        return $this->brand;
    }

    public function getModel() {
        return $this->model;
    }

    public function isRunning() {
        return $this->isRunning;
    }
}

// 示例用法
$myCar = new Car("Toyota", "Camry");
$myCar->start();
$myCar->start();
$myCar->stop();