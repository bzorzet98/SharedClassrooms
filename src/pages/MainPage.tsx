import {Link} from 'react-router-dom'

const MainPage = () => {
    return( 
    <div>
    <h1>This is the Main Page</h1>
    <Link to="/login">Login</Link>
    {' '}
    <Link to="/register">Register</Link>
    </div>
    )
}


export default MainPage