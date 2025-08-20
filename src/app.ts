import express, { Application, Request, Response } from "express";

const app: Application = express();
const PORT = process.env.PORT || 5000;

// Middleware
app.use(express.json());

// Routes
app.get("/", (req: Request, res: Response) => {
  res.send("Hello, Express + TypeScript!");
});

app.get("/api/:id", (req: Request, res: Response) => {
  const id: number = parseInt(req.params.id, 10);
  res.json({ message: `Hello from the API! Your ID isasdasdasd ${id}` });
});

// Start server
app.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`);
});
