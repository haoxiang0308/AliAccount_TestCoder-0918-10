// TypeScript class for a Product
class Product {
    id: number;
    название: string; // name in Russian
    цена: number; // price in Russian

    constructor(id: number, название: string, цена: number) {
        this.id = id;
        this.название = название;
        this.цена = цена;
    }
}

// Example usage:
// const product = new Product(1, "Телефон", 50000);
// console.log(product);