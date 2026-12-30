import {Link, useNavigate} from 'react-router-dom'

const LoginPage = () => {

  const navigate = useNavigate()

   const handleLogin = () => {
      console.log("handleLogin Starts")   
      // later: real auth logic here
      navigate('/dashboard')
      console.log("handleLogin Finishes")
  }
   return (
      <div>
      <h1>Login</h1>
      <button onClick={handleLogin}>Login</button>
      {' '}
      <Link to="/register">Register</Link>
    </div>
 )
}

export default LoginPage