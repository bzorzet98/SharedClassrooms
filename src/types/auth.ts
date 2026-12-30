import type { User } from "./user";

export interface AuthContextType {
  user: User | null
  isAuthenticated: boolean
  logout: () => void
}