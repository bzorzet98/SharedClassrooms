import type { Classroom } from '../types/classroom'
import { Link } from 'react-router-dom'

const ClassroomCard = ({classroom}:{classroom:Classroom}) => {
    return (
        <Link to={`/classrooms/${classroom.id}`}>
        <div>
        <p>id: {classroom.id} | classroom_name: {classroom.classroom_name}|
            owner_id: {classroom.owner_id} | items_count:{classroom.items_count} | members_count: {classroom.members_count}</p>
        </div>
        </Link>
    )

} 


export {ClassroomCard}