import { BrowserRouter, Routes, Route } from 'react-router-dom'

import MainPage from './pages/MainPage'
import LoginPage from './pages/auth/Login'
import RegisterPage from './pages/auth/Register'
import DashboardPage from './pages/app/Dashboard'
import ClassroomPage from './pages/app/ClassroomPage'
import {AuthProvider} from './context/AuthContext'
import { AuthLayout } from './components/AuthLayout'

const App = () => {
  return (
    <AuthProvider>
      <BrowserRouter>
        <Routes>
          <Route path="/" element={<MainPage />}/>
          <Route path="/login" element={<LoginPage />}/>
          <Route path="/register" element={<RegisterPage />}/>
          <Route element={<AuthLayout/>}>
            <Route path="/dashboard" element={<DashboardPage />}/>
            <Route path="/classrooms/:id" element={<ClassroomPage />}/>
          </Route>
        </Routes>
      </BrowserRouter>
    </AuthProvider>
  )
}

export default App