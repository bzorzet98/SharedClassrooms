// Here we have to create the context defining the context type. 
// Then we have to create the provider, this is not mandatory but keeps the code cleaner than without it. 
// Then we have to add the useAuth also. 

import { createContext, useContext, useState } from 'react';
import type { AuthContextType } from '../types/auth'
import type { User } from '../types/user'
import type { ReactNode } from 'react'

const AuthContext = createContext< AuthContextType | null>(null)

const AuthProvider = ({children}: {children: ReactNode}) => {
    const [user, setUser] = useState<User | null>(
        {
            id: '123', 
            display_name: 'bzo98',
            birthday: null, 
            created_at: '2026-12-30'
        }
    )
    
    const isAuthenticated = user !== null
    const logout = () => {
        setUser(null)
        // Then we have to update this adding the logout with the Supabase Client
    
    }
    return (
        <AuthContext.Provider value={{user, isAuthenticated, logout}}>
            {children}
        </AuthContext.Provider>
    )
}

const useAuth = () => {
  const context = useContext(AuthContext)
  if (!context) throw new Error('useAuth must be used within AuthProvider')
  return context  // return the whole context object
}

export { AuthProvider, useAuth, AuthContext}