/*
  # Create orders table for Christmas tree orders

  1. New Tables
    - `orders`
      - `id` (uuid, primary key)
      - `name` (text) - Customer name
      - `phone` (text) - Customer phone number
      - `email` (text) - Customer email
      - `tree_type` (text) - Type of tree ordered
      - `delivery_address` (text) - Delivery address
      - `message` (text) - Additional message from customer
      - `created_at` (timestamptz) - Order creation timestamp
  
  2. Security
    - Enable RLS on `orders` table
    - Add policy for inserting orders (public access for form submissions)
    - Add policy for viewing orders (authenticated users only)
*/

CREATE TABLE IF NOT EXISTS orders (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  phone text NOT NULL,
  email text,
  tree_type text NOT NULL,
  delivery_address text NOT NULL,
  message text DEFAULT '',
  created_at timestamptz DEFAULT now()
);

ALTER TABLE orders ENABLE ROW LEVEL SECURITY;

-- Allow anyone to insert orders (for public form submissions)
CREATE POLICY "Anyone can submit orders"
  ON orders
  FOR INSERT
  TO anon
  WITH CHECK (true);

-- Allow authenticated users to view all orders
CREATE POLICY "Authenticated users can view orders"
  ON orders
  FOR SELECT
  TO authenticated
  USING (true);