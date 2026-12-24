import { BrowserRouter, Routes, Route } from 'react-router-dom'
import MainPage from './pages/MainPage'
import LoginPage from './pages/auth/Login'
import RegisterPage from './pages/auth/Register'
import DashboardPage from './pages/app/Dashboard'
import ClassroomPage from './pages/app/ClassroomPage'

const App = () => {
  return (
  
  <BrowserRouter>
    <Routes>
      <Route path="/" element={<MainPage />}/>
      <Route path="/login" element={<LoginPage />}/>
      <Route path="/register" element={<RegisterPage />}/>
      <Route path="/dashboard" element={<DashboardPage />}/>
      <Route path="/classrooms/:id" element={<ClassroomPage />}/>
    </Routes>
  </BrowserRouter>)
}

export default App