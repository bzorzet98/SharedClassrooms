import { useAuth } from '../context/AuthContext'
import { Navigate, Outlet } from 'react-router-dom'
import Navbar from './Navbar'

const AuthLayout = () => {
  const { isAuthenticated } = useAuth()
  if (!isAuthenticated) {
    return <Navigate to="/login" replace />
    // renders nothing, just redirects. Is used to redirect to other place
  }
  return (
    <div>
      <Navbar />
      <Outlet />  {/* Dashboard renders here */}
    </div>
  ) 
}

export {AuthLayout}