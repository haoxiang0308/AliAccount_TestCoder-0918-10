<?php

class MagicClass {
    private $properties = array();

    // Magic method to set property values
    public function __set($name, $value) {
        echo "Setting property '$name' to '$value'\n";
        $this->properties[$name] = $value;
    }

    // Magic method to get property values
    public function __get($name) {
        echo "Getting property '$name'\n";
        if (array_key_exists($name, $this->properties)) {
            return $this->properties[$name];
        }
        return null;
    }

    // Magic method to check if property exists
    public function __isset($name) {
        echo "Checking if property '$name' is set\n";
        return isset($this->properties[$name]);
    }

    // Magic method to unset property
    public function __unset($name) {
        echo "Unsetting property '$name'\n";
        unset($this->properties[$name]);
    }

    // Magic method for string representation
    public function __toString() {
        return "MagicClass instance with properties: " . implode(", ", array_keys($this->properties));
    }

    // Magic method called when object is called as a function
    public function __invoke($param = null) {
        return "Object invoked with parameter: " . ($param ?? 'none');
    }

    // Magic method called when object is cloned
    public function __clone() {
        echo "Object is being cloned\n";
        $this->properties = array_merge(array(), $this->properties);
    }

    // Magic method called during serialization
    public function __sleep() {
        echo "Object is being serialized\n";
        return array_keys($this->properties);
    }

    // Magic method called during unserialization
    public function __wakeup() {
        echo "Object is being unserialized\n";
        if (!isset($this->properties)) {
            $this->properties = array();
        }
    }

    // Magic method called when calling inaccessible methods
    public function __call($name, $arguments) {
        echo "Calling method '$name' with arguments: " . implode(", ", $arguments) . "\n";
        return "Method '$name' was called dynamically";
    }

    // Static magic method called when calling inaccessible static methods
    public static function __callStatic($name, $arguments) {
        echo "Calling static method '$name' with arguments: " . implode(", ", $arguments) . "\n";
        return "Static method '$name' was called dynamically";
    }
}

// Example usage:
$obj = new MagicClass();

// Using __set
$obj->name = "John";
$obj->age = 30;

// Using __get
echo $obj->name . "\n";
echo $obj->age . "\n";

// Using __isset
var_dump(isset($obj->name));

// Using __unset
unset($obj->age);
var_dump(isset($obj->age));

// Using __toString
echo $obj . "\n";

// Using __invoke (if the object were callable)
$invokable = new MagicClass();
$invokable->name = "Test";
echo $invokable("parameter") . "\n";

// Using __call
$obj->dynamicMethod("arg1", "arg2");

// Using __callStatic
MagicClass::__callStatic("staticMethod", ["arg1", "arg2"]);