import { useAuth } from '../context/AuthContext'
import { useNavigate} from 'react-router-dom'

const Navbar = () => {
    const { user, logout } = useAuth()

    const navigate = useNavigate()

    const handleLogout = () => {
        console.log("handleLogout Starts")   
        // later: real auth logic here
        logout()
        navigate('/')
        console.log("handleLogout Finishes")
    }

    const handleSettings = () => {
        console.log("handleSettings Starts")   
        // later: real auth logic here
        navigate('/settings')
        console.log("handleSettings Finishes")
    }

   return (
        <div>
            <p>name: {user?.display_name} |
            birthday: {user?.birthday ? new Date(user.birthday).toLocaleDateString() : 'not set'} | 
            created_at: {user?.created_at}</p>
            <button onClick={handleLogout}>Logout</button>
            <button onClick={handleSettings}>Settings</button>
        </div>
)
}
export default Navbar