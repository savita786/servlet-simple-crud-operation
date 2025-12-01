import React from "react";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { ShoppingCart, User } from "lucide-react";

export default function ECommerceHome() {
  return (
    <div className="bg-gray-50 min-h-screen">
      {/* Header */}
      <header className="bg-blue-600 text-white p-4 flex justify-between items-center shadow-md">
        <h1 className="text-2xl font-bold">ShopEase</h1>
        <nav className="flex gap-4">
          <a href="#" className="hover:underline">Home</a>
          <a href="#" className="hover:underline">Shop</a>
          <a href="#" className="hover:underline">About</a>
          <a href="#" className="hover:underline">Contact</a>
        </nav>
        <div className="flex gap-2">
          <Button variant="outline" className="text-white border-white">
            <ShoppingCart className="w-5 h-5" />
          </Button>
          <Button variant="outline" className="text-white border-white">
            <User className="w-5 h-5" />
          </Button>
        </div>
      </header>

      {/* Body Section */}
      <main className="p-6 text-center">
        <h2 className="text-3xl font-semibold text-blue-800">Welcome to ShopEase</h2>
        <p className="text-gray-600 mt-2">Your one-stop shop for all your needs!</p>
        <Button className="mt-4 bg-blue-600 text-white px-6 py-2 rounded-lg shadow-md">Shop Now</Button>
      </main>

      {/* Registration Form */}
      <section className="max-w-md mx-auto bg-white p-6 rounded-lg shadow-md mt-8">
        <h3 className="text-xl font-semibold text-blue-800">Register</h3>
        <form className="mt-4 space-y-4">
          <Input type="text" placeholder="Full Name" className="w-full" />
          <Input type="email" placeholder="Email" className="w-full" />
          <Input type="password" placeholder="Password" className="w-full" />
          <Button className="w-full bg-blue-600 text-white">Sign Up</Button>
        </form>
      </section>

      {/* Footer */}
      <footer className="bg-blue-600 text-white p-4 text-center mt-8">
        <p>&copy; 2025 ShopEase. All rights reserved.</p>
      </footer>
    </div>
  );
}
